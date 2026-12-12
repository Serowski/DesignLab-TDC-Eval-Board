`timescale 1ns / 1ps

module lvds_rx_channel (
    input  wire        clk,             // LCLKOUT from TDC
    input  wire        reset_n,
    input  wire [4:0]  frame_cycles_m2, // Precomputed frame cycles from fifo_apb_bridge
    input  wire        ddr_mode,        // Current config SDR(0)/DDR(1) mode from fifo_apb_bridge
    input  wire        ch_en,           // Active-high channel enable from fifo_apb_bridge
    input  wire        inv_frame,       // Tie High (1) for PCB-inverted FRAME3/FRAME4, Low otherwise
    input  wire        inv_data,        // Tie High (1) for PCB-inverted SDO3, Low otherwise
    input  wire        frame_sig,       // FRAME LVDS input
    input  wire        data_sig,        // SDO LVDS input
    output wire        fifo_we,         // Active-low write strobe to fast_async_fifo_256x36
    output wire [31:0] data_out         // Latched frame to CH_ID -> fast_async_fifo_256x36
);

    // In real chip the CLKINT comes 1.5-4ns later then data from SDO/FRAME lines
    // Added model works only in pre-synthesis simulation
    wire clk_rx;
`ifdef SYNTHESIS
    assign clk_rx = clk;
`else
    assign #1.5 clk_rx = clk;
`endif

    // -------------------------------------------------------------------------
    // Hardware DDR Input Registers
    // CLR is active-HIGH on ProASIC3 DDR_REG -> tied LOW (0)
    // On posedge clk_rx :
    //     QR = bit sampled on THIS posedge clk_rx  (even/upper DDR bit B_hi_next)
    //     QF = bit sampled on PREV negedge clk_rx  (odd/lower DDR bit B_lo, or SDR bit)
    // -------------------------------------------------------------------------
    wire frame_qr_unused;
    wire frame_qf_raw;
    wire sdo_qr_raw;
    wire sdo_qf_raw;

    DDR_REG u_ddr_frame (
        .D   (frame_sig),
        .CLK (clk_rx),
        .CLR (1'b0),
        .QR  (frame_qr_unused),
        .QF  (frame_qf_raw)
    );

    DDR_REG u_ddr_sdo (
        .D   (data_sig),
        .CLK (clk_rx),
        .CLR (1'b0),
        .QR  (sdo_qr_raw),
        .QF  (sdo_qf_raw)
    );

    // PCB polarity inversions after DDR_REG
    wire frame_qf_inv = frame_qf_raw ^ inv_frame;
    wire sdo_qr_inv   = sdo_qr_raw   ^ inv_data;
    wire sdo_qf_inv   = sdo_qf_raw   ^ inv_data;

    // -------------------------------------------------------------------------
    // Core Logic 
    // -------------------------------------------------------------------------
    reg        sdo_qr_d1;      // Aligns B_hi (from prev posedge) with B_lo (current QF)
    reg        frame_qf_prev;  // Previous FRAME state (reset to 1 prevents mid-frame start)

    // Locally latched slow configuration from PCLK domain
    reg        ddr_mode_q;
    reg        ch_en_q;
    reg [4:0]  cycles_m2_q;

    // Frame receiver state, down-counter with pre-decoded zero flag, shift & hold regs
    reg        active;
    reg        cnt_zero_q;
    reg        we_q;
    reg [4:0]  cnt_q;
    reg [31:0] shift_reg;
    reg [31:0] out_reg;

    // Gate out floating FRAME crosstalk on disabled channels
    wire        frame_start  = ch_en_q & frame_qf_inv & (~frame_qf_prev);
    wire        shift_reg_en = active | frame_start;
    wire        frame_done   = active & cnt_zero_q;
    wire [31:0] next_shift   = ddr_mode_q ? {shift_reg[29:0], sdo_qr_d1, sdo_qf_inv}
                                          : {shift_reg[30:0], sdo_qf_inv};

    assign fifo_we  = we_q;
    assign data_out = out_reg;

    always @(posedge clk_rx or negedge reset_n) begin
        if (!reset_n) begin
            sdo_qr_d1     <= 1'b0;
            // Reset to 1 prevents false mid-frame trigger if reset releases while FRAME=1
            frame_qf_prev <= 1'b1;
            ddr_mode_q    <= 1'b0;
            ch_en_q       <= 1'b0;
            cycles_m2_q   <= 5'd30;
            active        <= 1'b0;
            cnt_zero_q    <= 1'b0;
            we_q          <= 1'b1;
            cnt_q         <= 5'd0;
        end else begin
            sdo_qr_d1     <= sdo_qr_inv;
            // Hold frame_qf_prev=1 while disabled to prevent false trigger on enable edge
            frame_qf_prev <= ch_en_q ? frame_qf_inv : 1'b1;
            ddr_mode_q    <= ddr_mode;
            ch_en_q       <= ch_en;
            cycles_m2_q   <= frame_cycles_m2;
            we_q          <= 1'b1;

            if (!active) begin
                cnt_zero_q <= 1'b0;
                if (frame_start) begin
                    active <= 1'b1;
                    cnt_q  <= cycles_m2_q;
                end
            end else begin
                if (cnt_zero_q) begin
                    active     <= 1'b0;
                    cnt_zero_q <= 1'b0;
                    we_q       <= ~ch_en_q;
                end else begin
                    cnt_q      <= cnt_q - 5'd1;
                    cnt_zero_q <= (cnt_q == 5'd1);
                end
            end
        end
    end

    // Dual-mode 32-bit shift register + output holding register
    always @(posedge clk_rx or negedge reset_n) begin
        if (!reset_n) begin
            shift_reg <= 32'd0;
            out_reg   <= 32'd0;
        end else begin
            if (shift_reg_en) begin
                shift_reg <= next_shift;
            end
            if (frame_done) begin
                out_reg <= next_shift;
            end
        end
    end

endmodule
