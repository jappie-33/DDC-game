// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
// Date        : Thu Dec  3 19:57:57 2026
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
    SelectSquare,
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
  input [1:0]SelectSquare;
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
  wire [1:0]SelectSquare;
  wire [9:0]i_CountH;
  wire [9:0]i_CountV;
  wire newFrame;
  wire newFrame_INST_0_i_1_n_0;
  wire newFrame_INST_0_i_2_n_0;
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
        .SelectSquare(SelectSquare),
        .i_CountH(i_CountH),
        .i_CountH_9_sp_1(oActive),
        .i_CountV(i_CountV),
        .oBlue(\^oBlue ),
        .oGreen({\^oGreen [7],\^oGreen [5]}),
        .oRed(\^oRed ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    newFrame_INST_0
       (.I0(newFrame_INST_0_i_1_n_0),
        .I1(i_CountH[8]),
        .I2(i_CountH[9]),
        .I3(newFrame_INST_0_i_2_n_0),
        .I4(i_CountV[8]),
        .I5(i_CountV[9]),
        .O(newFrame));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    newFrame_INST_0_i_1
       (.I0(i_CountH[5]),
        .I1(i_CountH[4]),
        .I2(i_CountH[7]),
        .I3(i_CountH[6]),
        .I4(newFrame_INST_0_i_3_n_0),
        .O(newFrame_INST_0_i_1_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    newFrame_INST_0_i_2
       (.I0(i_CountV[5]),
        .I1(i_CountV[4]),
        .I2(i_CountV[7]),
        .I3(i_CountV[6]),
        .I4(newFrame_INST_0_i_4_n_0),
        .O(newFrame_INST_0_i_2_n_0));
  LUT4 #(
    .INIT(16'hFFEF)) 
    newFrame_INST_0_i_3
       (.I0(i_CountH[2]),
        .I1(i_CountH[3]),
        .I2(i_CountH[0]),
        .I3(i_CountH[1]),
        .O(newFrame_INST_0_i_3_n_0));
  LUT4 #(
    .INIT(16'hFFEF)) 
    newFrame_INST_0_i_4
       (.I0(i_CountV[2]),
        .I1(i_CountV[3]),
        .I2(i_CountV[0]),
        .I3(i_CountV[1]),
        .O(newFrame_INST_0_i_4_n_0));
endmodule

(* ORIG_REF_NAME = "Video_pattern" *) 
module design_1_Video_pattern_0_0_Video_pattern
   (oRed,
    oGreen,
    oBlue,
    i_CountH_9_sp_1,
    Clk,
    DisplayColor,
    Color2,
    Color3,
    i_CountV,
    i_CountH,
    Color1,
    Color4,
    SelectSquare);
  output [0:0]oRed;
  output [1:0]oGreen;
  output [0:0]oBlue;
  output i_CountH_9_sp_1;
  input Clk;
  input DisplayColor;
  input [2:0]Color2;
  input [2:0]Color3;
  input [9:0]i_CountV;
  input [9:0]i_CountH;
  input [2:0]Color1;
  input [2:0]Color4;
  input [1:0]SelectSquare;

  wire Clk;
  wire [2:0]Color1;
  wire [2:0]Color2;
  wire [2:0]Color3;
  wire [2:0]Color4;
  wire DisplayColor;
  wire DisplaySquareBorder1;
  wire DisplaySquareBorder__20;
  wire DisplaySquare__20;
  wire [1:0]SelectSquare;
  wire [23:7]data0;
  wire [23:7]data1;
  wire [23:7]data2;
  wire [23:7]data3;
  wire [23:7]data4;
  wire [9:0]i_CountH;
  wire i_CountH_9_sn_1;
  wire [9:0]i_CountV;
  wire inSquare20__8;
  wire inSquare30__7;
  wire inSquare3__2;
  wire inSquare4__0;
  wire oActive_INST_0_i_1_n_0;
  wire [0:0]oBlue;
  wire [1:0]oGreen;
  wire [0:0]oRed;
  wire [7:7]rgb;
  wire \rgb[14]_i_10_n_0 ;
  wire \rgb[14]_i_11_n_0 ;
  wire \rgb[14]_i_1_n_0 ;
  wire \rgb[14]_i_2_n_0 ;
  wire \rgb[14]_i_3_n_0 ;
  wire \rgb[14]_i_4_n_0 ;
  wire \rgb[14]_i_5_n_0 ;
  wire \rgb[14]_i_6_n_0 ;
  wire \rgb[14]_i_7_n_0 ;
  wire \rgb[14]_i_8_n_0 ;
  wire \rgb[15]_i_1_n_0 ;
  wire \rgb[15]_i_2_n_0 ;
  wire \rgb[15]_i_3_n_0 ;
  wire \rgb[15]_i_4_n_0 ;
  wire \rgb[15]_i_6_n_0 ;
  wire \rgb[15]_i_8_n_0 ;
  wire \rgb[23]_i_10_n_0 ;
  wire \rgb[23]_i_11_n_0 ;
  wire \rgb[23]_i_14_n_0 ;
  wire \rgb[23]_i_15_n_0 ;
  wire \rgb[23]_i_16_n_0 ;
  wire \rgb[23]_i_17_n_0 ;
  wire \rgb[23]_i_18_n_0 ;
  wire \rgb[23]_i_19_n_0 ;
  wire \rgb[23]_i_1_n_0 ;
  wire \rgb[23]_i_20_n_0 ;
  wire \rgb[23]_i_21_n_0 ;
  wire \rgb[23]_i_22_n_0 ;
  wire \rgb[23]_i_23_n_0 ;
  wire \rgb[23]_i_24_n_0 ;
  wire \rgb[23]_i_25_n_0 ;
  wire \rgb[23]_i_26_n_0 ;
  wire \rgb[23]_i_27_n_0 ;
  wire \rgb[23]_i_29_n_0 ;
  wire \rgb[23]_i_2_n_0 ;
  wire \rgb[23]_i_30_n_0 ;
  wire \rgb[23]_i_31_n_0 ;
  wire \rgb[23]_i_33_n_0 ;
  wire \rgb[23]_i_34_n_0 ;
  wire \rgb[23]_i_35_n_0 ;
  wire \rgb[23]_i_36_n_0 ;
  wire \rgb[23]_i_38_n_0 ;
  wire \rgb[23]_i_3_n_0 ;
  wire \rgb[7]_i_1_n_0 ;
  wire \rgb[7]_i_2_n_0 ;
  wire \rgb[7]_i_4_n_0 ;
  wire \rgb[7]_i_5_n_0 ;
  wire \rgb[7]_i_7_n_0 ;
  wire \rgb[7]_i_9_n_0 ;
  wire [23:23]rgb__0;

  assign i_CountH_9_sp_1 = i_CountH_9_sn_1;
  LUT4 #(
    .INIT(16'h5700)) 
    oActive_INST_0
       (.I0(i_CountH[9]),
        .I1(i_CountH[8]),
        .I2(i_CountH[7]),
        .I3(oActive_INST_0_i_1_n_0),
        .O(i_CountH_9_sn_1));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h15555555)) 
    oActive_INST_0_i_1
       (.I0(i_CountV[9]),
        .I1(i_CountV[7]),
        .I2(i_CountV[8]),
        .I3(i_CountV[5]),
        .I4(i_CountV[6]),
        .O(oActive_INST_0_i_1_n_0));
  LUT5 #(
    .INIT(32'h0000C840)) 
    \rgb[14]_i_1 
       (.I0(\rgb[23]_i_2_n_0 ),
        .I1(i_CountH_9_sn_1),
        .I2(oGreen[0]),
        .I3(\rgb[14]_i_2_n_0 ),
        .I4(rgb__0),
        .O(\rgb[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hA6)) 
    \rgb[14]_i_10 
       (.I0(Color3[0]),
        .I1(Color3[2]),
        .I2(Color3[1]),
        .O(\rgb[14]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hA6)) 
    \rgb[14]_i_11 
       (.I0(Color2[0]),
        .I1(Color2[2]),
        .I2(Color2[1]),
        .O(\rgb[14]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hFFFEFF0E00FE000E)) 
    \rgb[14]_i_2 
       (.I0(\rgb[14]_i_3_n_0 ),
        .I1(\rgb[14]_i_4_n_0 ),
        .I2(inSquare4__0),
        .I3(DisplayColor),
        .I4(\rgb[14]_i_5_n_0 ),
        .I5(\rgb[14]_i_6_n_0 ),
        .O(\rgb[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h3033030022222222)) 
    \rgb[14]_i_3 
       (.I0(\rgb[14]_i_7_n_0 ),
        .I1(inSquare3__2),
        .I2(Color2[1]),
        .I3(Color2[2]),
        .I4(Color2[0]),
        .I5(\rgb[23]_i_29_n_0 ),
        .O(\rgb[14]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hB400)) 
    \rgb[14]_i_4 
       (.I0(Color3[1]),
        .I1(Color3[2]),
        .I2(Color3[0]),
        .I3(inSquare3__2),
        .O(\rgb[14]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hA6)) 
    \rgb[14]_i_5 
       (.I0(Color4[0]),
        .I1(Color4[2]),
        .I2(Color4[1]),
        .O(\rgb[14]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFF32FF0200320002)) 
    \rgb[14]_i_6 
       (.I0(\rgb[14]_i_8_n_0 ),
        .I1(DisplaySquareBorder__20),
        .I2(\rgb[23]_i_31_n_0 ),
        .I3(DisplaySquare__20),
        .I4(\rgb[14]_i_7_n_0 ),
        .I5(data0[14]),
        .O(\rgb[14]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hA6)) 
    \rgb[14]_i_7 
       (.I0(Color1[0]),
        .I1(Color1[2]),
        .I2(Color1[1]),
        .O(\rgb[14]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hD8D8FFD8D8D800D8)) 
    \rgb[14]_i_8 
       (.I0(inSquare3__2),
        .I1(\rgb[14]_i_10_n_0 ),
        .I2(\rgb[14]_i_5_n_0 ),
        .I3(inSquare20__8),
        .I4(inSquare30__7),
        .I5(\rgb[14]_i_11_n_0 ),
        .O(\rgb[14]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hD3)) 
    \rgb[14]_i_9 
       (.I0(\rgb[23]_i_17_n_0 ),
        .I1(\rgb[23]_i_15_n_0 ),
        .I2(\rgb[23]_i_16_n_0 ),
        .O(data0[14]));
  LUT5 #(
    .INIT(32'h0000C840)) 
    \rgb[15]_i_1 
       (.I0(\rgb[23]_i_2_n_0 ),
        .I1(i_CountH_9_sn_1),
        .I2(oGreen[1]),
        .I3(\rgb[15]_i_2_n_0 ),
        .I4(rgb__0),
        .O(\rgb[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hBC)) 
    \rgb[15]_i_10 
       (.I0(Color3[1]),
        .I1(Color3[2]),
        .I2(Color3[0]),
        .O(data3[15]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hBC)) 
    \rgb[15]_i_11 
       (.I0(Color2[1]),
        .I1(Color2[2]),
        .I2(Color2[0]),
        .O(data2[15]));
  LUT6 #(
    .INIT(64'hFFFEFF0E00FE000E)) 
    \rgb[15]_i_2 
       (.I0(\rgb[15]_i_3_n_0 ),
        .I1(\rgb[15]_i_4_n_0 ),
        .I2(inSquare4__0),
        .I3(DisplayColor),
        .I4(data4[15]),
        .I5(\rgb[15]_i_6_n_0 ),
        .O(\rgb[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h3330033022222222)) 
    \rgb[15]_i_3 
       (.I0(data1[15]),
        .I1(inSquare3__2),
        .I2(Color2[0]),
        .I3(Color2[2]),
        .I4(Color2[1]),
        .I5(\rgb[23]_i_29_n_0 ),
        .O(\rgb[15]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hE600)) 
    \rgb[15]_i_4 
       (.I0(Color3[0]),
        .I1(Color3[2]),
        .I2(Color3[1]),
        .I3(inSquare3__2),
        .O(\rgb[15]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hBC)) 
    \rgb[15]_i_5 
       (.I0(Color4[1]),
        .I1(Color4[2]),
        .I2(Color4[0]),
        .O(data4[15]));
  LUT6 #(
    .INIT(64'hFF32FF0200320002)) 
    \rgb[15]_i_6 
       (.I0(\rgb[15]_i_8_n_0 ),
        .I1(DisplaySquareBorder__20),
        .I2(\rgb[23]_i_31_n_0 ),
        .I3(DisplaySquare__20),
        .I4(data1[15]),
        .I5(data0[15]),
        .O(\rgb[15]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hBC)) 
    \rgb[15]_i_7 
       (.I0(Color1[1]),
        .I1(Color1[2]),
        .I2(Color1[0]),
        .O(data1[15]));
  LUT6 #(
    .INIT(64'hD8D8FFD8D8D800D8)) 
    \rgb[15]_i_8 
       (.I0(inSquare3__2),
        .I1(data3[15]),
        .I2(data4[15]),
        .I3(inSquare20__8),
        .I4(inSquare30__7),
        .I5(data2[15]),
        .O(\rgb[15]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hDB)) 
    \rgb[15]_i_9 
       (.I0(\rgb[23]_i_17_n_0 ),
        .I1(\rgb[23]_i_15_n_0 ),
        .I2(\rgb[23]_i_16_n_0 ),
        .O(data0[15]));
  LUT5 #(
    .INIT(32'hFFFFC840)) 
    \rgb[23]_i_1 
       (.I0(\rgb[23]_i_2_n_0 ),
        .I1(i_CountH_9_sn_1),
        .I2(oRed),
        .I3(\rgb[23]_i_3_n_0 ),
        .I4(rgb__0),
        .O(\rgb[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h3330300322222222)) 
    \rgb[23]_i_10 
       (.I0(data1[23]),
        .I1(inSquare3__2),
        .I2(Color2[2]),
        .I3(Color2[1]),
        .I4(Color2[0]),
        .I5(\rgb[23]_i_29_n_0 ),
        .O(\rgb[23]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hE900)) 
    \rgb[23]_i_11 
       (.I0(Color3[2]),
        .I1(Color3[1]),
        .I2(Color3[0]),
        .I3(inSquare3__2),
        .O(\rgb[23]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rgb[23]_i_12 
       (.I0(inSquare20__8),
        .I1(inSquare30__7),
        .O(inSquare4__0));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hE9)) 
    \rgb[23]_i_13 
       (.I0(Color4[0]),
        .I1(Color4[1]),
        .I2(Color4[2]),
        .O(data4[23]));
  LUT6 #(
    .INIT(64'hFF32FF0200320002)) 
    \rgb[23]_i_14 
       (.I0(\rgb[23]_i_30_n_0 ),
        .I1(DisplaySquareBorder__20),
        .I2(\rgb[23]_i_31_n_0 ),
        .I3(DisplaySquare__20),
        .I4(data1[23]),
        .I5(data0[23]),
        .O(\rgb[23]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hFFCCAAF000CCAAF0)) 
    \rgb[23]_i_15 
       (.I0(Color2[1]),
        .I1(Color1[1]),
        .I2(Color4[1]),
        .I3(SelectSquare[1]),
        .I4(SelectSquare[0]),
        .I5(Color3[1]),
        .O(\rgb[23]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hFFCCAAF000CCAAF0)) 
    \rgb[23]_i_16 
       (.I0(Color2[0]),
        .I1(Color1[0]),
        .I2(Color4[0]),
        .I3(SelectSquare[1]),
        .I4(SelectSquare[0]),
        .I5(Color3[0]),
        .O(\rgb[23]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hFFCCAAF000CCAAF0)) 
    \rgb[23]_i_17 
       (.I0(Color2[2]),
        .I1(Color1[2]),
        .I2(Color4[2]),
        .I3(SelectSquare[1]),
        .I4(SelectSquare[0]),
        .I5(Color3[2]),
        .O(\rgb[23]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFF0057)) 
    \rgb[23]_i_18 
       (.I0(i_CountH[8]),
        .I1(\rgb[23]_i_33_n_0 ),
        .I2(i_CountH[4]),
        .I3(i_CountH[9]),
        .I4(\rgb[23]_i_34_n_0 ),
        .I5(\rgb[23]_i_35_n_0 ),
        .O(\rgb[23]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'h00015555FFFFFFFF)) 
    \rgb[23]_i_19 
       (.I0(i_CountH[7]),
        .I1(i_CountH[1]),
        .I2(i_CountH[2]),
        .I3(i_CountH[3]),
        .I4(\rgb[23]_i_36_n_0 ),
        .I5(i_CountH[8]),
        .O(\rgb[23]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFE0FF)) 
    \rgb[23]_i_2 
       (.I0(DisplaySquare__20),
        .I1(DisplaySquareBorder__20),
        .I2(DisplayColor),
        .I3(inSquare30__7),
        .I4(inSquare20__8),
        .I5(inSquare3__2),
        .O(\rgb[23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFEFEFEEE)) 
    \rgb[23]_i_20 
       (.I0(i_CountV[8]),
        .I1(i_CountV[7]),
        .I2(i_CountV[4]),
        .I3(i_CountV[2]),
        .I4(i_CountV[3]),
        .I5(i_CountV[9]),
        .O(\rgb[23]_i_20_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00010101)) 
    \rgb[23]_i_21 
       (.I0(i_CountV[8]),
        .I1(i_CountV[9]),
        .I2(i_CountV[7]),
        .I3(\rgb[23]_i_34_n_0 ),
        .I4(i_CountV[2]),
        .O(\rgb[23]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFEFEFEEE)) 
    \rgb[23]_i_22 
       (.I0(i_CountH[6]),
        .I1(i_CountH[5]),
        .I2(i_CountH[3]),
        .I3(i_CountH[1]),
        .I4(i_CountH[2]),
        .I5(i_CountH[7]),
        .O(\rgb[23]_i_22_n_0 ));
  LUT5 #(
    .INIT(32'hFDFFDDDD)) 
    \rgb[23]_i_23 
       (.I0(DisplaySquareBorder1),
        .I1(i_CountH[9]),
        .I2(i_CountH[7]),
        .I3(\rgb[23]_i_38_n_0 ),
        .I4(i_CountH[8]),
        .O(\rgb[23]_i_23_n_0 ));
  LUT5 #(
    .INIT(32'h55555557)) 
    \rgb[23]_i_24 
       (.I0(i_CountV[7]),
        .I1(i_CountV[3]),
        .I2(i_CountV[0]),
        .I3(i_CountV[1]),
        .I4(i_CountV[2]),
        .O(\rgb[23]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \rgb[23]_i_25 
       (.I0(i_CountH[2]),
        .I1(i_CountH[1]),
        .I2(i_CountH[5]),
        .I3(i_CountH[0]),
        .I4(i_CountH[3]),
        .I5(i_CountH[4]),
        .O(\rgb[23]_i_25_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h001F)) 
    \rgb[23]_i_26 
       (.I0(i_CountH[7]),
        .I1(i_CountH[6]),
        .I2(i_CountH[8]),
        .I3(i_CountH[9]),
        .O(\rgb[23]_i_26_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rgb[23]_i_27 
       (.I0(i_CountV[5]),
        .I1(i_CountV[6]),
        .O(\rgb[23]_i_27_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hE9)) 
    \rgb[23]_i_28 
       (.I0(Color1[0]),
        .I1(Color1[1]),
        .I2(Color1[2]),
        .O(data1[23]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rgb[23]_i_29 
       (.I0(inSquare20__8),
        .I1(inSquare30__7),
        .O(\rgb[23]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'hFFFEFF0E00FE000E)) 
    \rgb[23]_i_3 
       (.I0(\rgb[23]_i_10_n_0 ),
        .I1(\rgb[23]_i_11_n_0 ),
        .I2(inSquare4__0),
        .I3(DisplayColor),
        .I4(data4[23]),
        .I5(\rgb[23]_i_14_n_0 ),
        .O(\rgb[23]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hD8D8FFD8D8D800D8)) 
    \rgb[23]_i_30 
       (.I0(inSquare3__2),
        .I1(data3[23]),
        .I2(data4[23]),
        .I3(inSquare20__8),
        .I4(inSquare30__7),
        .I5(data2[23]),
        .O(\rgb[23]_i_30_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \rgb[23]_i_31 
       (.I0(inSquare20__8),
        .I1(inSquare30__7),
        .O(\rgb[23]_i_31_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hE9)) 
    \rgb[23]_i_32 
       (.I0(\rgb[23]_i_16_n_0 ),
        .I1(\rgb[23]_i_15_n_0 ),
        .I2(\rgb[23]_i_17_n_0 ),
        .O(data0[23]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFEEEEEEE)) 
    \rgb[23]_i_33 
       (.I0(i_CountH[6]),
        .I1(i_CountH[5]),
        .I2(i_CountH[1]),
        .I3(i_CountH[3]),
        .I4(i_CountH[2]),
        .I5(i_CountH[7]),
        .O(\rgb[23]_i_33_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \rgb[23]_i_34 
       (.I0(i_CountV[4]),
        .I1(i_CountV[3]),
        .I2(i_CountV[6]),
        .I3(i_CountV[5]),
        .O(\rgb[23]_i_34_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \rgb[23]_i_35 
       (.I0(i_CountV[7]),
        .I1(i_CountV[9]),
        .I2(i_CountV[8]),
        .O(\rgb[23]_i_35_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \rgb[23]_i_36 
       (.I0(i_CountH[4]),
        .I1(i_CountH[6]),
        .I2(i_CountH[5]),
        .O(\rgb[23]_i_36_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \rgb[23]_i_37 
       (.I0(i_CountV[6]),
        .I1(i_CountV[5]),
        .I2(i_CountV[9]),
        .I3(i_CountV[4]),
        .I4(i_CountV[7]),
        .I5(i_CountV[8]),
        .O(DisplaySquareBorder1));
  LUT6 #(
    .INIT(64'h07FFFFFFFFFFFFFF)) 
    \rgb[23]_i_38 
       (.I0(i_CountH[1]),
        .I1(i_CountH[2]),
        .I2(i_CountH[3]),
        .I3(i_CountH[5]),
        .I4(i_CountH[6]),
        .I5(i_CountH[4]),
        .O(\rgb[23]_i_38_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hE9)) 
    \rgb[23]_i_39 
       (.I0(Color3[0]),
        .I1(Color3[1]),
        .I2(Color3[2]),
        .O(data3[23]));
  LUT6 #(
    .INIT(64'h0000000800000000)) 
    \rgb[23]_i_4 
       (.I0(i_CountH_9_sn_1),
        .I1(DisplayColor),
        .I2(\rgb[23]_i_15_n_0 ),
        .I3(\rgb[23]_i_16_n_0 ),
        .I4(\rgb[23]_i_17_n_0 ),
        .I5(DisplaySquare__20),
        .O(rgb__0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hE9)) 
    \rgb[23]_i_40 
       (.I0(Color2[0]),
        .I1(Color2[1]),
        .I2(Color2[2]),
        .O(data2[23]));
  LUT6 #(
    .INIT(64'h0404040404040400)) 
    \rgb[23]_i_5 
       (.I0(\rgb[23]_i_18_n_0 ),
        .I1(\rgb[23]_i_19_n_0 ),
        .I2(i_CountH[9]),
        .I3(i_CountV[6]),
        .I4(i_CountV[5]),
        .I5(\rgb[23]_i_20_n_0 ),
        .O(DisplaySquare__20));
  LUT6 #(
    .INIT(64'h00000000AAA88888)) 
    \rgb[23]_i_6 
       (.I0(\rgb[23]_i_21_n_0 ),
        .I1(i_CountH[9]),
        .I2(i_CountH[4]),
        .I3(\rgb[23]_i_22_n_0 ),
        .I4(i_CountH[8]),
        .I5(\rgb[23]_i_23_n_0 ),
        .O(DisplaySquareBorder__20));
  LUT6 #(
    .INIT(64'hFFFFFFFFAEAAAAAA)) 
    \rgb[23]_i_7 
       (.I0(i_CountV[8]),
        .I1(i_CountV[4]),
        .I2(\rgb[23]_i_24_n_0 ),
        .I3(i_CountV[5]),
        .I4(i_CountV[6]),
        .I5(i_CountV[9]),
        .O(inSquare30__7));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFEEEAAAA)) 
    \rgb[23]_i_8 
       (.I0(i_CountH[9]),
        .I1(i_CountH[7]),
        .I2(\rgb[23]_i_25_n_0 ),
        .I3(i_CountH[6]),
        .I4(i_CountH[8]),
        .O(inSquare20__8));
  LUT6 #(
    .INIT(64'hAAAAAAAA888A8888)) 
    \rgb[23]_i_9 
       (.I0(\rgb[23]_i_26_n_0 ),
        .I1(i_CountV[9]),
        .I2(\rgb[23]_i_27_n_0 ),
        .I3(\rgb[23]_i_24_n_0 ),
        .I4(i_CountV[4]),
        .I5(i_CountV[8]),
        .O(inSquare3__2));
  LUT5 #(
    .INIT(32'h0000C840)) 
    \rgb[7]_i_1 
       (.I0(\rgb[23]_i_2_n_0 ),
        .I1(i_CountH_9_sn_1),
        .I2(oBlue),
        .I3(\rgb[7]_i_2_n_0 ),
        .I4(rgb),
        .O(\rgb[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hD7)) 
    \rgb[7]_i_10 
       (.I0(\rgb[23]_i_15_n_0 ),
        .I1(\rgb[23]_i_17_n_0 ),
        .I2(\rgb[23]_i_16_n_0 ),
        .O(data0[7]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hC6)) 
    \rgb[7]_i_11 
       (.I0(Color3[1]),
        .I1(Color3[2]),
        .I2(Color3[0]),
        .O(data3[7]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hC6)) 
    \rgb[7]_i_12 
       (.I0(Color2[1]),
        .I1(Color2[2]),
        .I2(Color2[0]),
        .O(data2[7]));
  LUT6 #(
    .INIT(64'hFFFEFF0E00FE000E)) 
    \rgb[7]_i_2 
       (.I0(\rgb[7]_i_4_n_0 ),
        .I1(\rgb[7]_i_5_n_0 ),
        .I2(inSquare4__0),
        .I3(DisplayColor),
        .I4(data4[7]),
        .I5(\rgb[7]_i_7_n_0 ),
        .O(\rgb[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h10000000)) 
    \rgb[7]_i_3 
       (.I0(\rgb[23]_i_17_n_0 ),
        .I1(\rgb[23]_i_15_n_0 ),
        .I2(DisplaySquare__20),
        .I3(i_CountH_9_sn_1),
        .I4(DisplayColor),
        .O(rgb));
  LUT6 #(
    .INIT(64'h3003330022222222)) 
    \rgb[7]_i_4 
       (.I0(data1[7]),
        .I1(inSquare3__2),
        .I2(Color2[0]),
        .I3(Color2[2]),
        .I4(Color2[1]),
        .I5(\rgb[23]_i_29_n_0 ),
        .O(\rgb[7]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h9C00)) 
    \rgb[7]_i_5 
       (.I0(Color3[0]),
        .I1(Color3[2]),
        .I2(Color3[1]),
        .I3(inSquare3__2),
        .O(\rgb[7]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hC6)) 
    \rgb[7]_i_6 
       (.I0(Color4[1]),
        .I1(Color4[2]),
        .I2(Color4[0]),
        .O(data4[7]));
  LUT6 #(
    .INIT(64'hFF32FF0200320002)) 
    \rgb[7]_i_7 
       (.I0(\rgb[7]_i_9_n_0 ),
        .I1(DisplaySquareBorder__20),
        .I2(\rgb[23]_i_31_n_0 ),
        .I3(DisplaySquare__20),
        .I4(data1[7]),
        .I5(data0[7]),
        .O(\rgb[7]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hC6)) 
    \rgb[7]_i_8 
       (.I0(Color1[1]),
        .I1(Color1[2]),
        .I2(Color1[0]),
        .O(data1[7]));
  LUT6 #(
    .INIT(64'hD8D8FFD8D8D800D8)) 
    \rgb[7]_i_9 
       (.I0(inSquare3__2),
        .I1(data3[7]),
        .I2(data4[7]),
        .I3(inSquare20__8),
        .I4(inSquare30__7),
        .I5(data2[7]),
        .O(\rgb[7]_i_9_n_0 ));
  FDRE \rgb_reg[14] 
       (.C(Clk),
        .CE(1'b1),
        .D(\rgb[14]_i_1_n_0 ),
        .Q(oGreen[0]),
        .R(1'b0));
  FDRE \rgb_reg[15] 
       (.C(Clk),
        .CE(1'b1),
        .D(\rgb[15]_i_1_n_0 ),
        .Q(oGreen[1]),
        .R(1'b0));
  FDRE \rgb_reg[23] 
       (.C(Clk),
        .CE(1'b1),
        .D(\rgb[23]_i_1_n_0 ),
        .Q(oRed),
        .R(1'b0));
  FDRE \rgb_reg[7] 
       (.C(Clk),
        .CE(1'b1),
        .D(\rgb[7]_i_1_n_0 ),
        .Q(oBlue),
        .R(1'b0));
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
