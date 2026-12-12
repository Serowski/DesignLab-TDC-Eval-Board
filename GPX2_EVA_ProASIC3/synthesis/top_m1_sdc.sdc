# Top Level Design Parameters

# Clocks

create_clock -name {CLK_X2_5MHz} -period 200.000000 -waveform {0.000000 100.000000} CLK_X2_5MHz
create_clock -name {LCLKOUT_125MHz} -period 8.000000 -waveform {0.000000 4.000000} LCLKOUTP_TDC

# False Paths Between Clocks


# False Path Constraints


# Maximum Delay Constraints


# Multicycle Constraints


# Virtual Clocks
# Output Load Constraints
# Driving Cell Constraints
# Wire Loads
# set_wire_load_mode top

# Other Constraints
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {FRAME1N}
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {FRAME1P}
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {FRAME2N}
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {FRAME2P}
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {FRAME3N}
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {FRAME3P}
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {FRAME4N}
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {FRAME4P}
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {SDO1N}
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {SDO1P}
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {SDO2N}
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {SDO2P}
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {SDO3N}
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {SDO3P}
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {SDO4N}
set_input_delay 4.600 -clock {LCLKOUT_125MHz} -clock_fall {SDO4P}
