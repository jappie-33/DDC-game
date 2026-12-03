//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
//Date        : Thu Dec  3 19:57:26 2026
//Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=9,numReposBlks=9,numNonXlnxBlks=1,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=6,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
   (TMDS_Clk_n,
    TMDS_Clk_p,
    TMDS_Data_n,
    TMDS_Data_p,
    iClk,
    iRst);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.TMDS_CLK_N CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.TMDS_CLK_N, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) output TMDS_Clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.TMDS_CLK_P CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.TMDS_CLK_P, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) output TMDS_Clk_p;
  output [2:0]TMDS_Data_n;
  output [2:0]TMDS_Data_p;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ICLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ICLK, CLK_DOMAIN design_1_iClk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input iClk;
  input iRst;

  wire CounterFrames_0_XFramesPast;
  wire [1:0]RandomNumberGenerator_0_SelectSquare;
  wire [2:0]RandomNumberGenerator_0_color1;
  wire [2:0]RandomNumberGenerator_0_color2;
  wire [2:0]RandomNumberGenerator_0_color3;
  wire [2:0]RandomNumberGenerator_0_color4;
  wire [3:0]RandomSeedGenerator_0_Seed;
  wire ShowColorAtRestart_0_ShowColor;
  wire TMDS_Clk_n;
  wire TMDS_Clk_p;
  wire [2:0]TMDS_Data_n;
  wire [2:0]TMDS_Data_p;
  wire Video_pattern_0_newFrame;
  wire Video_pattern_0_oActive;
  wire [7:0]Video_pattern_0_oBlue;
  wire [7:0]Video_pattern_0_oGreen;
  wire [7:0]Video_pattern_0_oRed;
  wire [9:0]Video_timings_0_oCountH;
  wire [9:0]Video_timings_0_oCountV;
  wire Video_timings_0_oHS;
  wire Video_timings_0_oVS;
  wire clk_wiz_0_clk_out1;
  wire clk_wiz_0_clk_out2;
  wire iClk;
  wire iRst;
  wire [23:0]xlconcat_0_dout;

  design_1_CounterFrames_0_0 CounterFrames_0
       (.Clk(clk_wiz_0_clk_out1),
        .Rst(iRst),
        .XFramesPast(CounterFrames_0_XFramesPast),
        .newFrame(Video_pattern_0_newFrame));
  design_1_RandomNumberGenerator_0_0 RandomNumberGenerator_0
       (.Clk(clk_wiz_0_clk_out1),
        .SeedChange(CounterFrames_0_XFramesPast),
        .SelectSquare(RandomNumberGenerator_0_SelectSquare),
        .color1(RandomNumberGenerator_0_color1),
        .color2(RandomNumberGenerator_0_color2),
        .color3(RandomNumberGenerator_0_color3),
        .color4(RandomNumberGenerator_0_color4),
        .seed(RandomSeedGenerator_0_Seed));
  design_1_RandomSeedGenerator_0_0 RandomSeedGenerator_0
       (.Button(CounterFrames_0_XFramesPast),
        .Clk(clk_wiz_0_clk_out1),
        .Rst(iRst),
        .Seed(RandomSeedGenerator_0_Seed));
  design_1_ShowColorAtRestart_0_0 ShowColorAtRestart_0
       (.Clk(clk_wiz_0_clk_out1),
        .NewFrame(Video_pattern_0_newFrame),
        .NewWave(CounterFrames_0_XFramesPast),
        .Rst(iRst),
        .ShowColor(ShowColorAtRestart_0_ShowColor));
  design_1_Video_pattern_0_0 Video_pattern_0
       (.Clk(clk_wiz_0_clk_out1),
        .Color1(RandomNumberGenerator_0_color1),
        .Color2(RandomNumberGenerator_0_color2),
        .Color3(RandomNumberGenerator_0_color3),
        .Color4(RandomNumberGenerator_0_color4),
        .DisplayColor(ShowColorAtRestart_0_ShowColor),
        .Rst(iRst),
        .SelectSquare(RandomNumberGenerator_0_SelectSquare),
        .i_CountH(Video_timings_0_oCountH),
        .i_CountV(Video_timings_0_oCountV),
        .newFrame(Video_pattern_0_newFrame),
        .oActive(Video_pattern_0_oActive),
        .oBlue(Video_pattern_0_oBlue),
        .oGreen(Video_pattern_0_oGreen),
        .oRed(Video_pattern_0_oRed));
  design_1_Video_timings_0_0 Video_timings_0
       (.iClk(clk_wiz_0_clk_out1),
        .iRst(iRst),
        .oCountH(Video_timings_0_oCountH),
        .oCountV(Video_timings_0_oCountV),
        .oHS(Video_timings_0_oHS),
        .oVS(Video_timings_0_oVS));
  design_1_clk_wiz_0_0 clk_wiz_0
       (.clk_in1(iClk),
        .clk_out1(clk_wiz_0_clk_out1),
        .clk_out2(clk_wiz_0_clk_out2));
  design_1_rgb2dvi_0_0 rgb2dvi_0
       (.PixelClk(clk_wiz_0_clk_out1),
        .SerialClk(clk_wiz_0_clk_out2),
        .TMDS_Clk_n(TMDS_Clk_n),
        .TMDS_Clk_p(TMDS_Clk_p),
        .TMDS_Data_n(TMDS_Data_n),
        .TMDS_Data_p(TMDS_Data_p),
        .aRst(iRst),
        .vid_pData(xlconcat_0_dout),
        .vid_pHSync(Video_timings_0_oHS),
        .vid_pVDE(Video_pattern_0_oActive),
        .vid_pVSync(Video_timings_0_oVS));
  design_1_xlconcat_0_0 xlconcat_0
       (.In0(Video_pattern_0_oGreen),
        .In1(Video_pattern_0_oBlue),
        .In2(Video_pattern_0_oRed),
        .dout(xlconcat_0_dout));
endmodule
