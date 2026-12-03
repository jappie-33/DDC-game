transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xpm
vlib riviera/xil_defaultlib
vlib riviera/xlconcat_v2_1_7

vmap xpm riviera/xpm
vmap xil_defaultlib riviera/xil_defaultlib
vmap xlconcat_v2_1_7 riviera/xlconcat_v2_1_7

vlog -work xpm  -incr "+incdir+../../../../Game.gen/sources_1/bd/design_1/ipshared/623a" "+incdir+../../../../../../../../../AMDDesignTools/2025.2.1/Vivado/data/rsb/busdef" -l xpm -l xil_defaultlib -l xlconcat_v2_1_7 \
"C:/AMDDesignTools/2025.2.1/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vcom -work xpm -93  -incr \
"C:/AMDDesignTools/2025.2.1/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../Game.gen/sources_1/bd/design_1/ipshared/623a" "+incdir+../../../../../../../../../AMDDesignTools/2025.2.1/Vivado/data/rsb/busdef" -l xpm -l xil_defaultlib -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_Video_timings_0_0/sim/design_1_Video_timings_0_0.v" \
"../../../bd/design_1/ip/design_1_Video_pattern_0_0/sim/design_1_Video_pattern_0_0.v" \
"../../../bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0_clk_wiz.v" \
"../../../bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0.v" \

vcom -work xil_defaultlib -93  -incr \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/d57c/src/ClockGen.vhd" \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/d57c/src/SyncAsync.vhd" \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/d57c/src/SyncAsyncReset.vhd" \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/d57c/src/DVI_Constants.vhd" \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/d57c/src/OutputSERDES.vhd" \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/d57c/src/TMDS_Encoder.vhd" \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/d57c/src/rgb2dvi.vhd" \
"../../../bd/design_1/ip/design_1_rgb2dvi_0_0/sim/design_1_rgb2dvi_0_0.vhd" \

vlog -work xlconcat_v2_1_7  -incr -v2k5 "+incdir+../../../../Game.gen/sources_1/bd/design_1/ipshared/623a" "+incdir+../../../../../../../../../AMDDesignTools/2025.2.1/Vivado/data/rsb/busdef" -l xpm -l xil_defaultlib -l xlconcat_v2_1_7 \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/9c1a/hdl/xlconcat_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../Game.gen/sources_1/bd/design_1/ipshared/623a" "+incdir+../../../../../../../../../AMDDesignTools/2025.2.1/Vivado/data/rsb/busdef" -l xpm -l xil_defaultlib -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_xlconcat_0_0/sim/design_1_xlconcat_0_0.v" \
"../../../bd/design_1/ip/design_1_CounterFrames_0_0/sim/design_1_CounterFrames_0_0.v" \
"../../../bd/design_1/ip/design_1_RandomSeedGenerator_0_0/sim/design_1_RandomSeedGenerator_0_0.v" \
"../../../bd/design_1/ip/design_1_RandomNumberGenerator_0_0/sim/design_1_RandomNumberGenerator_0_0.v" \
"../../../bd/design_1/ip/design_1_ShowColorAtRestart_0_0/sim/design_1_ShowColorAtRestart_0_0.v" \
"../../../bd/design_1/sim/design_1.v" \

vlog -work xil_defaultlib \
"glbl.v"

