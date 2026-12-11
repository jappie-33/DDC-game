//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
//Date        : Fri Dec 11 17:56:41 2026
//Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (TMDS_Clk_n,
    TMDS_Clk_p,
    TMDS_Data_n,
    TMDS_Data_p,
    iClk,
    iPD,
    iPL,
    iPR,
    iPU,
    iRst,
    iSW1,
    oLEDs);
  output TMDS_Clk_n;
  output TMDS_Clk_p;
  output [2:0]TMDS_Data_n;
  output [2:0]TMDS_Data_p;
  input iClk;
  input iPD;
  input iPL;
  input iPR;
  input iPU;
  input iRst;
  input iSW1;
  output [3:0]oLEDs;

  wire TMDS_Clk_n;
  wire TMDS_Clk_p;
  wire [2:0]TMDS_Data_n;
  wire [2:0]TMDS_Data_p;
  wire iClk;
  wire iPD;
  wire iPL;
  wire iPR;
  wire iPU;
  wire iRst;
  wire iSW1;
  wire [3:0]oLEDs;

  design_1 design_1_i
       (.TMDS_Clk_n(TMDS_Clk_n),
        .TMDS_Clk_p(TMDS_Clk_p),
        .TMDS_Data_n(TMDS_Data_n),
        .TMDS_Data_p(TMDS_Data_p),
        .iClk(iClk),
        .iPD(iPD),
        .iPL(iPL),
        .iPR(iPR),
        .iPU(iPU),
        .iRst(iRst),
        .iSW1(iSW1),
        .oLEDs(oLEDs));
endmodule
