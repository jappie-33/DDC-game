// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
// Date        : Wed Nov 18 20:27:38 2026
// Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/kuipe/vivado/Game/Game.gen/sources_1/bd/design_1/ip/design_1_Video_pattern_0_0/design_1_Video_pattern_0_0_sim_netlist.v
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
   (iClk,
    iRst,
    i_CountH,
    i_CountV,
    oRed,
    oBlue,
    oGreen,
    oActive);
  input iClk;
  input iRst;
  input [9:0]i_CountH;
  input [9:0]i_CountV;
  output [7:0]oRed;
  output [7:0]oBlue;
  output [7:0]oGreen;
  output oActive;

  wire \<const0> ;
  wire [9:0]i_CountH;
  wire [9:0]i_CountV;
  wire oActive;
  wire oActive_INST_0_i_1_n_0;
  wire [7:0]\^oBlue ;
  wire \oBlue[4]_INST_0_i_1_n_0 ;
  wire [5:2]\^oGreen ;
  wire \oGreen[7]_INST_0_i_10_n_0 ;
  wire \oGreen[7]_INST_0_i_11_n_0 ;
  wire \oGreen[7]_INST_0_i_12_n_0 ;
  wire \oGreen[7]_INST_0_i_13_n_0 ;
  wire \oGreen[7]_INST_0_i_14_n_0 ;
  wire \oGreen[7]_INST_0_i_15_n_0 ;
  wire \oGreen[7]_INST_0_i_16_n_0 ;
  wire \oGreen[7]_INST_0_i_17_n_0 ;
  wire \oGreen[7]_INST_0_i_18_n_0 ;
  wire \oGreen[7]_INST_0_i_19_n_0 ;
  wire \oGreen[7]_INST_0_i_1_n_0 ;
  wire \oGreen[7]_INST_0_i_20_n_0 ;
  wire \oGreen[7]_INST_0_i_21_n_0 ;
  wire \oGreen[7]_INST_0_i_22_n_0 ;
  wire \oGreen[7]_INST_0_i_23_n_0 ;
  wire \oGreen[7]_INST_0_i_24_n_0 ;
  wire \oGreen[7]_INST_0_i_25_n_0 ;
  wire \oGreen[7]_INST_0_i_26_n_0 ;
  wire \oGreen[7]_INST_0_i_27_n_0 ;
  wire \oGreen[7]_INST_0_i_28_n_0 ;
  wire \oGreen[7]_INST_0_i_29_n_0 ;
  wire \oGreen[7]_INST_0_i_2_n_0 ;
  wire \oGreen[7]_INST_0_i_30_n_0 ;
  wire \oGreen[7]_INST_0_i_31_n_0 ;
  wire \oGreen[7]_INST_0_i_3_n_0 ;
  wire \oGreen[7]_INST_0_i_4_n_0 ;
  wire \oGreen[7]_INST_0_i_5_n_0 ;
  wire \oGreen[7]_INST_0_i_6_n_0 ;
  wire \oGreen[7]_INST_0_i_7_n_0 ;
  wire \oGreen[7]_INST_0_i_8_n_0 ;
  wire \oGreen[7]_INST_0_i_9_n_0 ;
  wire [7:1]\^oRed ;
  wire \oRed[4]_INST_0_i_1_n_0 ;
  wire \oRed[5]_INST_0_i_1_n_0 ;
  wire \oRed[5]_INST_0_i_2_n_0 ;

  assign oBlue[7] = \^oBlue [7];
  assign oBlue[6] = \<const0> ;
  assign oBlue[5:4] = \^oBlue [5:4];
  assign oBlue[3] = \<const0> ;
  assign oBlue[2] = \<const0> ;
  assign oBlue[1:0] = \^oBlue [1:0];
  assign oGreen[7] = \^oRed [7];
  assign oGreen[6] = \^oRed [3];
  assign oGreen[5:2] = \^oGreen [5:2];
  assign oGreen[1] = \^oRed [1];
  assign oGreen[0] = \^oRed [1];
  assign oRed[7] = \^oRed [7];
  assign oRed[6] = \^oGreen [2];
  assign oRed[5:3] = \^oRed [5:3];
  assign oRed[2] = \^oGreen [2];
  assign oRed[1] = \^oRed [1];
  assign oRed[0] = \^oRed [1];
  GND GND
       (.G(\<const0> ));
  LUT4 #(
    .INIT(16'h001F)) 
    oActive_INST_0
       (.I0(i_CountH[8]),
        .I1(i_CountH[7]),
        .I2(i_CountH[9]),
        .I3(oActive_INST_0_i_1_n_0),
        .O(oActive));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    oActive_INST_0_i_1
       (.I0(i_CountV[9]),
        .I1(i_CountV[5]),
        .I2(i_CountV[6]),
        .I3(i_CountV[8]),
        .I4(i_CountV[7]),
        .O(oActive_INST_0_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    \oBlue[0]_INST_0 
       (.I0(\oRed[5]_INST_0_i_1_n_0 ),
        .I1(\oGreen[7]_INST_0_i_1_n_0 ),
        .I2(\oGreen[7]_INST_0_i_2_n_0 ),
        .I3(oActive),
        .I4(\oGreen[7]_INST_0_i_3_n_0 ),
        .I5(\oRed[4]_INST_0_i_1_n_0 ),
        .O(\^oBlue [0]));
  LUT6 #(
    .INIT(64'h0000000000E00000)) 
    \oBlue[1]_INST_0 
       (.I0(\oRed[5]_INST_0_i_1_n_0 ),
        .I1(\oBlue[4]_INST_0_i_1_n_0 ),
        .I2(oActive),
        .I3(\oGreen[7]_INST_0_i_3_n_0 ),
        .I4(\oGreen[7]_INST_0_i_2_n_0 ),
        .I5(\oGreen[7]_INST_0_i_1_n_0 ),
        .O(\^oBlue [1]));
  LUT6 #(
    .INIT(64'hF0FEF0F000000000)) 
    \oBlue[4]_INST_0 
       (.I0(\oBlue[4]_INST_0_i_1_n_0 ),
        .I1(\oRed[5]_INST_0_i_1_n_0 ),
        .I2(\oGreen[7]_INST_0_i_3_n_0 ),
        .I3(\oGreen[7]_INST_0_i_1_n_0 ),
        .I4(\oGreen[7]_INST_0_i_2_n_0 ),
        .I5(oActive),
        .O(\^oBlue [4]));
  LUT6 #(
    .INIT(64'h5554555450505554)) 
    \oBlue[4]_INST_0_i_1 
       (.I0(\oGreen[7]_INST_0_i_19_n_0 ),
        .I1(i_CountH[8]),
        .I2(i_CountH[9]),
        .I3(i_CountH[7]),
        .I4(\oGreen[7]_INST_0_i_22_n_0 ),
        .I5(i_CountH[0]),
        .O(\oBlue[4]_INST_0_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA08)) 
    \oBlue[5]_INST_0 
       (.I0(oActive),
        .I1(\oGreen[7]_INST_0_i_2_n_0 ),
        .I2(\oGreen[7]_INST_0_i_1_n_0 ),
        .I3(\oGreen[7]_INST_0_i_3_n_0 ),
        .O(\^oBlue [5]));
  LUT5 #(
    .INIT(32'h00000002)) 
    \oBlue[7]_INST_0 
       (.I0(\oGreen[7]_INST_0_i_5_n_0 ),
        .I1(\oGreen[7]_INST_0_i_3_n_0 ),
        .I2(\oRed[4]_INST_0_i_1_n_0 ),
        .I3(\oRed[5]_INST_0_i_1_n_0 ),
        .I4(\oGreen[7]_INST_0_i_1_n_0 ),
        .O(\^oBlue [7]));
  LUT6 #(
    .INIT(64'h0000FF000000FD00)) 
    \oGreen[0]_INST_0 
       (.I0(\oGreen[7]_INST_0_i_2_n_0 ),
        .I1(\oGreen[7]_INST_0_i_1_n_0 ),
        .I2(\oRed[5]_INST_0_i_1_n_0 ),
        .I3(oActive),
        .I4(\oGreen[7]_INST_0_i_3_n_0 ),
        .I5(\oRed[4]_INST_0_i_1_n_0 ),
        .O(\^oRed [1]));
  LUT4 #(
    .INIT(16'h0D00)) 
    \oGreen[2]_INST_0 
       (.I0(\oGreen[7]_INST_0_i_2_n_0 ),
        .I1(\oGreen[7]_INST_0_i_1_n_0 ),
        .I2(\oGreen[7]_INST_0_i_3_n_0 ),
        .I3(oActive),
        .O(\^oGreen [2]));
  LUT4 #(
    .INIT(16'hCC04)) 
    \oGreen[3]_INST_0 
       (.I0(\oGreen[7]_INST_0_i_2_n_0 ),
        .I1(oActive),
        .I2(\oGreen[7]_INST_0_i_1_n_0 ),
        .I3(\oGreen[7]_INST_0_i_3_n_0 ),
        .O(\^oGreen [3]));
  LUT3 #(
    .INIT(8'hA8)) 
    \oGreen[4]_INST_0 
       (.I0(oActive),
        .I1(\oRed[4]_INST_0_i_1_n_0 ),
        .I2(\oGreen[7]_INST_0_i_1_n_0 ),
        .O(\^oGreen [4]));
  LUT3 #(
    .INIT(8'h02)) 
    \oGreen[5]_INST_0 
       (.I0(oActive),
        .I1(\oRed[5]_INST_0_i_1_n_0 ),
        .I2(\oGreen[7]_INST_0_i_1_n_0 ),
        .O(\^oGreen [5]));
  LUT5 #(
    .INIT(32'h0A080A0A)) 
    \oGreen[6]_INST_0 
       (.I0(oActive),
        .I1(\oRed[5]_INST_0_i_1_n_0 ),
        .I2(\oGreen[7]_INST_0_i_3_n_0 ),
        .I3(\oGreen[7]_INST_0_i_1_n_0 ),
        .I4(\oGreen[7]_INST_0_i_2_n_0 ),
        .O(\^oRed [3]));
  LUT6 #(
    .INIT(64'h008A00FF008A008A)) 
    \oGreen[7]_INST_0 
       (.I0(oActive),
        .I1(\oGreen[7]_INST_0_i_1_n_0 ),
        .I2(\oGreen[7]_INST_0_i_2_n_0 ),
        .I3(\oGreen[7]_INST_0_i_3_n_0 ),
        .I4(\oGreen[7]_INST_0_i_4_n_0 ),
        .I5(\oGreen[7]_INST_0_i_5_n_0 ),
        .O(\^oRed [7]));
  LUT6 #(
    .INIT(64'h00000000C500C5C5)) 
    \oGreen[7]_INST_0_i_1 
       (.I0(\oGreen[7]_INST_0_i_6_n_0 ),
        .I1(\oGreen[7]_INST_0_i_7_n_0 ),
        .I2(\oGreen[7]_INST_0_i_8_n_0 ),
        .I3(\oGreen[7]_INST_0_i_9_n_0 ),
        .I4(\oGreen[7]_INST_0_i_10_n_0 ),
        .I5(\oGreen[7]_INST_0_i_11_n_0 ),
        .O(\oGreen[7]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \oGreen[7]_INST_0_i_10 
       (.I0(i_CountH[4]),
        .I1(i_CountH[6]),
        .I2(i_CountH[5]),
        .I3(i_CountH[3]),
        .O(\oGreen[7]_INST_0_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h88888880AAAAAAAA)) 
    \oGreen[7]_INST_0_i_11 
       (.I0(i_CountH[9]),
        .I1(i_CountH[3]),
        .I2(i_CountH[2]),
        .I3(i_CountH[1]),
        .I4(i_CountH[0]),
        .I5(\oGreen[7]_INST_0_i_13_n_0 ),
        .O(\oGreen[7]_INST_0_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hA0A0A0A003030330)) 
    \oGreen[7]_INST_0_i_12 
       (.I0(\oGreen[7]_INST_0_i_24_n_0 ),
        .I1(\oGreen[7]_INST_0_i_25_n_0 ),
        .I2(i_CountH[2]),
        .I3(i_CountH[1]),
        .I4(i_CountH[0]),
        .I5(i_CountH[3]),
        .O(\oGreen[7]_INST_0_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \oGreen[7]_INST_0_i_13 
       (.I0(i_CountH[7]),
        .I1(i_CountH[8]),
        .I2(i_CountH[6]),
        .I3(i_CountH[4]),
        .I4(i_CountH[5]),
        .O(\oGreen[7]_INST_0_i_13_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hFECC)) 
    \oGreen[7]_INST_0_i_14 
       (.I0(i_CountH[1]),
        .I1(i_CountH[3]),
        .I2(i_CountH[0]),
        .I3(i_CountH[2]),
        .O(\oGreen[7]_INST_0_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h57577777D7575757)) 
    \oGreen[7]_INST_0_i_15 
       (.I0(\oGreen[7]_INST_0_i_8_n_0 ),
        .I1(i_CountV[6]),
        .I2(i_CountV[5]),
        .I3(\oGreen[7]_INST_0_i_26_n_0 ),
        .I4(i_CountV[4]),
        .I5(\oGreen[7]_INST_0_i_27_n_0 ),
        .O(\oGreen[7]_INST_0_i_15_n_0 ));
  LUT6 #(
    .INIT(64'h000000007FFFFFFF)) 
    \oGreen[7]_INST_0_i_16 
       (.I0(i_CountH[2]),
        .I1(i_CountH[4]),
        .I2(i_CountH[6]),
        .I3(i_CountH[5]),
        .I4(i_CountH[3]),
        .I5(\oGreen[7]_INST_0_i_9_n_0 ),
        .O(\oGreen[7]_INST_0_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \oGreen[7]_INST_0_i_17 
       (.I0(i_CountH[2]),
        .I1(i_CountH[4]),
        .I2(i_CountH[8]),
        .I3(i_CountH[6]),
        .I4(i_CountH[9]),
        .I5(i_CountH[0]),
        .O(\oGreen[7]_INST_0_i_17_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    \oGreen[7]_INST_0_i_18 
       (.I0(i_CountH[3]),
        .I1(i_CountH[0]),
        .I2(i_CountH[9]),
        .I3(i_CountH[5]),
        .O(\oGreen[7]_INST_0_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBABABA)) 
    \oGreen[7]_INST_0_i_19 
       (.I0(i_CountH[9]),
        .I1(\oGreen[7]_INST_0_i_28_n_0 ),
        .I2(i_CountH[5]),
        .I3(i_CountH[2]),
        .I4(i_CountH[1]),
        .I5(i_CountH[3]),
        .O(\oGreen[7]_INST_0_i_19_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFF7FFFF)) 
    \oGreen[7]_INST_0_i_2 
       (.I0(i_CountH[8]),
        .I1(i_CountV[5]),
        .I2(i_CountH[7]),
        .I3(i_CountH[9]),
        .I4(\oGreen[7]_INST_0_i_12_n_0 ),
        .O(\oGreen[7]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000057770000)) 
    \oGreen[7]_INST_0_i_20 
       (.I0(i_CountH[5]),
        .I1(i_CountH[4]),
        .I2(\oGreen[7]_INST_0_i_29_n_0 ),
        .I3(i_CountH[3]),
        .I4(\oGreen[7]_INST_0_i_30_n_0 ),
        .I5(i_CountH[9]),
        .O(\oGreen[7]_INST_0_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF0000BFFF)) 
    \oGreen[7]_INST_0_i_21 
       (.I0(i_CountH[3]),
        .I1(i_CountH[2]),
        .I2(i_CountH[6]),
        .I3(i_CountH[8]),
        .I4(i_CountH[5]),
        .I5(\oGreen[7]_INST_0_i_31_n_0 ),
        .O(\oGreen[7]_INST_0_i_21_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    \oGreen[7]_INST_0_i_22 
       (.I0(i_CountH[6]),
        .I1(i_CountH[8]),
        .I2(i_CountH[4]),
        .I3(i_CountH[2]),
        .O(\oGreen[7]_INST_0_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFEFFFEFFFE)) 
    \oGreen[7]_INST_0_i_23 
       (.I0(i_CountV[8]),
        .I1(i_CountV[9]),
        .I2(i_CountV[3]),
        .I3(i_CountV[4]),
        .I4(i_CountV[1]),
        .I5(i_CountV[0]),
        .O(\oGreen[7]_INST_0_i_23_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \oGreen[7]_INST_0_i_24 
       (.I0(i_CountH[5]),
        .I1(i_CountH[4]),
        .I2(i_CountH[6]),
        .O(\oGreen[7]_INST_0_i_24_n_0 ));
  LUT3 #(
    .INIT(8'h7F)) 
    \oGreen[7]_INST_0_i_25 
       (.I0(i_CountH[5]),
        .I1(i_CountH[6]),
        .I2(i_CountH[4]),
        .O(\oGreen[7]_INST_0_i_25_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \oGreen[7]_INST_0_i_26 
       (.I0(i_CountV[1]),
        .I1(i_CountV[0]),
        .O(\oGreen[7]_INST_0_i_26_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \oGreen[7]_INST_0_i_27 
       (.I0(i_CountV[3]),
        .I1(i_CountV[2]),
        .O(\oGreen[7]_INST_0_i_27_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h1FFFFFFF)) 
    \oGreen[7]_INST_0_i_28 
       (.I0(i_CountH[5]),
        .I1(i_CountH[4]),
        .I2(i_CountH[7]),
        .I3(i_CountH[8]),
        .I4(i_CountH[6]),
        .O(\oGreen[7]_INST_0_i_28_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \oGreen[7]_INST_0_i_29 
       (.I0(i_CountH[2]),
        .I1(i_CountH[1]),
        .O(\oGreen[7]_INST_0_i_29_n_0 ));
  LUT5 #(
    .INIT(32'h0000005D)) 
    \oGreen[7]_INST_0_i_3 
       (.I0(i_CountH[9]),
        .I1(\oGreen[7]_INST_0_i_13_n_0 ),
        .I2(\oGreen[7]_INST_0_i_14_n_0 ),
        .I3(\oGreen[7]_INST_0_i_15_n_0 ),
        .I4(\oGreen[7]_INST_0_i_16_n_0 ),
        .O(\oGreen[7]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \oGreen[7]_INST_0_i_30 
       (.I0(i_CountH[8]),
        .I1(i_CountH[6]),
        .O(\oGreen[7]_INST_0_i_30_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFF1FFF)) 
    \oGreen[7]_INST_0_i_31 
       (.I0(i_CountH[5]),
        .I1(i_CountH[4]),
        .I2(i_CountH[1]),
        .I3(i_CountH[7]),
        .I4(i_CountH[0]),
        .I5(i_CountH[9]),
        .O(\oGreen[7]_INST_0_i_31_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF35FF)) 
    \oGreen[7]_INST_0_i_4 
       (.I0(\oGreen[7]_INST_0_i_17_n_0 ),
        .I1(\oGreen[7]_INST_0_i_18_n_0 ),
        .I2(\oGreen[7]_INST_0_i_19_n_0 ),
        .I3(\oGreen[7]_INST_0_i_9_n_0 ),
        .I4(\oGreen[7]_INST_0_i_20_n_0 ),
        .O(\oGreen[7]_INST_0_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h22020202)) 
    \oGreen[7]_INST_0_i_5 
       (.I0(oActive),
        .I1(\oGreen[7]_INST_0_i_21_n_0 ),
        .I2(i_CountH[5]),
        .I3(\oGreen[7]_INST_0_i_22_n_0 ),
        .I4(i_CountH[3]),
        .O(\oGreen[7]_INST_0_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \oGreen[7]_INST_0_i_6 
       (.I0(\oGreen[7]_INST_0_i_23_n_0 ),
        .I1(i_CountV[5]),
        .I2(i_CountV[6]),
        .I3(i_CountV[2]),
        .O(\oGreen[7]_INST_0_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hFEAA)) 
    \oGreen[7]_INST_0_i_7 
       (.I0(i_CountV[6]),
        .I1(i_CountV[3]),
        .I2(i_CountV[4]),
        .I3(i_CountV[5]),
        .O(\oGreen[7]_INST_0_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \oGreen[7]_INST_0_i_8 
       (.I0(i_CountV[7]),
        .I1(i_CountV[8]),
        .I2(i_CountV[9]),
        .O(\oGreen[7]_INST_0_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \oGreen[7]_INST_0_i_9 
       (.I0(i_CountH[8]),
        .I1(i_CountH[9]),
        .I2(i_CountH[7]),
        .O(\oGreen[7]_INST_0_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \oRed[4]_INST_0 
       (.I0(\oGreen[7]_INST_0_i_3_n_0 ),
        .I1(\oRed[4]_INST_0_i_1_n_0 ),
        .I2(\oRed[5]_INST_0_i_1_n_0 ),
        .I3(\oGreen[7]_INST_0_i_1_n_0 ),
        .I4(oActive),
        .O(\^oRed [4]));
  LUT6 #(
    .INIT(64'h000000000000EF00)) 
    \oRed[4]_INST_0_i_1 
       (.I0(i_CountH[0]),
        .I1(i_CountH[9]),
        .I2(\oGreen[7]_INST_0_i_22_n_0 ),
        .I3(\oGreen[7]_INST_0_i_9_n_0 ),
        .I4(\oGreen[7]_INST_0_i_19_n_0 ),
        .I5(\oGreen[7]_INST_0_i_20_n_0 ),
        .O(\oRed[4]_INST_0_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h4044)) 
    \oRed[5]_INST_0 
       (.I0(\oGreen[7]_INST_0_i_3_n_0 ),
        .I1(oActive),
        .I2(\oGreen[7]_INST_0_i_1_n_0 ),
        .I3(\oRed[5]_INST_0_i_1_n_0 ),
        .O(\^oRed [5]));
  LUT6 #(
    .INIT(64'hFBFBFBBBFBFBFBFB)) 
    \oRed[5]_INST_0_i_1 
       (.I0(\oGreen[7]_INST_0_i_20_n_0 ),
        .I1(\oGreen[7]_INST_0_i_9_n_0 ),
        .I2(\oGreen[7]_INST_0_i_19_n_0 ),
        .I3(i_CountH[5]),
        .I4(i_CountH[9]),
        .I5(\oRed[5]_INST_0_i_2_n_0 ),
        .O(\oRed[5]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \oRed[5]_INST_0_i_2 
       (.I0(i_CountH[0]),
        .I1(i_CountH[3]),
        .O(\oRed[5]_INST_0_i_2_n_0 ));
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
