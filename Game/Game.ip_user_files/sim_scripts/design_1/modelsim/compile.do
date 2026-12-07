vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/xlconcat_v2_1_7

vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap xlconcat_v2_1_7 modelsim_lib/msim/xlconcat_v2_1_7

vlog -work xpm  -incr -mfcu  -sv "+incdir+../../../../Game.gen/sources_1/bd/design_1/ipshared/623a" "+incdir+../../../../../../../../../AMDDesignTools/2025.2.1/Vivado/data/rsb/busdef" \
"C:/AMDDesignTools/2025.2.1/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vcom -work xpm  -93  \
"C:/AMDDesignTools/2025.2.1/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../Game.gen/sources_1/bd/design_1/ipshared/623a" "+incdir+../../../../../../../../../AMDDesignTools/2025.2.1/Vivado/data/rsb/busdef" \
"../../../bd/design_1/ip/design_1_Video_timings_0_0/sim/design_1_Video_timings_0_0.v" \
"../../../bd/design_1/ip/design_1_Video_pattern_0_0/sim/design_1_Video_pattern_0_0.v" \
"../../../bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0_clk_wiz.v" \
"../../../bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0.v" \

vcom -work xil_defaultlib  -93  \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/d57c/src/ClockGen.vhd" \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/d57c/src/SyncAsync.vhd" \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/d57c/src/SyncAsyncReset.vhd" \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/d57c/src/DVI_Constants.vhd" \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/d57c/src/OutputSERDES.vhd" \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/d57c/src/TMDS_Encoder.vhd" \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/d57c/src/rgb2dvi.vhd" \
"../../../bd/design_1/ip/design_1_rgb2dvi_0_0/sim/design_1_rgb2dvi_0_0.vhd" \

vlog -work xlconcat_v2_1_7  -incr -mfcu  "+incdir+../../../../Game.gen/sources_1/bd/design_1/ipshared/623a" "+incdir+../../../../../../../../../AMDDesignTools/2025.2.1/Vivado/data/rsb/busdef" \
"../../../../Game.gen/sources_1/bd/design_1/ipshared/9c1a/hdl/xlconcat_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../Game.gen/sources_1/bd/design_1/ipshared/623a" "+incdir+../../../../../../../../../AMDDesignTools/2025.2.1/Vivado/data/rsb/busdef" \
"../../../bd/design_1/ip/design_1_xlconcat_0_0/sim/design_1_xlconcat_0_0.v" \
"../../../bd/design_1/ip/design_1_CounterFrames_0_0/sim/design_1_CounterFrames_0_0.v" \
"../../../bd/design_1/ip/design_1_RandomSeedGenerator_0_0/sim/design_1_RandomSeedGenerator_0_0.v" \
"../../../bd/design_1/ip/design_1_RandomNumberGenerator_0_0/sim/design_1_RandomNumberGenerator_0_0.v" \
"../../../bd/design_1/ip/design_1_ShowColorAtRestart_0_0/sim/design_1_ShowColorAtRestart_0_0.v" \
"../../../bd/design_1/sim/design_1.v" \

vlog -work xil_defaultlib \
"glbl.v"

