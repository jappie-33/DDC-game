// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
// Date        : Thu Dec  3 19:49:21 2026
// Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/kuipe/vivado/DDC-game/Game/Game.gen/sources_1/bd/design_1/ip/design_1_RandomNumberGenerator_0_0/design_1_RandomNumberGenerator_0_0_stub.v
// Design      : design_1_RandomNumberGenerator_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "design_1_RandomNumberGenerator_0_0,RandomNumberGenerator,{}" *) (* CORE_GENERATION_INFO = "design_1_RandomNumberGenerator_0_0,RandomNumberGenerator,{x_ipProduct=Vivado 2025.2.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=RandomNumberGenerator,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "RandomNumberGenerator,Vivado 2025.2.1" *) 
module design_1_RandomNumberGenerator_0_0(Clk, SeedChange, seed, color1, color2, color3, 
  color4, SelectSquare)
/* synthesis syn_black_box black_box_pad_pin="SeedChange,seed[3:0],color1[2:0],color2[2:0],color3[2:0],color4[2:0],SelectSquare[1:0]" */
/* synthesis syn_force_seq_prim="Clk" */;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 Clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input Clk /* synthesis syn_isclock = 1 */;
  input SeedChange;
  input [3:0]seed;
  output [2:0]color1;
  output [2:0]color2;
  output [2:0]color3;
  output [2:0]color4;
  output [1:0]SelectSquare;
endmodule
