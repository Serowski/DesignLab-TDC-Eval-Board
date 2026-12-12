`timescale 1ns / 1ps

module fast_async_fifo_256x36 (
    input  wire [35:0] DATA,
    output wire [35:0] Q,
    input  wire        WE,      // Active-LOW write enable
    input  wire        RE,      // Active-HIGH read enable
    input  wire        WCLOCK,  // Rising-edge write clock
    input  wire        RCLOCK,
    output reg         FULL,    // Active-HIGH full flag (WCLOCK)
    output reg         EMPTY,   // Active-HIGH empty flag (RCLOCK)
    input  wire        RESET    // Active-LOW asynchronous clear
);

    wire wclk_i = WCLOCK;

    // -------------------------------------------------------------------------
    // Reset synchronizers (Asynchronous Assert, Synchronous Deassert)
    // -------------------------------------------------------------------------
    reg wrst_s1 /* synthesis syn_preserve=1 */;
    reg wrst_n  /* synthesis syn_preserve=1 */;
    reg rrst_s1 /* synthesis syn_preserve=1 */;
    reg rrst_n  /* synthesis syn_preserve=1 */;

    always @(posedge wclk_i or negedge RESET) begin
        if (!RESET) begin
            wrst_s1 <= 1'b0;
            wrst_n  <= 1'b0;
        end else begin
            wrst_s1 <= 1'b1;
            wrst_n  <= wrst_s1;
        end
    end

    always @(posedge RCLOCK or negedge RESET) begin
        if (!RESET) begin
            rrst_s1 <= 1'b0;
            rrst_n  <= 1'b0;
        end else begin
            rrst_s1 <= 1'b1;
            rrst_n  <= rrst_s1;
        end
    end

    // -------------------------------------------------------------------------
    // Write Clock Domain
    // -------------------------------------------------------------------------
    reg  [8:0] wbin_q;
    reg  [8:0] wgray_q;
    reg  [8:0] rgray_sync1_q /* synthesis syn_preserve=1 */;
    reg  [8:0] rgray_sync2_q /* synthesis syn_preserve=1 */;

    // Read pointer Gray register
    reg  [8:0] rgray_q;

    // Block write when FULL
    wire       wr_fire   = (~WE) & (~FULL);
    wire       mem_wen_n = ~wr_fire;
    wire [8:0] wbin_inc  = wbin_q + 9'd1;

    // Pipelined Gray encoding & FULL comparison
    wire [8:0] wgray_from_bin = {1'b0, wbin_q[8:1]} ^ wbin_q;
    wire       full_from_gray = (wgray_q == {~rgray_sync2_q[8:7], rgray_sync2_q[6:0]});

    always @(posedge wclk_i or negedge wrst_n) begin
        if (!wrst_n) begin
            wbin_q        <= 9'd0;
            wgray_q       <= 9'd0;
            rgray_sync1_q <= 9'd0;
            rgray_sync2_q <= 9'd0;
            FULL          <= 1'b0;
        end else begin
            if (wr_fire) begin
                wbin_q <= wbin_inc;
            end
            wgray_q       <= wgray_from_bin;
            rgray_sync1_q <= rgray_q;
            rgray_sync2_q <= rgray_sync1_q;
            FULL          <= full_from_gray;
        end
    end

    // -------------------------------------------------------------------------
    // Read Clock Domain
    // -------------------------------------------------------------------------
    reg  [8:0] rbin_q;
    reg  [8:0] wgray_sync1_q /* synthesis syn_preserve=1 */;
    reg  [8:0] wgray_sync2_q /* synthesis syn_preserve=1 */;

    // Block read when EMPTY
    wire       rd_fire    = RE & (~EMPTY);
    wire       mem_ren_n  = ~rd_fire;
    wire [8:0] rbin_next  = rbin_q + {8'd0, rd_fire};
    wire [8:0] rgray_next = {1'b0, rbin_next[8:1]} ^ rbin_next;
    wire       empty_next = (rgray_next == wgray_sync2_q);

    always @(posedge RCLOCK or negedge rrst_n) begin
        if (!rrst_n) begin
            rbin_q        <= 9'd0;
            rgray_q       <= 9'd0;
            wgray_sync1_q <= 9'd0;
            wgray_sync2_q <= 9'd0;
            EMPTY         <= 1'b1;
        end else begin
            rbin_q        <= rbin_next;
            rgray_q       <= rgray_next;
            wgray_sync1_q <= wgray_q;
            wgray_sync2_q <= wgray_sync1_q;
            EMPTY         <= empty_next;
        end
    end

    // -------------------------------------------------------------------------
    // Hard Two-Port SRAM Blocks: 2x RAM512X18 configured as 256x18 each (256x36)
    // PIPE=0: 1-cycle synchronous read, RD output retained while REN=1
    // -------------------------------------------------------------------------
    RAM512X18 u_ram_lo (
        .RADDR8 (1'b0),
        .RADDR7 (rbin_q[7]),
        .RADDR6 (rbin_q[6]),
        .RADDR5 (rbin_q[5]),
        .RADDR4 (rbin_q[4]),
        .RADDR3 (rbin_q[3]),
        .RADDR2 (rbin_q[2]),
        .RADDR1 (rbin_q[1]),
        .RADDR0 (rbin_q[0]),
        .WADDR8 (1'b0),
        .WADDR7 (wbin_q[7]),
        .WADDR6 (wbin_q[6]),
        .WADDR5 (wbin_q[5]),
        .WADDR4 (wbin_q[4]),
        .WADDR3 (wbin_q[3]),
        .WADDR2 (wbin_q[2]),
        .WADDR1 (wbin_q[1]),
        .WADDR0 (wbin_q[0]),
        .WD17   (DATA[17]),
        .WD16   (DATA[16]),
        .WD15   (DATA[15]),
        .WD14   (DATA[14]),
        .WD13   (DATA[13]),
        .WD12   (DATA[12]),
        .WD11   (DATA[11]),
        .WD10   (DATA[10]),
        .WD9    (DATA[9]),
        .WD8    (DATA[8]),
        .WD7    (DATA[7]),
        .WD6    (DATA[6]),
        .WD5    (DATA[5]),
        .WD4    (DATA[4]),
        .WD3    (DATA[3]),
        .WD2    (DATA[2]),
        .WD1    (DATA[1]),
        .WD0    (DATA[0]),
        .RW0    (1'b0),
        .RW1    (1'b1),
        .WW0    (1'b0),
        .WW1    (1'b1),
        .PIPE   (1'b0),
        .REN    (mem_ren_n),
        .WEN    (mem_wen_n),
        .RCLK   (RCLOCK),
        .WCLK   (wclk_i),
        .RESET  (wrst_n),
        .RD17   (Q[17]),
        .RD16   (Q[16]),
        .RD15   (Q[15]),
        .RD14   (Q[14]),
        .RD13   (Q[13]),
        .RD12   (Q[12]),
        .RD11   (Q[11]),
        .RD10   (Q[10]),
        .RD9    (Q[9]),
        .RD8    (Q[8]),
        .RD7    (Q[7]),
        .RD6    (Q[6]),
        .RD5    (Q[5]),
        .RD4    (Q[4]),
        .RD3    (Q[3]),
        .RD2    (Q[2]),
        .RD1    (Q[1]),
        .RD0    (Q[0])
    );

    RAM512X18 u_ram_hi (
        .RADDR8 (1'b0),
        .RADDR7 (rbin_q[7]),
        .RADDR6 (rbin_q[6]),
        .RADDR5 (rbin_q[5]),
        .RADDR4 (rbin_q[4]),
        .RADDR3 (rbin_q[3]),
        .RADDR2 (rbin_q[2]),
        .RADDR1 (rbin_q[1]),
        .RADDR0 (rbin_q[0]),
        .WADDR8 (1'b0),
        .WADDR7 (wbin_q[7]),
        .WADDR6 (wbin_q[6]),
        .WADDR5 (wbin_q[5]),
        .WADDR4 (wbin_q[4]),
        .WADDR3 (wbin_q[3]),
        .WADDR2 (wbin_q[2]),
        .WADDR1 (wbin_q[1]),
        .WADDR0 (wbin_q[0]),
        .WD17   (DATA[35]),
        .WD16   (DATA[34]),
        .WD15   (DATA[33]),
        .WD14   (DATA[32]),
        .WD13   (DATA[31]),
        .WD12   (DATA[30]),
        .WD11   (DATA[29]),
        .WD10   (DATA[28]),
        .WD9    (DATA[27]),
        .WD8    (DATA[26]),
        .WD7    (DATA[25]),
        .WD6    (DATA[24]),
        .WD5    (DATA[23]),
        .WD4    (DATA[22]),
        .WD3    (DATA[21]),
        .WD2    (DATA[20]),
        .WD1    (DATA[19]),
        .WD0    (DATA[18]),
        .RW0    (1'b0),
        .RW1    (1'b1),
        .WW0    (1'b0),
        .WW1    (1'b1),
        .PIPE   (1'b0),
        .REN    (mem_ren_n),
        .WEN    (mem_wen_n),
        .RCLK   (RCLOCK),
        .WCLK   (wclk_i),
        .RESET  (wrst_n),
        .RD17   (Q[35]),
        .RD16   (Q[34]),
        .RD15   (Q[33]),
        .RD14   (Q[32]),
        .RD13   (Q[31]),
        .RD12   (Q[30]),
        .RD11   (Q[29]),
        .RD10   (Q[28]),
        .RD9    (Q[27]),
        .RD8    (Q[26]),
        .RD7    (Q[25]),
        .RD6    (Q[24]),
        .RD5    (Q[23]),
        .RD4    (Q[22]),
        .RD3    (Q[21]),
        .RD2    (Q[20]),
        .RD1    (Q[19]),
        .RD0    (Q[18])
    );

endmodule
