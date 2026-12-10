`timescale 1ns / 1ps

module lvds_rx_channel (
    input  wire        clk,
    input  wire        reset_n,
    input  wire [4:0]  frame_cycles_m2, // Computed in from fifo_apb_bridge num of cucles
    input  wire        ddr_mode,        // Current config SDR(0)/DDR(1) mode
    input  wire        frame_sig,       // FRAME signal from TDC
    input  wire        data_sig,        // SDO data signal from TDC
    output wire        fifo_we,         // Write strobe to FIFO
    output wire [31:0] data_out         // Latched completed frame FIFO
);

    // Input delay chain to satisfy external hold time
    wire frame_d1  /* synthesis syn_keep=1 alspreserve=1 */;
    wire frame_d2  /* synthesis syn_keep=1 alspreserve=1 */;
    wire frame_d3  /* synthesis syn_keep=1 alspreserve=1 */;
    wire frame_dly /* synthesis syn_keep=1 alspreserve=1 */;

    wire data_d1   /* synthesis syn_keep=1 alspreserve=1 */;
    wire data_d2   /* synthesis syn_keep=1 alspreserve=1 */;
    wire data_d3   /* synthesis syn_keep=1 alspreserve=1 */;
    wire data_dly  /* synthesis syn_keep=1 alspreserve=1 */;

    BUFF u_fdly0 (.A(frame_sig), .Y(frame_d1))  /* synthesis syn_noprune=1 alspreserve=1 */;
    BUFF u_fdly1 (.A(frame_d1),  .Y(frame_d2))  /* synthesis syn_noprune=1 alspreserve=1 */;
    BUFF u_fdly2 (.A(frame_d2),  .Y(frame_d3))  /* synthesis syn_noprune=1 alspreserve=1 */;
    BUFF u_fdly3 (.A(frame_d3),  .Y(frame_dly)) /* synthesis syn_noprune=1 alspreserve=1 */;

    BUFF u_ddly0 (.A(data_sig),  .Y(data_d1))   /* synthesis syn_noprune=1 alspreserve=1 */;
    BUFF u_ddly1 (.A(data_d1),   .Y(data_d2))   /* synthesis syn_noprune=1 alspreserve=1 */;
    BUFF u_ddly2 (.A(data_d2),   .Y(data_d3))   /* synthesis syn_noprune=1 alspreserve=1 */;
    BUFF u_ddly3 (.A(data_d3),   .Y(data_dly))  /* synthesis syn_noprune=1 alspreserve=1 */;

    // Input pipeline registers
    reg        sdo_lo_r;
    reg        sdo_hi_r;
    reg        frame_r;
    reg        frame_r_prev;

    // Locally latched configuration
    reg        ddr_mode_q;
    reg [4:0]  cycles_m2_q;

    // Frame receiver state, down-counter, shift register and output holding register
    reg        active;
    reg        we_q;
    reg [4:0]  cnt_q;
    reg [31:0] shift_reg;
    reg [31:0] out_reg;

    wire        frame_start  = frame_r & ~frame_r_prev;
    wire        shift_reg_en = active | frame_start;
    wire        frame_done   = active & (cnt_q == 5'd0);
    wire [31:0] next_shift   = ddr_mode_q ? {shift_reg[29:0], sdo_hi_r, sdo_lo_r}
                                          : {shift_reg[30:0], sdo_hi_r};

    assign fifo_we  = we_q;
    assign data_out = out_reg;

    // Capture lower DDR bit on posedge clk
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            sdo_lo_r <= 1'b0;
        end else begin
            sdo_lo_r <= data_dly;
        end
    end

    // Main receiver control and input capture on negedge clk
    always @(negedge clk or negedge reset_n) begin
        if (!reset_n) begin
            sdo_hi_r     <= 1'b0;
            // Reset to 1 prevents false trigger if reset releases while FRAME is active
            frame_r      <= 1'b1;
            frame_r_prev <= 1'b1;
            ddr_mode_q   <= 1'b0;
            cycles_m2_q  <= 5'd30;
            active       <= 1'b0;
            we_q         <= 1'b1;
            cnt_q        <= 5'd0;
        end else begin
            sdo_hi_r     <= data_dly;
            frame_r      <= frame_dly;
            frame_r_prev <= frame_r;
            ddr_mode_q   <= ddr_mode;
            cycles_m2_q  <= frame_cycles_m2;
            we_q         <= 1'b1;

            if (!active) begin
                if (frame_start) begin
                    active <= 1'b1;
                    cnt_q  <= cycles_m2_q;
                end
            end else begin
                if (cnt_q == 5'd0) begin
                    active <= 1'b0;
                    we_q   <= 1'b0;
                end else begin
                    cnt_q <= cnt_q - 5'd1;
                end
            end
        end
    end

    // Dual-mode 32-bit shift register
    always @(negedge clk or negedge reset_n) begin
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
