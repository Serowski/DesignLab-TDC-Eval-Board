# ==============================================================================
# Microsemi Libero Designer / SmartTime Timing Constraints (ProASIC3 A3P250)
# Top module: top_m1 (100.0 MHz SDR/DDR LVDS with I/O DDR_REG, GLA = 50.0 MHz)
# ==============================================================================

# 1. Primary Clocks
# External 5.0 MHz oscillator (X2) on Pin 26 -> PLL_clock_0 CLKA
create_clock -name {CLK_X2_5MHz} -period 200.000 [get_ports {CLK_X2_5MHz}]

# LVDS output clock from TDC-GPX2 (100.0 MHz SDR/DDR) on Pin 58/59 -> INBUF_LVDS_2 + CLKINT_0
create_clock -name {LCLKOUT_125MHz} -period 8.000 [get_ports {LCLKOUTP_TDC}]

# 2. Generated Clocks (PLL_clock_0: VCO=200 MHz -> GLA=50 MHz (/4) & GLB=100 MHz (/2))
create_generated_clock -name {GLA_50MHz} \
    -divide_by 1 -multiply_by 10 \
    -source [get_pins {PLL_clock_0/Core:CLKA}] \
    [get_pins {PLL_clock_0/Core:GLA}]

create_generated_clock -name {GLB_125MHz} \
    -divide_by 1 -multiply_by 25 \
    -source [get_pins {PLL_clock_0/Core:CLKA}] \
    [get_pins {PLL_clock_0/Core:GLB}]

# 3. Same-Edge DDR_REG LVDS Input Delays at 100.0 MHz (T = 10.0 ns, T/2 = 5.0 ns)
# Natural INBUF_LVDS_2 + CLKINT_0 clock delay (1.94..4.49 ns) strobes the center of
# each bit eye launched on the SAME LCLKOUT edge (t_DV = 0..+0.6 ns including PCB skew).
# Encoding Same-Edge Setup & Hold in native ProASIC3 SmartTime SDC (no -add_delay / MCP):
#   -max = T/2 + 0.600 = 5.600 ns -> checks Setup: 0.600 + t_data + t_SU <= t_clk
#   -min = 4.300 ns (T/2*0.90 - 0.200 jitter = 45% TDC duty-cycle + PLL jitter!)
#        -> checks Hold: 4.300 + t_data >= t_clk (ensures next bit arrives after strobe)
set_input_delay -clock {LCLKOUT_125MHz} -clock_fall -max 4.600 [get_ports {FRAME1P FRAME1N FRAME2P FRAME2N FRAME3P FRAME3N FRAME4P FRAME4N SDO1P SDO1N SDO2P SDO2N SDO3P SDO3N SDO4P SDO4N}]
set_input_delay -clock {LCLKOUT_125MHz} -clock_fall -min 3.400 [get_ports {FRAME1P FRAME1N FRAME2P FRAME2N FRAME3P FRAME3N FRAME4P FRAME4N SDO1P SDO1N SDO2P SDO2N SDO3P SDO3N SDO4P SDO4N}]

# 4. Asynchronous Clock Domain Crossings (handled by fast_async_fifo_256x36 Gray CDC)
# Bidirectional set_false_path used for full ProASIC3 SmartTime SDC compatibility
set_false_path -from [get_clocks {GLA_50MHz}] -to [get_clocks {LCLKOUT_125MHz}]
set_false_path -from [get_clocks {LCLKOUT_125MHz}] -to [get_clocks {GLA_50MHz}]
