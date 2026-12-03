// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
// Date        : Thu Dec  3 18:11:13 2026
// Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/kuipe/vivado/DDC-game/Game/Game.gen/sources_1/bd/design_1/ip/design_1_Video_pattern_0_0/design_1_Video_pattern_0_0_sim_netlist.v
// Design      : design_1_Video_pattern_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_Video_pattern_0_0,Video_pattern,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "Video_pattern,Vivado 2025.2.1" *) 
(* NotValidForBitStream *)
module design_1_Video_pattern_0_0
   (Clk,
    Rst,
    DisplayColor,
    i_CountH,
    i_CountV,
    Color1,
    Color2,
    Color3,
    Color4,
    oRed,
    oBlue,
    oGreen,
    oActive,
    newFrame);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 Clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Clk, ASSOCIATED_RESET Rst, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input Clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 Rst RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input Rst;
  input DisplayColor;
  input [9:0]i_CountH;
  input [9:0]i_CountV;
  input [2:0]Color1;
  input [2:0]Color2;
  input [2:0]Color3;
  input [2:0]Color4;
  output [7:0]oRed;
  output [7:0]oBlue;
  output [7:0]oGreen;
  output oActive;
  output newFrame;

  wire Clk;
  wire [2:0]Color1;
  wire [2:0]Color2;
  wire [2:0]Color3;
  wire [2:0]Color4;
  wire DisplayColor;
  wire [9:0]i_CountH;
  wire [9:0]i_CountV;
  wire inst_n_1;
  wire newFrame;
  wire newFrame_INST_0_i_1_n_0;
  wire newFrame_INST_0_i_3_n_0;
  wire newFrame_INST_0_i_4_n_0;
  wire oActive;
  wire [6:6]\^oBlue ;
  wire [7:5]\^oGreen ;
  wire [6:6]\^oRed ;

  assign oBlue[7] = \^oBlue [6];
  assign oBlue[6] = \^oBlue [6];
  assign oBlue[5] = \^oBlue [6];
  assign oBlue[4] = \^oBlue [6];
  assign oBlue[3] = \^oBlue [6];
  assign oBlue[2] = \^oBlue [6];
  assign oBlue[1] = \^oBlue [6];
  assign oBlue[0] = \^oBlue [6];
  assign oGreen[7] = \^oGreen [7];
  assign oGreen[6] = \^oGreen [5];
  assign oGreen[5] = \^oGreen [5];
  assign oGreen[4] = \^oGreen [5];
  assign oGreen[3] = \^oGreen [5];
  assign oGreen[2] = \^oGreen [5];
  assign oGreen[1] = \^oGreen [5];
  assign oGreen[0] = \^oGreen [5];
  assign oRed[7] = \^oRed [6];
  assign oRed[6] = \^oRed [6];
  assign oRed[5] = \^oRed [6];
  assign oRed[4] = \^oRed [6];
  assign oRed[3] = \^oRed [6];
  assign oRed[2] = \^oRed [6];
  assign oRed[1] = \^oRed [6];
  assign oRed[0] = \^oRed [6];
  design_1_Video_pattern_0_0_Video_pattern inst
       (.Clk(Clk),
        .Color1(Color1),
        .Color2(Color2),
        .Color3(Color3),
        .Color4(Color4),
        .DisplayColor(DisplayColor),
        .Q({\^oRed ,\^oGreen [7],\^oGreen [5],\^oBlue }),
        .i_CountH(i_CountH),
        .i_CountV(i_CountV),
        .i_CountV_8_sp_1(inst_n_1),
        .oActive(oActive));
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    newFrame_INST_0
       (.I0(newFrame_INST_0_i_1_n_0),
        .I1(i_CountH[1]),
        .I2(i_CountH[2]),
        .I3(i_CountH[3]),
        .I4(inst_n_1),
        .I5(newFrame_INST_0_i_3_n_0),
        .O(newFrame));
  LUT5 #(
    .INIT(32'h00200000)) 
    newFrame_INST_0_i_1
       (.I0(i_CountV[0]),
        .I1(i_CountH[9]),
        .I2(i_CountH[0]),
        .I3(i_CountH[6]),
        .I4(newFrame_INST_0_i_4_n_0),
        .O(newFrame_INST_0_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    newFrame_INST_0_i_3
       (.I0(i_CountH[8]),
        .I1(i_CountH[7]),
        .I2(i_CountV[3]),
        .I3(i_CountV[2]),
        .I4(i_CountH[5]),
        .I5(i_CountH[4]),
        .O(newFrame_INST_0_i_3_n_0));
  LUT4 #(
    .INIT(16'h0001)) 
    newFrame_INST_0_i_4
       (.I0(i_CountV[6]),
        .I1(i_CountV[5]),
        .I2(i_CountV[4]),
        .I3(i_CountV[1]),
        .O(newFrame_INST_0_i_4_n_0));
endmodule

(* ORIG_REF_NAME = "Video_pattern" *) 
module design_1_Video_pattern_0_0_Video_pattern
   (oActive,
    i_CountV_8_sp_1,
    Q,
    i_CountH,
    i_CountV,
    DisplayColor,
    Color2,
    Color3,
    Color1,
    Color4,
    Clk);
  output oActive;
  output i_CountV_8_sp_1;
  output [3:0]Q;
  input [9:0]i_CountH;
  input [9:0]i_CountV;
  input DisplayColor;
  input [2:0]Color2;
  input [2:0]Color3;
  input [2:0]Color1;
  input [2:0]Color4;
  input Clk;

  wire Clk;
  wire [2:0]Color1;
  wire [2:0]Color2;
  wire [2:0]Color3;
  wire [2:0]Color4;
  wire DisplayColor;
  wire [3:0]Q;
  wire [23:7]data0;
  wire [23:15]data1;
  wire [23:7]data3;
  wire [9:0]i_CountH;
  wire [9:0]i_CountV;
  wire i_CountV_8_sn_1;
  wire inSquare20__8;
  wire inSquare2__0;
  wire inSquare30__7;
  wire inSquare3__2;
  wire oActive;
  wire oActive_INST_0_i_1_n_0;
  wire oActive_INST_0_i_2_n_0;
  wire \rgb[14]_i_1_n_0 ;
  wire \rgb[14]_i_2_n_0 ;
  wire \rgb[14]_i_3_n_0 ;
  wire \rgb[14]_i_5_n_0 ;
  wire \rgb[14]_i_7_n_0 ;
  wire \rgb[14]_i_8_n_0 ;
  wire \rgb[15]_i_1_n_0 ;
  wire \rgb[15]_i_2_n_0 ;
  wire \rgb[15]_i_4_n_0 ;
  wire \rgb[23]_i_10_n_0 ;
  wire \rgb[23]_i_12_n_0 ;
  wire \rgb[23]_i_13_n_0 ;
  wire \rgb[23]_i_14_n_0 ;
  wire \rgb[23]_i_15_n_0 ;
  wire \rgb[23]_i_16_n_0 ;
  wire \rgb[23]_i_17_n_0 ;
  wire \rgb[23]_i_1_n_0 ;
  wire \rgb[23]_i_21_n_0 ;
  wire \rgb[23]_i_22_n_0 ;
  wire \rgb[23]_i_23_n_0 ;
  wire \rgb[23]_i_2_n_0 ;
  wire \rgb[23]_i_3_n_0 ;
  wire \rgb[23]_i_4_n_0 ;
  wire \rgb[23]_i_5_n_0 ;
  wire \rgb[23]_i_8_n_0 ;
  wire \rgb[23]_i_9_n_0 ;
  wire \rgb[7]_i_10_n_0 ;
  wire \rgb[7]_i_11_n_0 ;
  wire \rgb[7]_i_12_n_0 ;
  wire \rgb[7]_i_13_n_0 ;
  wire \rgb[7]_i_1_n_0 ;
  wire \rgb[7]_i_2_n_0 ;
  wire \rgb[7]_i_3_n_0 ;
  wire \rgb[7]_i_4_n_0 ;
  wire \rgb[7]_i_5_n_0 ;
  wire \rgb[7]_i_6_n_0 ;

  assign i_CountV_8_sp_1 = i_CountV_8_sn_1;
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    newFrame_INST_0_i_2
       (.I0(i_CountV[8]),
        .I1(i_CountV[9]),
        .I2(i_CountV[7]),
        .O(i_CountV_8_sn_1));
  LUT6 #(
    .INIT(64'h0000155515551555)) 
    oActive_INST_0
       (.I0(i_CountV[9]),
        .I1(oActive_INST_0_i_1_n_0),
        .I2(i_CountV[8]),
        .I3(i_CountV[7]),
        .I4(i_CountH[9]),
        .I5(oActive_INST_0_i_2_n_0),
        .O(oActive));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    oActive_INST_0_i_1
       (.I0(i_CountV[5]),
        .I1(i_CountV[6]),
        .O(oActive_INST_0_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'hE)) 
    oActive_INST_0_i_2
       (.I0(i_CountH[8]),
        .I1(i_CountH[7]),
        .O(oActive_INST_0_i_2_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFEAFFEAFFEA)) 
    \rgb[14]_i_1 
       (.I0(\rgb[14]_i_2_n_0 ),
        .I1(\rgb[14]_i_3_n_0 ),
        .I2(data0[14]),
        .I3(\rgb[14]_i_5_n_0 ),
        .I4(\rgb[23]_i_10_n_0 ),
        .I5(data3[14]),
        .O(\rgb[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000B00B00000000)) 
    \rgb[14]_i_2 
       (.I0(DisplayColor),
        .I1(inSquare3__2),
        .I2(Color2[0]),
        .I3(\rgb[14]_i_7_n_0 ),
        .I4(inSquare30__7),
        .I5(inSquare20__8),
        .O(\rgb[14]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h0305)) 
    \rgb[14]_i_3 
       (.I0(inSquare3__2),
        .I1(inSquare30__7),
        .I2(inSquare20__8),
        .I3(DisplayColor),
        .O(\rgb[14]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hD2)) 
    \rgb[14]_i_4 
       (.I0(Color1[2]),
        .I1(Color1[1]),
        .I2(Color1[0]),
        .O(data0[14]));
  LUT6 #(
    .INIT(64'hA70000A700000000)) 
    \rgb[14]_i_5 
       (.I0(inSquare30__7),
        .I1(inSquare20__8),
        .I2(DisplayColor),
        .I3(Color3[0]),
        .I4(\rgb[14]_i_8_n_0 ),
        .I5(inSquare3__2),
        .O(\rgb[14]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hD2)) 
    \rgb[14]_i_6 
       (.I0(Color4[2]),
        .I1(Color4[1]),
        .I2(Color4[0]),
        .O(data3[14]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \rgb[14]_i_7 
       (.I0(Color2[1]),
        .I1(Color2[2]),
        .O(\rgb[14]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \rgb[14]_i_8 
       (.I0(Color3[1]),
        .I1(Color3[2]),
        .O(\rgb[14]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF888)) 
    \rgb[15]_i_1 
       (.I0(\rgb[15]_i_2_n_0 ),
        .I1(\rgb[23]_i_9_n_0 ),
        .I2(\rgb[23]_i_10_n_0 ),
        .I3(data3[15]),
        .I4(\rgb[15]_i_4_n_0 ),
        .O(\rgb[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hA828)) 
    \rgb[15]_i_2 
       (.I0(inSquare3__2),
        .I1(Color3[2]),
        .I2(Color3[0]),
        .I3(Color3[1]),
        .O(\rgb[15]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hBC)) 
    \rgb[15]_i_3 
       (.I0(Color4[1]),
        .I1(Color4[0]),
        .I2(Color4[2]),
        .O(data3[15]));
  LUT6 #(
    .INIT(64'h00AA00CC000A0C0C)) 
    \rgb[15]_i_4 
       (.I0(data1[15]),
        .I1(data0[15]),
        .I2(inSquare3__2),
        .I3(inSquare30__7),
        .I4(inSquare20__8),
        .I5(DisplayColor),
        .O(\rgb[15]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hBC)) 
    \rgb[15]_i_5 
       (.I0(Color2[1]),
        .I1(Color2[0]),
        .I2(Color2[2]),
        .O(data1[15]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hBC)) 
    \rgb[15]_i_6 
       (.I0(Color1[1]),
        .I1(Color1[0]),
        .I2(Color1[2]),
        .O(data0[15]));
  LUT6 #(
    .INIT(64'h5757575555555555)) 
    \rgb[23]_i_1 
       (.I0(oActive),
        .I1(\rgb[23]_i_4_n_0 ),
        .I2(i_CountV_8_sn_1),
        .I3(i_CountH[9]),
        .I4(i_CountH[8]),
        .I5(\rgb[23]_i_5_n_0 ),
        .O(\rgb[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h7400)) 
    \rgb[23]_i_10 
       (.I0(inSquare3__2),
        .I1(DisplayColor),
        .I2(inSquare20__8),
        .I3(inSquare30__7),
        .O(\rgb[23]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hE9)) 
    \rgb[23]_i_11 
       (.I0(Color4[1]),
        .I1(Color4[0]),
        .I2(Color4[2]),
        .O(data3[23]));
  LUT6 #(
    .INIT(64'h00AA00CC000A0C0C)) 
    \rgb[23]_i_12 
       (.I0(data1[23]),
        .I1(data0[23]),
        .I2(inSquare3__2),
        .I3(inSquare30__7),
        .I4(inSquare20__8),
        .I5(DisplayColor),
        .O(\rgb[23]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hFFFEFEFEFEFEFEFE)) 
    \rgb[23]_i_13 
       (.I0(\rgb[23]_i_21_n_0 ),
        .I1(i_CountH[7]),
        .I2(i_CountH[6]),
        .I3(i_CountH[1]),
        .I4(i_CountH[2]),
        .I5(i_CountH[3]),
        .O(\rgb[23]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFE0)) 
    \rgb[23]_i_14 
       (.I0(i_CountV[3]),
        .I1(i_CountV[2]),
        .I2(i_CountV[4]),
        .I3(i_CountV[7]),
        .I4(i_CountV[9]),
        .I5(i_CountV[8]),
        .O(\rgb[23]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h15555555FFFFFFFF)) 
    \rgb[23]_i_15 
       (.I0(i_CountH[7]),
        .I1(i_CountH[4]),
        .I2(i_CountH[5]),
        .I3(i_CountH[6]),
        .I4(\rgb[23]_i_22_n_0 ),
        .I5(i_CountH[8]),
        .O(\rgb[23]_i_15_n_0 ));
  LUT5 #(
    .INIT(32'h0001FFFF)) 
    \rgb[23]_i_16 
       (.I0(i_CountV[3]),
        .I1(i_CountV[2]),
        .I2(i_CountV[0]),
        .I3(i_CountV[1]),
        .I4(i_CountV[7]),
        .O(\rgb[23]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \rgb[23]_i_17 
       (.I0(i_CountH[3]),
        .I1(i_CountH[2]),
        .I2(i_CountH[1]),
        .I3(i_CountH[4]),
        .I4(i_CountH[5]),
        .I5(i_CountH[0]),
        .O(\rgb[23]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hA8A8A8A8AAA8A8A8)) 
    \rgb[23]_i_18 
       (.I0(\rgb[23]_i_23_n_0 ),
        .I1(i_CountV[9]),
        .I2(i_CountV[8]),
        .I3(i_CountV[4]),
        .I4(oActive_INST_0_i_1_n_0),
        .I5(\rgb[23]_i_16_n_0 ),
        .O(inSquare3__2));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hE9)) 
    \rgb[23]_i_19 
       (.I0(Color2[1]),
        .I1(Color2[0]),
        .I2(Color2[2]),
        .O(data1[23]));
  LUT6 #(
    .INIT(64'hFFFFFFFF0155FFFF)) 
    \rgb[23]_i_2 
       (.I0(i_CountH[9]),
        .I1(i_CountH[6]),
        .I2(i_CountH[7]),
        .I3(i_CountH[8]),
        .I4(inSquare30__7),
        .I5(inSquare20__8),
        .O(\rgb[23]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hE9)) 
    \rgb[23]_i_20 
       (.I0(Color1[1]),
        .I1(Color1[0]),
        .I2(Color1[2]),
        .O(data0[23]));
  LUT2 #(
    .INIT(4'hE)) 
    \rgb[23]_i_21 
       (.I0(i_CountH[4]),
        .I1(i_CountH[5]),
        .O(\rgb[23]_i_21_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \rgb[23]_i_22 
       (.I0(i_CountH[3]),
        .I1(i_CountH[2]),
        .I2(i_CountH[1]),
        .O(\rgb[23]_i_22_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h0057)) 
    \rgb[23]_i_23 
       (.I0(i_CountH[8]),
        .I1(i_CountH[7]),
        .I2(i_CountH[6]),
        .I3(i_CountH[9]),
        .O(\rgb[23]_i_23_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF888)) 
    \rgb[23]_i_3 
       (.I0(\rgb[23]_i_8_n_0 ),
        .I1(\rgb[23]_i_9_n_0 ),
        .I2(\rgb[23]_i_10_n_0 ),
        .I3(data3[23]),
        .I4(\rgb[23]_i_12_n_0 ),
        .O(\rgb[23]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h800080008000FFFF)) 
    \rgb[23]_i_4 
       (.I0(i_CountV[5]),
        .I1(i_CountV[6]),
        .I2(i_CountV[3]),
        .I3(i_CountV[4]),
        .I4(i_CountH[9]),
        .I5(\rgb[23]_i_13_n_0 ),
        .O(\rgb[23]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000FE0000000000)) 
    \rgb[23]_i_5 
       (.I0(\rgb[23]_i_14_n_0 ),
        .I1(i_CountV[6]),
        .I2(i_CountV[5]),
        .I3(DisplayColor),
        .I4(i_CountH[9]),
        .I5(\rgb[23]_i_15_n_0 ),
        .O(\rgb[23]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFF4000)) 
    \rgb[23]_i_6 
       (.I0(\rgb[23]_i_16_n_0 ),
        .I1(i_CountV[6]),
        .I2(i_CountV[5]),
        .I3(i_CountV[4]),
        .I4(i_CountV[8]),
        .I5(i_CountV[9]),
        .O(inSquare30__7));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFEAAEEAA)) 
    \rgb[23]_i_7 
       (.I0(i_CountH[9]),
        .I1(i_CountH[7]),
        .I2(\rgb[23]_i_17_n_0 ),
        .I3(i_CountH[8]),
        .I4(i_CountH[6]),
        .O(inSquare20__8));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hA882)) 
    \rgb[23]_i_8 
       (.I0(inSquare3__2),
        .I1(Color3[2]),
        .I2(Color3[0]),
        .I3(Color3[1]),
        .O(\rgb[23]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB5)) 
    \rgb[23]_i_9 
       (.I0(DisplayColor),
        .I1(inSquare20__8),
        .I2(inSquare30__7),
        .O(\rgb[23]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFF8F8F8)) 
    \rgb[7]_i_1 
       (.I0(\rgb[7]_i_2_n_0 ),
        .I1(\rgb[7]_i_3_n_0 ),
        .I2(\rgb[7]_i_4_n_0 ),
        .I3(\rgb[23]_i_9_n_0 ),
        .I4(\rgb[7]_i_5_n_0 ),
        .I5(\rgb[7]_i_6_n_0 ),
        .O(\rgb[7]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rgb[7]_i_10 
       (.I0(i_CountH[8]),
        .I1(i_CountH[6]),
        .O(\rgb[7]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \rgb[7]_i_11 
       (.I0(i_CountH[7]),
        .I1(i_CountH[8]),
        .I2(i_CountH[9]),
        .O(\rgb[7]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \rgb[7]_i_12 
       (.I0(i_CountV[9]),
        .I1(i_CountV[8]),
        .O(\rgb[7]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \rgb[7]_i_13 
       (.I0(i_CountV[6]),
        .I1(i_CountV[5]),
        .I2(i_CountV[4]),
        .O(\rgb[7]_i_13_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hFC15)) 
    \rgb[7]_i_2 
       (.I0(inSquare3__2),
        .I1(inSquare30__7),
        .I2(inSquare20__8),
        .I3(DisplayColor),
        .O(\rgb[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hC408)) 
    \rgb[7]_i_3 
       (.I0(Color2[1]),
        .I1(inSquare2__0),
        .I2(Color2[0]),
        .I3(Color2[2]),
        .O(\rgb[7]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h02130000)) 
    \rgb[7]_i_4 
       (.I0(DisplayColor),
        .I1(inSquare20__8),
        .I2(inSquare30__7),
        .I3(inSquare3__2),
        .I4(data0[7]),
        .O(\rgb[7]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hC408)) 
    \rgb[7]_i_5 
       (.I0(Color3[1]),
        .I1(inSquare3__2),
        .I2(Color3[0]),
        .I3(Color3[2]),
        .O(\rgb[7]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h08A80000)) 
    \rgb[7]_i_6 
       (.I0(inSquare30__7),
        .I1(inSquare20__8),
        .I2(DisplayColor),
        .I3(inSquare3__2),
        .I4(data3[7]),
        .O(\rgb[7]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h00F800F8000000F8)) 
    \rgb[7]_i_7 
       (.I0(\rgb[7]_i_10_n_0 ),
        .I1(\rgb[23]_i_17_n_0 ),
        .I2(\rgb[7]_i_11_n_0 ),
        .I3(\rgb[7]_i_12_n_0 ),
        .I4(\rgb[7]_i_13_n_0 ),
        .I5(\rgb[23]_i_16_n_0 ),
        .O(inSquare2__0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h9C)) 
    \rgb[7]_i_8 
       (.I0(Color1[0]),
        .I1(Color1[2]),
        .I2(Color1[1]),
        .O(data0[7]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h9C)) 
    \rgb[7]_i_9 
       (.I0(Color4[0]),
        .I1(Color4[2]),
        .I2(Color4[1]),
        .O(data3[7]));
  FDRE \rgb_reg[14] 
       (.C(Clk),
        .CE(\rgb[23]_i_2_n_0 ),
        .D(\rgb[14]_i_1_n_0 ),
        .Q(Q[1]),
        .R(\rgb[23]_i_1_n_0 ));
  FDRE \rgb_reg[15] 
       (.C(Clk),
        .CE(\rgb[23]_i_2_n_0 ),
        .D(\rgb[15]_i_1_n_0 ),
        .Q(Q[2]),
        .R(\rgb[23]_i_1_n_0 ));
  FDRE \rgb_reg[23] 
       (.C(Clk),
        .CE(\rgb[23]_i_2_n_0 ),
        .D(\rgb[23]_i_3_n_0 ),
        .Q(Q[3]),
        .R(\rgb[23]_i_1_n_0 ));
  FDRE \rgb_reg[7] 
       (.C(Clk),
        .CE(\rgb[23]_i_2_n_0 ),
        .D(\rgb[7]_i_1_n_0 ),
        .Q(Q[0]),
        .R(\rgb[23]_i_1_n_0 ));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
