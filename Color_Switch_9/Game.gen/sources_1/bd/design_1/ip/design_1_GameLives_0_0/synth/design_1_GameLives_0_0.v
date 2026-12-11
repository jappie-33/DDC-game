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


// IP VLNV: xilinx.com:module_ref:GameLives:1.0
// IP Revision: 1

(* X_CORE_INFO = "GameLives,Vivado 2025.2.1" *)
(* CHECK_LICENSE_TYPE = "design_1_GameLives_0_0,GameLives,{}" *)
(* CORE_GENERATION_INFO = "design_1_GameLives_0_0,GameLives,{x_ipProduct=Vivado 2025.2.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=GameLives,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module design_1_GameLives_0_0 (
  iRst,
  iResetLives,
  iClk,
  iCheck,
  iGameActive,
  iShapeX,
  iShapeY,
  iShapeSize,
  iColor1,
  iColor2,
  iColor3,
  iColor4,
  iColor5,
  iColor6,
  iColor7,
  iColor8,
  iColor9,
  iSelectSquare,
  oLEDs,
  oGameOver
);

input wire iRst;
input wire iResetLives;
input wire iClk;
input wire iCheck;
input wire iGameActive;
input wire [9 : 0] iShapeX;
input wire [9 : 0] iShapeY;
input wire [5 : 0] iShapeSize;
input wire [3 : 0] iColor1;
input wire [3 : 0] iColor2;
input wire [3 : 0] iColor3;
input wire [3 : 0] iColor4;
input wire [3 : 0] iColor5;
input wire [3 : 0] iColor6;
input wire [3 : 0] iColor7;
input wire [3 : 0] iColor8;
input wire [3 : 0] iColor9;
input wire [3 : 0] iSelectSquare;
output wire [3 : 0] oLEDs;
output wire oGameOver;

  GameLives inst (
    .iRst(iRst),
    .iResetLives(iResetLives),
    .iClk(iClk),
    .iCheck(iCheck),
    .iGameActive(iGameActive),
    .iShapeX(iShapeX),
    .iShapeY(iShapeY),
    .iShapeSize(iShapeSize),
    .iColor1(iColor1),
    .iColor2(iColor2),
    .iColor3(iColor3),
    .iColor4(iColor4),
    .iColor5(iColor5),
    .iColor6(iColor6),
    .iColor7(iColor7),
    .iColor8(iColor8),
    .iColor9(iColor9),
    .iSelectSquare(iSelectSquare),
    .oLEDs(oLEDs),
    .oGameOver(oGameOver)
  );
endmodule
