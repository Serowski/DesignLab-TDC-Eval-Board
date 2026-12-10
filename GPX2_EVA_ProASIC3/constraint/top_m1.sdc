# ==============================================================================
# Microsemi Libero Designer / SmartTime Timing Constraints (ProASIC3 A3P250)
# Top module: top_m1 (SDR / DDR LVDS @ 50.0 MHz)
# ==============================================================================

# 1. Primary Clocks
# External 5.0 MHz oscillator (X2) on Pin 26 -> PLL_clock_0 CLKA
create_clock -name {CLK_X2_5MHz} -period 200.000 [get_ports {CLK_X2_5MHz}]

# LVDS output clock from TDC-GPX2 (50.0 MHz SDR/DDR) on Pin 58/59 -> CLKBUF_LVDS
create_clock -name {LCLKOUT_50MHz} -period 20.000 [get_ports {LCLKOUTP_TDC}]

# 2. Generated Clocks (PLL_clock_0: 5 MHz -> 50 MHz GLA & 50 MHz GLB)
create_generated_clock -name {GLA_50MHz} \
    -divide_by 1 -multiply_by 10 \
    -source [get_pins {PLL_clock_0/Core:CLKA}] \
    [get_pins {PLL_clock_0/Core:GLA}]

create_generated_clock -name {GLB_50MHz} \
    -divide_by 1 -multiply_by 10 \
    -source [get_pins {PLL_clock_0/Core:CLKA}] \
    [get_pins {PLL_clock_0/Core:GLB}]

# 3. Edge-Aligned DDR LVDS Input Delays (TDC-GPX2 t_DV,LVDS: 0..+320 ps + PCB skew)
# Conservative min = 0.000 ns guarantees Hold even at default Reg7=0x53 (0 ps);
# Reg7=0x73 (+320 ps) adds extra silicon Hold margin.
# Note: ProASIC3 SmartTime v11.9 does not support -add_delay; single -clock_fall pair
# checks Hold=0 ns on negedge FFs (frame_r/sdo_hi_r) and Setup=T/2 on posedge FF (sdo_lo_r).
set_input_delay -clock {LCLKOUT_50MHz} -clock_fall -max 0.600 [get_ports {FRAME1P FRAME1N FRAME2P FRAME2N FRAME3P FRAME3N FRAME4P FRAME4N SDO1P SDO1N SDO2P SDO2N SDO3P SDO3N SDO4P SDO4N}]
set_input_delay -clock {LCLKOUT_50MHz} -clock_fall -min 0.000 [get_ports {FRAME1P FRAME1N FRAME2P FRAME2N FRAME3P FRAME3N FRAME4P FRAME4N SDO1P SDO1N SDO2P SDO2N SDO3P SDO3N SDO4P SDO4N}]

# 4. Asynchronous Clock Domain Crossings (handled by INFRAME_FIFO1..4 Gray CDC)
# Bidirectional set_false_path used for full ProASIC3 SmartTime SDC compatibility
set_false_path -from [get_clocks {GLA_50MHz}] -to [get_clocks {LCLKOUT_50MHz}]
set_false_path -from [get_clocks {LCLKOUT_50MHz}] -to [get_clocks {GLA_50MHz}]
