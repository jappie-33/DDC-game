//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
//Date        : Fri Dec 11 17:56:41 2026
//Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=20,numReposBlks=20,numNonXlnxBlks=1,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=17,numPkgbdBlks=0,bdsource=USER,synth_mode=None}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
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
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.TMDS_CLK_N CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.TMDS_CLK_N, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) output TMDS_Clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.TMDS_CLK_P CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.TMDS_CLK_P, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) output TMDS_Clk_p;
  output [2:0]TMDS_Data_n;
  output [2:0]TMDS_Data_p;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ICLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ICLK, CLK_DOMAIN design_1_iClk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input iClk;
  input iPD;
  input iPL;
  input iPR;
  input iPU;
  input iRst;
  input iSW1;
  output [3:0]oLEDs;

  wire [7:0]CircleOverlay_0_oBlue;
  wire [7:0]CircleOverlay_0_oGreen;
  wire [7:0]CircleOverlay_0_oRed;
  wire CounterFrames_0_XFramesPast;
  wire FSMGameFiles_0_oGameActive;
  wire FSMGameFiles_0_resetLives;
  wire [1:0]FSMGameFiles_0_state;
  wire GameLives_0_oGameOver;
  wire [5:0]LED_toggling_FSM_0_oShapeSize;
  wire [9:0]LED_toggling_FSM_0_oShapeX;
  wire [9:0]LED_toggling_FSM_0_oShapeY;
  wire [3:0]RandomNumberGenerator_0_SelectSquare;
  wire [3:0]RandomNumberGenerator_0_color1;
  wire [3:0]RandomNumberGenerator_0_color2;
  wire [3:0]RandomNumberGenerator_0_color3;
  wire [3:0]RandomNumberGenerator_0_color4;
  wire [3:0]RandomNumberGenerator_0_color5;
  wire [3:0]RandomNumberGenerator_0_color6;
  wire [3:0]RandomNumberGenerator_0_color7;
  wire [3:0]RandomNumberGenerator_0_color8;
  wire [3:0]RandomNumberGenerator_0_color9;
  wire [3:0]RandomSeedGenerator_0_Seed;
  wire ShowColorAtRestart_0_ShowColor;
  wire SwitchToButton_0_Button;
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
  wire debounce_switch_0_o_Switch;
  wire debounce_switch_1_o_Switch;
  wire debounce_switch_2_o_Switch;
  wire debounce_switch_3_o_Switch;
  wire debounce_switch_4_o_Switch;
  wire debounce_switch_5_o_Switch;
  wire iClk;
  wire iPD;
  wire iPL;
  wire iPR;
  wire iPU;
  wire iRst;
  wire iSW1;
  wire [3:0]oLEDs;
  wire [23:0]xlconcat_0_dout;

  design_1_CircleOverlay_0_0 CircleOverlay_0
       (.iBlue(Video_pattern_0_oBlue),
        .iClk(clk_wiz_0_clk_out1),
        .iCountH(Video_timings_0_oCountH),
        .iCountV(Video_timings_0_oCountV),
        .iEnable(FSMGameFiles_0_oGameActive),
        .iGreen(Video_pattern_0_oGreen),
        .iRed(Video_pattern_0_oRed),
        .iRst(iRst),
        .iShapeSize(LED_toggling_FSM_0_oShapeSize),
        .iShapeX(LED_toggling_FSM_0_oShapeX),
        .iShapeY(LED_toggling_FSM_0_oShapeY),
        .oBlue(CircleOverlay_0_oBlue),
        .oGreen(CircleOverlay_0_oGreen),
        .oRed(CircleOverlay_0_oRed));
  design_1_CounterFrames_0_0 CounterFrames_0
       (.Clk(clk_wiz_0_clk_out1),
        .Enable(FSMGameFiles_0_oGameActive),
        .ResetWave(FSMGameFiles_0_resetLives),
        .Rst(iRst),
        .XFramesPast(CounterFrames_0_XFramesPast),
        .newFrame(Video_pattern_0_newFrame));
  design_1_FSMGameFiles_0_0 FSMGameFiles_0
       (.Clk(clk_wiz_0_clk_out1),
        .Rst(iRst),
        .StartReset(SwitchToButton_0_Button),
        .iGameOver(GameLives_0_oGameOver),
        .oGameActive(FSMGameFiles_0_oGameActive),
        .resetLives(FSMGameFiles_0_resetLives),
        .state(FSMGameFiles_0_state));
  design_1_GameLives_0_0 GameLives_0
       (.iCheck(CounterFrames_0_XFramesPast),
        .iClk(clk_wiz_0_clk_out1),
        .iColor1(RandomNumberGenerator_0_color1),
        .iColor2(RandomNumberGenerator_0_color2),
        .iColor3(RandomNumberGenerator_0_color3),
        .iColor4(RandomNumberGenerator_0_color4),
        .iColor5(RandomNumberGenerator_0_color5),
        .iColor6(RandomNumberGenerator_0_color6),
        .iColor7(RandomNumberGenerator_0_color7),
        .iColor8(RandomNumberGenerator_0_color8),
        .iColor9(RandomNumberGenerator_0_color9),
        .iGameActive(FSMGameFiles_0_oGameActive),
        .iResetLives(FSMGameFiles_0_resetLives),
        .iRst(iRst),
        .iSelectSquare(RandomNumberGenerator_0_SelectSquare),
        .iShapeSize(LED_toggling_FSM_0_oShapeSize),
        .iShapeX(LED_toggling_FSM_0_oShapeX),
        .iShapeY(LED_toggling_FSM_0_oShapeY),
        .oGameOver(GameLives_0_oGameOver),
        .oLEDs(oLEDs));
  design_1_LED_toggling_FSM_0_0 LED_toggling_FSM_0
       (.iClk(clk_wiz_0_clk_out1),
        .iGameActive(FSMGameFiles_0_oGameActive),
        .iPD(debounce_switch_2_o_Switch),
        .iPL(debounce_switch_3_o_Switch),
        .iPR(debounce_switch_5_o_Switch),
        .iPU(debounce_switch_1_o_Switch),
        .iResetGame(FSMGameFiles_0_resetLives),
        .iRst(debounce_switch_0_o_Switch),
        .oShapeSize(LED_toggling_FSM_0_oShapeSize),
        .oShapeX(LED_toggling_FSM_0_oShapeX),
        .oShapeY(LED_toggling_FSM_0_oShapeY));
  design_1_RandomNumberGenerator_0_0 RandomNumberGenerator_0
       (.Clk(clk_wiz_0_clk_out1),
        .SeedChange(CounterFrames_0_XFramesPast),
        .SelectSquare(RandomNumberGenerator_0_SelectSquare),
        .color1(RandomNumberGenerator_0_color1),
        .color2(RandomNumberGenerator_0_color2),
        .color3(RandomNumberGenerator_0_color3),
        .color4(RandomNumberGenerator_0_color4),
        .color5(RandomNumberGenerator_0_color5),
        .color6(RandomNumberGenerator_0_color6),
        .color7(RandomNumberGenerator_0_color7),
        .color8(RandomNumberGenerator_0_color8),
        .color9(RandomNumberGenerator_0_color9),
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
        .ShowColor(ShowColorAtRestart_0_ShowColor),
        .iResetGame(FSMGameFiles_0_resetLives));
  design_1_SwitchToButton_0_0 SwitchToButton_0
       (.Button(SwitchToButton_0_Button),
        .Clk(clk_wiz_0_clk_out1),
        .Rst(iRst),
        .Switch(debounce_switch_4_o_Switch));
  design_1_Video_pattern_0_0 Video_pattern_0
       (.Clk(clk_wiz_0_clk_out1),
        .Color1(RandomNumberGenerator_0_color1),
        .Color2(RandomNumberGenerator_0_color2),
        .Color3(RandomNumberGenerator_0_color3),
        .Color4(RandomNumberGenerator_0_color4),
        .Color5(RandomNumberGenerator_0_color5),
        .Color6(RandomNumberGenerator_0_color6),
        .Color7(RandomNumberGenerator_0_color7),
        .Color8(RandomNumberGenerator_0_color8),
        .Color9(RandomNumberGenerator_0_color9),
        .DisplayColor(ShowColorAtRestart_0_ShowColor),
        .Rst(iRst),
        .SelectSquare(RandomNumberGenerator_0_SelectSquare),
        .iState(FSMGameFiles_0_state),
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
  design_1_debounce_switch_0_0 debounce_switch_0
       (.i_Clk(clk_wiz_0_clk_out1),
        .i_Switch(iRst),
        .o_Switch(debounce_switch_0_o_Switch));
  design_1_debounce_switch_0_1 debounce_switch_1
       (.i_Clk(clk_wiz_0_clk_out1),
        .i_Switch(iPU),
        .o_Switch(debounce_switch_1_o_Switch));
  design_1_debounce_switch_0_2 debounce_switch_2
       (.i_Clk(clk_wiz_0_clk_out1),
        .i_Switch(iPD),
        .o_Switch(debounce_switch_2_o_Switch));
  design_1_debounce_switch_0_3 debounce_switch_3
       (.i_Clk(clk_wiz_0_clk_out1),
        .i_Switch(iPL),
        .o_Switch(debounce_switch_3_o_Switch));
  design_1_debounce_switch_4_0 debounce_switch_4
       (.i_Clk(clk_wiz_0_clk_out1),
        .i_Switch(iSW1),
        .o_Switch(debounce_switch_4_o_Switch));
  design_1_debounce_switch_0_5 debounce_switch_5
       (.i_Clk(clk_wiz_0_clk_out1),
        .i_Switch(iPR),
        .o_Switch(debounce_switch_5_o_Switch));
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
       (.In0(CircleOverlay_0_oGreen),
        .In1(CircleOverlay_0_oBlue),
        .In2(CircleOverlay_0_oRed),
        .dout(xlconcat_0_dout));
endmodule
