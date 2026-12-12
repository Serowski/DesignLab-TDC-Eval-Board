`timescale 1ns / 1ps

module fifo_apb_bridge (
    input  wire        PCLK,
    input  wire        PRESETN,

    // APB slave interface
    input  wire [7:0]  PADDR,
    input  wire        PSEL,
    input  wire        PENABLE,
    input  wire        PWRITE,
    input  wire [7:0]  PWDATA,
    output reg  [7:0]  PRDATA,
    output wire        PREADY,
    output wire        PSLVERR,

    // Interface to FIFO1
    input  wire [35:0] FIFO1_Q,
    input  wire        FIFO1_EMPTY,
    input  wire        FIFO1_FULL,
    output reg         FIFO1_RE,
    output wire        FIFO1_RESET_N,

    // Interface to FIFO2
    input  wire [35:0] FIFO2_Q,
    input  wire        FIFO2_EMPTY,
    input  wire        FIFO2_FULL,
    output reg         FIFO2_RE,
    output wire        FIFO2_RESET_N,  

    // Interface to FIFO3
    input  wire [35:0] FIFO3_Q,
    input  wire        FIFO3_EMPTY,
    input  wire        FIFO3_FULL,
    output reg         FIFO3_RE,
    output wire        FIFO3_RESET_N,

    // Interface to FIFO4
    input  wire [35:0] FIFO4_Q,
    input  wire        FIFO4_EMPTY,
    input  wire        FIFO4_FULL,
    output reg         FIFO4_RE,
    output wire        FIFO4_RESET_N,

    // Control flags from TDC
    input  wire        TDC_INT,
    input  wire        TDC_PARITY,

    // Control flag to CoreABC
    output wire        DATA_AVAIL,
    
    // Decoded SDR/DDR mode and frame cycle count
    output reg         DDR_MODE,
    output reg  [4:0]  FRAME_CYCLES_M2,

    // Active LVDS channel enables decoded from PIN_ENA & CHANNEL_COMBINE
    output reg         CH1_EN,
    output reg         CH2_EN,
    output reg         CH3_EN,
    output reg         CH4_EN
);
    // Frame length decoder registers
    reg  [7:0] CFG_REG;
    reg  [3:0] pin_ena_q;
    reg        pin_lvds_q;
    reg        ch_comb_q;
    reg  [5:0] frame_width_q;
    reg  [5:0] stop_bits;
    reg  [5:0] ref_bits;
    wire [5:0] raw_width     = stop_bits + ref_bits;
    wire [5:0] clamped_width = (raw_width > 6'd32) ? 6'd32 : raw_width;
    wire [5:0] frame_cycles  = CFG_REG[5] ? {1'b0, clamped_width[5:1]} : clamped_width;
    wire [5:0] cycles_m2     = frame_cycles - 6'd2;

    // Bitmask for output bytes
    reg  [35:0] bit_mask;
    wire [35:0] MASKED_FRAME;

    // APB write commands
    wire wr_cmd = PSEL & PENABLE & PWRITE;
    reg fifo_clr;

    // Round Robin signals and registers
    wire [3:0] req         = {~FIFO4_EMPTY, ~FIFO3_EMPTY, ~FIFO2_EMPTY, ~FIFO1_EMPTY};
    reg  [1:0] rr_ptr;
    reg  [1:0] active_ch;
    wire       grant_valid = req[0] | req[1] | req[2] | req[3];
    reg  [1:0] grant_ch;
    wire       pop_cmd     = wr_cmd & (PADDR[4:2] == 3'd0) & PWDATA[0];
    reg [35:0] selected_q;
    reg        pop_d1;
    reg        pop_d2;
    reg [35:0] sample_reg;

    // Outputs assignment
    assign PREADY     = 1'b1;
    assign PSLVERR    = 1'b0;
    assign DATA_AVAIL = grant_valid;
    
    // Write 0x02 byte to address 0x00 to clear all channel FIFOs
    assign FIFO1_RESET_N = PRESETN & ~fifo_clr;
    assign FIFO2_RESET_N = PRESETN & ~fifo_clr;
    assign FIFO3_RESET_N = PRESETN & ~fifo_clr;
    assign FIFO4_RESET_N = PRESETN & ~fifo_clr;

    // TDC_INT and TDC_PARITY sync regs
    reg tdc_int_q;
    reg tdc_parity_q;

    // Reading from registers 0x04-0x14 outputs one byte from FIFO sample
    always @(*) begin
        case (PADDR[4:2])
            3'd0:       PRDATA = {FIFO4_FULL, FIFO3_FULL, FIFO2_FULL, FIFO1_FULL,
                                 ~FIFO4_EMPTY, ~FIFO3_EMPTY, ~FIFO2_EMPTY, ~FIFO1_EMPTY};               // Offset 0x00: Status B0
            3'd1:       PRDATA = sample_reg[7:0];                                                       // Offset 0x04: Byte 0 (LSB)
            3'd2:       PRDATA = sample_reg[15:8];                                                      // Offset 0x08: Byte 1
            3'd3:       PRDATA = sample_reg[23:16];                                                     // Offset 0x0C: Byte 2
            3'd4:       PRDATA = sample_reg[31:24];                                                     // Offset 0x10: Byte 3 (MSB)
            3'd5:       PRDATA = {4'b1010, sample_reg[35:32]};                                          // Offset 0x14: Channel ID byte
            3'd6:       PRDATA = CFG_REG;                                                               // Offset 0x18: Decoded frame width
            3'd7:       PRDATA = {6'd0, ~tdc_int_q, tdc_parity_q};                                      // Offset 0x1C: Status B1
            default:    PRDATA = 8'h00;
        endcase
    end

   
    // Default Reg 2 = 8'h1F (20b Stop + 12b REF_IDX, SDR); CH1..4 OFF
    always @(posedge PCLK or negedge PRESETN) begin
        if(!PRESETN) begin
            CFG_REG         <= 8'h1F;
            pin_ena_q       <= 4'b0000;
            pin_lvds_q      <= 1'b0;
            ch_comb_q       <= 1'b0;
            CH1_EN          <= 1'b0;
            CH2_EN          <= 1'b0;
            CH3_EN          <= 1'b0;
            CH4_EN          <= 1'b0;
            frame_width_q   <= 6'd32;
            DDR_MODE        <= 1'b0;
            FRAME_CYCLES_M2 <= 5'd30;
            fifo_clr        <= 1'b0;
            tdc_int_q       <= 1'b1;
            tdc_parity_q    <= 1'b0;
        end else begin 
            fifo_clr        <= wr_cmd & (PADDR[4:2] == 3'd0) & PWDATA[1];
            tdc_int_q       <= TDC_INT;
            tdc_parity_q    <= TDC_PARITY;
            frame_width_q   <= clamped_width;
            DDR_MODE        <= CFG_REG[5];
            FRAME_CYCLES_M2 <= cycles_m2[4:0];

            // Decode LVDS output enable
            CH1_EN          <= pin_lvds_q & pin_ena_q[0];
            CH2_EN          <= pin_lvds_q & pin_ena_q[1];
            CH3_EN          <= pin_lvds_q & (pin_ena_q[2] | (ch_comb_q & pin_ena_q[0]));
            CH4_EN          <= pin_lvds_q & (pin_ena_q[3] | (ch_comb_q & pin_ena_q[1]));

            if (wr_cmd & (PADDR[4:2] == 3'd4)) begin
                // Offset 0x10: TDC Reg 0 (PIN_ENA_LVDS_OUT=[5], PIN_ENA_STOP4..1=[3:0])
                pin_ena_q  <= PWDATA[3:0];
                pin_lvds_q <= PWDATA[5];
            end
            if (wr_cmd & (PADDR[4:2] == 3'd5)) begin
                // Offset 0x14: TDC Reg 1 (CHANNEL_COMBINE=[5:4] != 2'b00)
                ch_comb_q  <= (PWDATA[5:4] != 2'b00);
            end
            if (wr_cmd & (PADDR[4:2] == 3'd6)) begin
                // Offset 0x18: TDC Reg 2 (DDR_MODE=[5], STOP/REF widths=[4:0])
                CFG_REG <= PWDATA;
            end
        end
    end
   
    // Decode STOP and REF widths
    always @(*) begin
        case (CFG_REG[4:3])
            2'b00:      stop_bits = 6'd14;
            2'b01:      stop_bits = 6'd16;
            2'b10:      stop_bits = 6'd18;
            2'b11:      stop_bits = 6'd20;
            default:    stop_bits = 6'd20;
        endcase

        case (CFG_REG[2:0])
            3'b000:     ref_bits  = 6'd0;
            3'b001:     ref_bits  = 6'd2;
            3'b010:     ref_bits  = 6'd4;
            3'b011:     ref_bits  = 6'd8;
            3'b100:     ref_bits  = 6'd16;
            3'b101:     ref_bits  = 6'd24;
            3'b110:     ref_bits  = 6'd6;
            3'b111:     ref_bits  = 6'd12;
        endcase
    end


    // Mask incoming FIFO frame
    always @(*) begin
        case (frame_width_q)
            6'd14:      bit_mask = 36'hF_0000_3FFF;
            6'd16:      bit_mask = 36'hF_0000_FFFF;
            6'd18:      bit_mask = 36'hF_0003_FFFF;
            6'd20:      bit_mask = 36'hF_000F_FFFF;
            6'd22:      bit_mask = 36'hF_003F_FFFF;
            6'd24:      bit_mask = 36'hF_00FF_FFFF;
            6'd26:      bit_mask = 36'hF_03FF_FFFF;
            6'd28:      bit_mask = 36'hF_0FFF_FFFF;
            6'd30:      bit_mask = 36'hF_3FFF_FFFF;
            6'd32:      bit_mask = 36'hF_FFFF_FFFF;
            default:    bit_mask = 36'hF_FFFF_FFFF;
        endcase
    end
    
    assign MASKED_FRAME = selected_q & bit_mask;

    /* =================== Round Robin arbiter ==================== */
    always @(*) begin
        grant_ch = 2'b00;
        case (rr_ptr)
            2'b00:
                if(req[0])      grant_ch = 2'b00;
                else if(req[1]) grant_ch = 2'b01;
                else if(req[2]) grant_ch = 2'b10;
                else if(req[3]) grant_ch = 2'b11;
            2'b01:
                if(req[1])      grant_ch = 2'b01;
                else if(req[2]) grant_ch = 2'b10;
                else if(req[3]) grant_ch = 2'b11;
                else if(req[0]) grant_ch = 2'b00;
            2'b10:
                if(req[2])      grant_ch = 2'b10;
                else if(req[3]) grant_ch = 2'b11;
                else if(req[0]) grant_ch = 2'b00;
                else if(req[1]) grant_ch = 2'b01;
            2'b11:
                if(req[3])      grant_ch = 2'b11;
                else if(req[0]) grant_ch = 2'b00;
                else if(req[1]) grant_ch = 2'b01;
                else if(req[2]) grant_ch = 2'b10;
            default: grant_ch = 2'b00;
        endcase
    end

    always @(posedge PCLK or negedge PRESETN) begin
        if(!PRESETN) begin
            FIFO1_RE   <= 1'b0;
            FIFO2_RE   <= 1'b0;
            FIFO3_RE   <= 1'b0;
            FIFO4_RE   <= 1'b0;
            rr_ptr     <= 2'd0;
            active_ch  <= 2'd0;
            pop_d1     <= 1'b0;
            pop_d2     <= 1'b0;
            sample_reg <= 36'd0;
        end else begin
            FIFO1_RE  <= 1'b0;
            FIFO2_RE  <= 1'b0;
            FIFO3_RE  <= 1'b0;
            FIFO4_RE  <= 1'b0;
            pop_d1    <= 1'b0;
            pop_d2    <= pop_d1;

            if (pop_d2) begin
                sample_reg <= MASKED_FRAME;
            end

            if(pop_cmd && grant_valid) begin
                active_ch <= grant_ch;
                rr_ptr    <= grant_ch + 2'd1;
                pop_d1    <= 1'b1;

                case(grant_ch)
                    2'b00:  FIFO1_RE <= 1'b1;
                    2'b01:  FIFO2_RE <= 1'b1;
                    2'b10:  FIFO3_RE <= 1'b1;
                    2'b11:  FIFO4_RE <= 1'b1;
                endcase
            end else if(wr_cmd & (PADDR[4:2] == 3'd0) & PWDATA[1]) begin
                rr_ptr <= 2'd0;
                pop_d1 <= 1'b0;
                pop_d2 <= 1'b0;
            end
        end
    end

    // MUX to choose channel to send data from
    always @(*) begin
        case(active_ch)
            2'b00:      selected_q = FIFO1_Q;
            2'b01:      selected_q = FIFO2_Q;
            2'b10:      selected_q = FIFO3_Q;
            2'b11:      selected_q = FIFO4_Q;
            default:    selected_q = FIFO1_Q;
        endcase
    end
endmodule