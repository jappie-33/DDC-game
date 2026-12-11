// (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:module_ref:Video_pattern:1.0
// IP Revision: 1

(* X_CORE_INFO = "Video_pattern,Vivado 2025.2.1" *)
(* CHECK_LICENSE_TYPE = "design_1_Video_pattern_0_0,Video_pattern,{}" *)
(* CORE_GENERATION_INFO = "design_1_Video_pattern_0_0,Video_pattern,{x_ipProduct=Vivado 2025.2.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=Video_pattern,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module design_1_Video_pattern_0_0 (
  Clk,
  Rst,
  DisplayColor,
  iState,
  i_CountH,
  i_CountV,
  Color1,
  Color2,
  Color3,
  Color4,
  Color5,
  Color6,
  Color7,
  Color8,
  Color9,
  SelectSquare,
  oRed,
  oBlue,
  oGreen,
  oActive,
  newFrame
);

(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 Clk CLK" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Clk, ASSOCIATED_RESET Rst, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *)
input wire Clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 Rst RST" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
input wire Rst;
input wire DisplayColor;
input wire [1 : 0] iState;
input wire [9 : 0] i_CountH;
input wire [9 : 0] i_CountV;
input wire [3 : 0] Color1;
input wire [3 : 0] Color2;
input wire [3 : 0] Color3;
input wire [3 : 0] Color4;
input wire [3 : 0] Color5;
input wire [3 : 0] Color6;
input wire [3 : 0] Color7;
input wire [3 : 0] Color8;
input wire [3 : 0] Color9;
input wire [3 : 0] SelectSquare;
output wire [7 : 0] oRed;
output wire [7 : 0] oBlue;
output wire [7 : 0] oGreen;
output wire oActive;
output wire newFrame;

  Video_pattern inst (
    .Clk(Clk),
    .Rst(Rst),
    .DisplayColor(DisplayColor),
    .iState(iState),
    .i_CountH(i_CountH),
    .i_CountV(i_CountV),
    .Color1(Color1),
    .Color2(Color2),
    .Color3(Color3),
    .Color4(Color4),
    .Color5(Color5),
    .Color6(Color6),
    .Color7(Color7),
    .Color8(Color8),
    .Color9(Color9),
    .SelectSquare(SelectSquare),
    .oRed(oRed),
    .oBlue(oBlue),
    .oGreen(oGreen),
    .oActive(oActive),
    .newFrame(newFrame)
  );
endmodule
