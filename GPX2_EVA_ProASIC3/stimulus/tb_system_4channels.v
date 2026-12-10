`timescale 1ns/100ps

module tb_system_4channels;

    // Clock parameters
    parameter CLK_5MHZ_PERIOD   = 200;     // 5 MHz
    parameter TDC_CLK_PERIOD    = 20;      // 50 MHz LCLKOUT clock from TDC
    parameter SYSTEM_CLK_PERIOD = 20;      // 50 MHz system clock

    // UART parameters
    parameter UART_BAUD     = 921_600;
    parameter BIT_PERIOD_NS = 1080;

    // Max number of back-to-back samples in send_tdc_frame
    parameter MAX_BURST = 3;

    // Clock and control
    reg clk_5mhz;
    reg rx;
    reg spisdi;

    // Differential LVDS lines from TDC
    reg       lclkoutp_tdc;
    reg       lclkoutn_tdc;
    reg [4:1] frame_p;
    reg [4:1] frame_n;
    reg [4:1] sdo_p;
    reg [4:1] sdo_n;

    // Status lines from TDC
    reg tdc_int;
    reg tdc_parity;

    // Outputs
    wire tx;
    wire spisclko;
    wire spisdo;
    wire spiss;
    wire lclkinp_tdc;
    wire lclkinn_tdc;
    wire osc_en;

    // =================== DUT instance =======================
    top_m1 top_m1_0 (
        // Inputs
        .RX           (rx),
        .SPISDI       (spisdi),
        .CLK_X2_5MHz  (clk_5mhz),
        .SDO1P        (sdo_p[1]),
        .SDO1N        (sdo_n[1]),
        .FRAME1P      (frame_p[1]),
        .FRAME1N      (frame_n[1]),
        .SDO2P        (sdo_p[2]),
        .SDO2N        (sdo_n[2]),
        .FRAME2P      (frame_p[2]),
        .FRAME2N      (frame_n[2]),
        .SDO3P        (sdo_n[3]),
        .SDO3N        (sdo_p[3]),
        .FRAME3P      (frame_n[3]),
        .FRAME3N      (frame_p[3]),
        .SDO4P        (sdo_p[4]),
        .SDO4N        (sdo_n[4]),
        .FRAME4P      (frame_n[4]),
        .FRAME4N      (frame_p[4]),
        .LCLKOUTP_TDC (lclkoutp_tdc),
        .LCLKOUTN_TDC (lclkoutn_tdc),
        .TDC_INT      (tdc_int),
        .TDC_PARITY   (tdc_parity),
        // Outputs
        .TX           (tx),
        .SPISCLKO     (spisclko),
        .SPISDO       (spisdo),
        .SPISS        (spiss),
        .LCLKINP_TDC  (lclkinp_tdc),
        .LCLKINN_TDC  (lclkinn_tdc),
        .OSC_EN       (osc_en)
    );

    // =================== Clock Generation ===================

    // Main 5 MHz clock to PLL FPGA (CLK_X2_5MHz)
    initial clk_5mhz = 1'b0;
    always #(CLK_5MHZ_PERIOD / 2) clk_5mhz = ~clk_5mhz;

    // 50 MHz LVDS clock from TDC (LCLKOUTP / LCLKOUTN)
    initial begin
        lclkoutp_tdc = 1'b0;
        lclkoutn_tdc = 1'b1;
    end
    always #(TDC_CLK_PERIOD / 2) begin
        lclkoutp_tdc = ~lclkoutp_tdc;
        lclkoutn_tdc = ~lclkoutp_tdc;
    end

    // =================== UART TX Monitor & Scoreboard =======
    reg [7:0] uart_mon_byte;
    integer   uart_mon_idx;
    reg [7:0] rx_buf [0:255];
    integer   rx_count;
    integer   pass_cnt;
    integer   err_cnt;

    always @(negedge tx) begin
        #(BIT_PERIOD_NS / 2);
        if (tx === 1'b0) begin
            for (uart_mon_idx = 0; uart_mon_idx < 8; uart_mon_idx = uart_mon_idx + 1) begin
                #(BIT_PERIOD_NS);
                uart_mon_byte[uart_mon_idx] = tx;
            end
            #(BIT_PERIOD_NS); // Stop bit
            if (rx_count < 256) begin
                rx_buf[rx_count] = uart_mon_byte;
                rx_count = rx_count + 1;
            end
            $display("[%0t] UART TX -> 0x%02h", $realtime, uart_mon_byte);
        end
    end

    // Verify 5-byte data packet
    task check_data_pkt(
        input integer    pkt_idx,
        input [7:0]      exp_hdr,
        input [31:0]     exp_word
    );
        integer    base;
        reg [7:0]  got_hdr;
        reg [31:0] got_word;
        begin
            base = pkt_idx * 5;
            if ((base + 5) > rx_count) begin
                $display("[FAIL] Packet #%0d missing (rx_count=%0d)", pkt_idx, rx_count);
                err_cnt = err_cnt + 1;
            end else begin
                got_hdr  = rx_buf[base];
                got_word = {rx_buf[base + 4], rx_buf[base + 3], rx_buf[base + 2], rx_buf[base + 1]};
                if ((got_hdr === exp_hdr) && (got_word === exp_word)) begin
                    $display("[PASS] Packet #%0d: hdr=0x%02h data=0x%08h", pkt_idx, got_hdr, got_word);
                    pass_cnt = pass_cnt + 1;
                end else begin
                    $display("[FAIL] Packet #%0d: got hdr=0x%02h data=0x%08h | exp hdr=0x%02h data=0x%08h",
                             pkt_idx, got_hdr, got_word, exp_hdr, exp_word);
                    err_cnt = err_cnt + 1;
                end
            end
        end
    endtask

    // Verify single byte
    task check_byte(
        input integer byte_idx,
        input [7:0]   exp_val
    );
        begin
            if (byte_idx >= rx_count) begin
                $display("[FAIL] Byte #%0d missing (rx_count=%0d)", byte_idx, rx_count);
                err_cnt = err_cnt + 1;
            end else if (rx_buf[byte_idx] === exp_val) begin
                $display("[PASS] Byte #%0d: 0x%02h", byte_idx, rx_buf[byte_idx]);
                pass_cnt = pass_cnt + 1;
            end else begin
                $display("[FAIL] Byte #%0d: got 0x%02h | exp 0x%02h", byte_idx, rx_buf[byte_idx], exp_val);
                err_cnt = err_cnt + 1;
            end
        end
    endtask

    // =================== Test Tasks =========================

    // UART send byte - 921_600 baud (8N1)
    task send_uart_byte(input [7:0] data);
        integer i;
        begin
            // Start bit (0)
            rx = 1'b0;
            #(BIT_PERIOD_NS);

            // 8 data bits (LSB first)
            for (i = 0; i < 8; i = i + 1) begin
                rx = data[i];
                #(BIT_PERIOD_NS);
            end

            // Stop bit (1)
            rx = 1'b1;
            #(BIT_PERIOD_NS);

            // Delay between bytes
            #2000;
        end
    endtask

    // Send full 17-byte TDC configuration (0x80 + Reg 0..16)
    task send_wr_config(
        input [7:0] reg2_val,
        input [7:0] reg7_val
    );
        begin
            send_uart_byte(8'h80);      // Write config opcode
            send_uart_byte(8'h3F);      // Reg 0: PIN_ENA_STOP1..4 + LVDS_OUT
            send_uart_byte(8'h0F);      // Reg 1: HIT_ENA_STOP1..4
            send_uart_byte(reg2_val);   // Reg 2: STOP/REF width + SDR(0)/DDR(1)
            send_uart_byte(8'h40);      // Reg 3
            send_uart_byte(8'h0D);      // Reg 4
            send_uart_byte(8'h03);      // Reg 5
            send_uart_byte(8'hC0);      // Reg 6
            send_uart_byte(reg7_val);   // Reg 7 (0x53=0ps, 0x73=+320ps)
            send_uart_byte(8'hA1);      // Reg 8  (ams Fixed)
            send_uart_byte(8'h13);      // Reg 9  (ams Fixed)
            send_uart_byte(8'h00);      // Reg 10 (ams Fixed)
            send_uart_byte(8'h0A);      // Reg 11 (ams Fixed)
            send_uart_byte(8'hCC);      // Reg 12 (ams Fixed)
            send_uart_byte(8'hCC);      // Reg 13 (ams Fixed)
            send_uart_byte(8'hF1);      // Reg 14 (ams Fixed)
            send_uart_byte(8'h7D);      // Reg 15 (ams Fixed)
            send_uart_byte(8'h04);      // Reg 16: CMOS inputs
            #40000;                     // Wait for 18-byte SPI transfer
        end
    endtask

    // Send back-to-back SDR frames
    task automatic send_tdc_frame_sdr(
        input integer            ch,
        input [MAX_BURST*32-1:0] samples,
        input integer            num_samples,
        input integer            frame_width
    );
        integer    s;
        integer    b;
        reg [31:0] cur_sample;
        begin
            if ((ch < 1) || (ch > 4) || (num_samples < 1) || (num_samples > MAX_BURST) ||
                (frame_width < 14) || (frame_width > 32)) begin
                $display("[%0t] ERROR: send_tdc_frame_sdr invalid args (ch=%0d, n=%0d, w=%0d)",
                         $realtime, ch, num_samples, frame_width);
            end else begin
                @(negedge lclkoutp_tdc);
                #0.3;

                for (s = num_samples - 1; s >= 0; s = s - 1) begin
                    cur_sample  = samples[s*32 +: 32];
                    frame_p[ch] = 1'b1;
                    frame_n[ch] = 1'b0;

                    for (b = frame_width - 1; b >= 0; b = b - 1) begin
                        sdo_p[ch] = cur_sample[b];
                        sdo_n[ch] = ~cur_sample[b];

                        if (b == (frame_width - 9)) begin
                            frame_p[ch] = 1'b0;
                            frame_n[ch] = 1'b1;
                        end

                        @(negedge lclkoutp_tdc);
                        #0.3;
                    end
                end

                frame_p[ch] = 1'b0;
                frame_n[ch] = 1'b1;
                sdo_p[ch]   = 1'b0;
                sdo_n[ch]   = 1'b1;
            end
        end
    endtask

    // Send back-to-back DDR frames
    task automatic send_tdc_frame_ddr(
        input integer            ch,
        input [MAX_BURST*32-1:0] samples,
        input integer            num_samples,
        input integer            frame_width
    );
        integer    s;
        integer    b;
        reg [31:0] cur_sample;
        begin
            if ((ch < 1) || (ch > 4) || (num_samples < 1) || (num_samples > MAX_BURST) ||
                (frame_width < 14) || (frame_width > 32) || ((frame_width % 2) != 0)) begin
                $display("[%0t] ERROR: send_tdc_frame_ddr invalid args (ch=%0d, n=%0d, w=%0d)",
                         $realtime, ch, num_samples, frame_width);
            end else begin
                @(negedge lclkoutp_tdc);
                #0.3;

                for (s = num_samples - 1; s >= 0; s = s - 1) begin
                    cur_sample  = samples[s*32 +: 32];
                    frame_p[ch] = 1'b1;
                    frame_n[ch] = 1'b0;

                    for (b = frame_width - 1; b >= 1; b = b - 2) begin
                        // Even/upper bit launched after negedge LCLKOUTP
                        sdo_p[ch] = cur_sample[b];
                        sdo_n[ch] = ~cur_sample[b];

                        // In DDR mode FRAME stays high for 4 full LCLKOUT cycles (8 bits)
                        if (b == (frame_width - 9)) begin
                            frame_p[ch] = 1'b0;
                            frame_n[ch] = 1'b1;
                        end

                        // Odd/lower bit launched after posedge LCLKOUTP
                        @(posedge lclkoutp_tdc);
                        #0.3;
                        sdo_p[ch] = cur_sample[b - 1];
                        sdo_n[ch] = ~cur_sample[b - 1];

                        // Wait for next negedge LCLKOUTP for next pair (or next frame)
                        @(negedge lclkoutp_tdc);
                        #0.3;
                    end
                end

                frame_p[ch] = 1'b0;
                frame_n[ch] = 1'b1;
                sdo_p[ch]   = 1'b0;
                sdo_n[ch]   = 1'b1;
            end
        end
    endtask

    // Send dummy config bytes from TDC -> FPGA on SPI MISO
    task send_config_from_TDC;
        integer i;
        begin
            for (i = 0; i < (18 * 8); i = i + 1) begin
                @(posedge spisclko);
                spisdi = i % 2;
            end
        end
    endtask

    // =================== Sample Arrays ======================
    reg [3*32-1:0] ch1_sdr_burst;
    reg [3*32-1:0] ch2_sdr_burst;
    reg [3*32-1:0] ch3_sdr_burst;
    reg [3*32-1:0] ch4_sdr_burst;

    reg [3*32-1:0] ch1_ddr_burst;
    reg [3*32-1:0] ch2_ddr_burst;
    reg [3*32-1:0] ch3_ddr_burst;
    reg [3*32-1:0] ch4_ddr_burst;

    reg [2*32-1:0] ch1_ddr14;
    reg [2*32-1:0] ch3_ddr14;

    // =================== Main Program =======================
    initial begin
        $timeformat(-6, 3, " us", 10);

        // Inputs
        rx         = 1'b1;
        spisdi     = 1'b0;
        frame_p    = 4'b0000;
        frame_n    = 4'b1111;
        sdo_p      = 4'b0000;
        sdo_n      = 4'b1111;
        tdc_int    = 1'b1;
        tdc_parity = 1'b0;
        rx_count   = 0;
        pass_cnt   = 0;
        err_cnt    = 0;

        // SDR 32-bit patterns
        ch1_sdr_burst = {32'h1122_3301, 32'h1122_3302, 32'h1122_3303};
        ch2_sdr_burst = {32'h2233_4401, 32'h2233_4402, 32'h2233_4403};
        ch3_sdr_burst = {32'h3344_5501, 32'h3344_5502, 32'h3344_5503};
        ch4_sdr_burst = {32'h4455_6601, 32'h4455_6602, 32'h4455_6603};

        // DDR 32-bit patterns
        ch1_ddr_burst = {32'hA511_5A01, 32'hCAAA_ACF0, 32'h1357_9BDF};
        ch2_ddr_burst = {32'hA522_5A02, 32'hCAAA_ACF0, 32'h2468_ACE0};
        ch3_ddr_burst = {32'hA533_5A03, 32'hCAAA_ACF0, 32'hF0E1_D2C3};
        ch4_ddr_burst = {32'hA544_5A04, 32'hCAAA_ACF0, 32'h0F1E_2D3C};

        // DDR 14-bit patterns
        ch1_ddr14     = {32'h0000_3A51, 32'h0000_25AE};
        ch3_ddr14     = {32'h0000_1C3D, 32'h0000_3967};

        // 1. Wait for PLL lock and PRESETN release
        #100000;

        // 2. Four channel SDR transfers
        send_uart_byte(8'h30);          // Power on Reset
        #100000;                        // tPOR >= 100 us
        send_wr_config(8'h1F, 8'h53);   // 20b STOP + 12b REF, SDR
        send_uart_byte(8'h18);          // Init + clear FIFOs + enter $STREAM_FIFO
        #50000;

        rx_count = 0;
        fork
            send_tdc_frame_sdr(1, ch1_sdr_burst, 3, 32);
            send_tdc_frame_sdr(2, ch2_sdr_burst, 3, 32);
            send_tdc_frame_sdr(3, ch3_sdr_burst, 3, 32);
            send_tdc_frame_sdr(4, ch4_sdr_burst, 3, 32);
        join
        #750000;

        check_data_pkt(0,  8'hA1, 32'h1122_3301);
        check_data_pkt(1,  8'hA2, 32'h2233_4401);
        check_data_pkt(2,  8'hA3, 32'h3344_5501);
        check_data_pkt(3,  8'hA4, 32'h4455_6601);
        check_data_pkt(4,  8'hA1, 32'h1122_3302);
        check_data_pkt(5,  8'hA2, 32'h2233_4402);
        check_data_pkt(6,  8'hA3, 32'h3344_5502);
        check_data_pkt(7,  8'hA4, 32'h4455_6602);
        check_data_pkt(8,  8'hA1, 32'h1122_3303);
        check_data_pkt(9,  8'hA2, 32'h2233_4403);
        check_data_pkt(10, 8'hA3, 32'h3344_5503);
        check_data_pkt(11, 8'hA4, 32'h4455_6603);

        // 3. Four channel DDR transfers
        send_uart_byte(8'h01);          // CMD_STOP_STREAM
        #30000;
        send_wr_config(8'h3F, 8'h73);   // 20b STOP + 12b REF, DDR, +320 ps
        send_uart_byte(8'h18);          // Init + clear FIFOs + enter $STREAM_FIFO
        #50000;

        rx_count = 0;
        fork
            send_tdc_frame_ddr(1, ch1_ddr_burst, 3, 32);
            send_tdc_frame_ddr(2, ch2_ddr_burst, 3, 32);
            send_tdc_frame_ddr(3, ch3_ddr_burst, 3, 32);
            send_tdc_frame_ddr(4, ch4_ddr_burst, 3, 32);
        join
        #750000;

        check_data_pkt(0,  8'hA1, 32'hA511_5A01);
        check_data_pkt(1,  8'hA2, 32'hA522_5A02);
        check_data_pkt(2,  8'hA3, 32'hA533_5A03);
        check_data_pkt(3,  8'hA4, 32'hA544_5A04);
        check_data_pkt(4,  8'hA1, 32'hCAAA_ACF0);
        check_data_pkt(5,  8'hA2, 32'hCAAA_ACF0);
        check_data_pkt(6,  8'hA3, 32'hCAAA_ACF0);
        check_data_pkt(7,  8'hA4, 32'hCAAA_ACF0);
        check_data_pkt(8,  8'hA1, 32'h1357_9BDF);
        check_data_pkt(9,  8'hA2, 32'h2468_ACE0);
        check_data_pkt(10, 8'hA3, 32'hF0E1_D2C3);
        check_data_pkt(11, 8'hA4, 32'h0F1E_2D3C);

        // 4. Two channel 14-bit frame transfer
        send_uart_byte(8'h01);          // CMD_STOP_STREAM
        #30000;
        send_wr_config(8'h20, 8'h73);   // 14b STOP + 0b REF, DDR
        send_uart_byte(8'h18);          // Init + clear FIFOs + enter $STREAM_FIFO
        #50000;

        rx_count = 0;
        fork
            send_tdc_frame_ddr(1, ch1_ddr14, 2, 14);
            send_tdc_frame_ddr(3, ch3_ddr14, 2, 14);
        join
        #300000;

        check_data_pkt(0, 8'hA1, 32'h0000_3A51);
        check_data_pkt(1, 8'hA3, 32'h0000_1C3D);
        check_data_pkt(2, 8'hA1, 32'h0000_25AE);
        check_data_pkt(3, 8'hA3, 32'h0000_3967);

        // 5. Stop stream + 3-byte CMD_PING (DDR capture on CH2/CH4) + CLR_FIFO + RD_CFG
        send_uart_byte(8'h01);          // CMD_STOP_STREAM
        #30000;

        tdc_int    = 1'b0;
        tdc_parity = 1'b1;
        fork
            send_tdc_frame_ddr(2, {32'h0000_2A55}, 1, 14);
            send_tdc_frame_ddr(4, {32'h0000_15AA}, 1, 14);
        join
        #5000;

        // Expect RSP_PING: 0x04, STATUS_FIFO = 0x0A, STATUS_TDC = 0x03
        rx_count = 0;
        send_uart_byte(8'h03);          // CMD_PING
        #60000;
        check_byte(0, 8'h04);
        check_byte(1, 8'h0A);
        check_byte(2, 8'h03);

        // Clear all 4 FIFOs and deassert TDC_INT
        send_uart_byte(8'h02);          // CMD_CLR_FIFO
        #30000;
        tdc_int    = 1'b1;
        tdc_parity = 1'b1;

        // Expect RSP_PING: 0x04, STATUS_FIFO = 0x00, STATUS_TDC = 0x01
        rx_count = 0;
        send_uart_byte(8'h03);          // CMD_PING
        #60000;
        check_byte(0, 8'h04);
        check_byte(1, 8'h00);
        check_byte(2, 8'h01);

        // Read config
        rx_count = 0;
        send_uart_byte(8'h40);
        send_config_from_TDC();
        #250000;
        check_byte(0, 8'h41);

        $display("============================================================");
        $display("=== SIMULATION COMPLETE: PASS=%0d, FAIL=%0d ===", pass_cnt, err_cnt);
        $display("============================================================");
        $stop;
    end

endmodule
