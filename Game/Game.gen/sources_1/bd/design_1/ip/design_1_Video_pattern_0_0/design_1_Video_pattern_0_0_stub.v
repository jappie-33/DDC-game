// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
// Date        : Wed Nov 18 20:27:38 2026
// Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/kuipe/vivado/Game/Game.gen/sources_1/bd/design_1/ip/design_1_Video_pattern_0_0/design_1_Video_pattern_0_0_stub.v
// Design      : design_1_Video_pattern_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "design_1_Video_pattern_0_0,Video_pattern,{}" *) (* CORE_GENERATION_INFO = "design_1_Video_pattern_0_0,Video_pattern,{x_ipProduct=Vivado 2025.2.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=Video_pattern,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "Video_pattern,Vivado 2025.2.1" *) 
module design_1_Video_pattern_0_0(iClk, iRst, i_CountH, i_CountV, oRed, oBlue, oGreen, 
  oActive)
/* synthesis syn_black_box black_box_pad_pin="iClk,iRst,i_CountH[9:0],i_CountV[9:0],oRed[7:0],oBlue[7:0],oGreen[7:0],oActive" */;
  input iClk;
  input iRst;
  input [9:0]i_CountH;
  input [9:0]i_CountV;
  output [7:0]oRed;
  output [7:0]oBlue;
  output [7:0]oGreen;
  output oActive;
endmodule
