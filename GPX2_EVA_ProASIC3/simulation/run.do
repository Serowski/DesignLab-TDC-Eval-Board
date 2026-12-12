quietly set ACTELLIBNAME ProASIC3
quietly set PROJECT_DIR "C:/Users/kamil/OneDrive/Pulpit/glb_125mhz/GPX2_EVA_ProASIC3"
source "${PROJECT_DIR}/simulation/bfmtovec_compile.tcl";

if {[file exists presynth/_info]} {
   echo "INFO: Simulation library presynth already exists"
} else {
   file delete -force presynth 
   vlib presynth
}
vmap presynth presynth
vmap proasic3 "C:/Microsemi/Libero_SoC_v11.9/Designer/lib/modelsim/precompiled/vlog/proasic3"
if {[file exists COREAPB3_LIB/_info]} {
   echo "INFO: Simulation library COREAPB3_LIB already exists"
} else {
   file delete -force COREAPB3_LIB 
   vlib COREAPB3_LIB
}
vmap COREAPB3_LIB "COREAPB3_LIB"
if {[file exists CORESPI_LIB/_info]} {
   echo "INFO: Simulation library CORESPI_LIB already exists"
} else {
   file delete -force CORESPI_LIB 
   vlib CORESPI_LIB
}
vmap CORESPI_LIB "CORESPI_LIB"

vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/hdl/CH_ID.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/smartgen/PLL_clock/PLL_clock.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/hdl/fast_async_fifo_256x36.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/hdl/fifo_apb_bridge.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/hdl/lvds_rx_channel.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core/acmtable.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core/debugblk.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core/instructions.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core/instructnvm_bb.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core/iram512x9_pa3.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core/instructram.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core/ram128x8_rtl.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core/ram256x16_pa3.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core/ram256x8_rtl.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core/ramblocks.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core/coreabc.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/CoreUARTapb_0/rtl/vlog/core/Clock_gen.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/CoreUARTapb_0/rtl/vlog/core/Rx_async.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/CoreUARTapb_0/rtl/vlog/core/Tx_async.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/CoreUARTapb_0/rtl/vlog/core/fifo_256x8.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/CoreUARTapb_0/rtl/vlog/core/CoreUART.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/CoreUARTapb_0/rtl/vlog/core/CoreUARTapb.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work COREAPB3_LIB "${PROJECT_DIR}/component/Actel/DirectCore/CoreAPB3/4.2.100/rtl/vlog/core/coreapb3_muxptob3.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work COREAPB3_LIB "${PROJECT_DIR}/component/Actel/DirectCore/CoreAPB3/4.2.100/rtl/vlog/core/coreapb3_iaddr_reg.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work COREAPB3_LIB "${PROJECT_DIR}/component/Actel/DirectCore/CoreAPB3/4.2.100/rtl/vlog/core/coreapb3.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work CORESPI_LIB "${PROJECT_DIR}/component/Actel/DirectCore/CORESPI/5.2.104/rtl/vlog/core/spi_clockmux.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work CORESPI_LIB "${PROJECT_DIR}/component/Actel/DirectCore/CORESPI/5.2.104/rtl/vlog/core/spi_chanctrl.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work CORESPI_LIB "${PROJECT_DIR}/component/Actel/DirectCore/CORESPI/5.2.104/rtl/vlog/core/spi_control.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work CORESPI_LIB "${PROJECT_DIR}/component/Actel/DirectCore/CORESPI/5.2.104/rtl/vlog/core/spi_fifo.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work CORESPI_LIB "${PROJECT_DIR}/component/Actel/DirectCore/CORESPI/5.2.104/rtl/vlog/core/spi_rf.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work CORESPI_LIB "${PROJECT_DIR}/component/Actel/DirectCore/CORESPI/5.2.104/rtl/vlog/core/spi.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work CORESPI_LIB "${PROJECT_DIR}/component/Actel/DirectCore/CORESPI/5.2.104/rtl/vlog/core/corespi.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" -vlog01compat -work presynth "${PROJECT_DIR}/component/work/top_m1/top_m1.v"
vlog "+incdir+${PROJECT_DIR}/component/work/top_m1/COREABC_0/rtl/vlog/core" "+incdir+${PROJECT_DIR}/stimulus" -vlog01compat -work presynth "${PROJECT_DIR}/stimulus/tb_system_4channels.v"

vsim -L proasic3 -L presynth -L COREAPB3_LIB -L CORESPI_LIB  -t 1ps presynth.tb_system_4channels
add wave /tb_system_4channels/*
add log -r /*
run 6000us
