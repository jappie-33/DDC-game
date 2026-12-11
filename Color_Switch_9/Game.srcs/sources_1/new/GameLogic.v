`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 18:50:08
// Design Name: 
// Module Name: GameLogic
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module GameLogic(
 input  wire  iClk,
    input  wire iRst,
    input  wire iStartReset,
    input  wire iNewFrame,
    input  wire [9:0] iShapeX,
    input  wire [9:0] iShapeY,
    input  wire [5:0] iShapeSize,
    output wire [1:0] oState,
    output wire oGameActive,
    output wire oResetGame,
    output wire oDisplayColor,
    output wire [3:0] oColor1,
    output wire [3:0] oColor2,
    output wire [3:0] oColor3,
    output wire [3:0] oColor4,
    output wire [3:0] oColor5,
    output wire [3:0] oColor6,
    output wire [3:0] oColor7,
    output wire [3:0] oColor8,
    output wire [3:0] oColor9,
    output wire [3:0] oSelectSquare,
    output wire [3:0] oLEDs
);
    wire wGameOver;
    wire wXFramesPast;
    wire [3:0] wSeed;

    FSMGameFiles u_fsm_game (
        .iGameOver(wGameOver),
        .StartReset(iStartReset),
        .Clk(iClk),
        .Rst(iRst),
        .state(oState),
        .resetLives(oResetGame),
        .oGameActive(oGameActive)
    );

    CounterFrames u_counter_frames (
        .newFrame(iNewFrame),
        .Clk(iClk),
        .Rst(iRst),
        .Enable(oGameActive),
        .ResetWave(oResetGame),
        .XFramesPast(wXFramesPast)
    );

    RandomSeedGenerator u_seed_gen (
        .Button(wXFramesPast),
        .Rst(iRst),
        .Clk(iClk),
        .Seed(wSeed)
    );

    RandomNumberGenerator u_rng (
        .Clk(iClk),
        .SeedChange(wXFramesPast),
        .seed(wSeed),
        .color1(oColor1),
        .color2(oColor2),
        .color3(oColor3),
        .color4(oColor4),
        .color5(oColor5),
        .color6(oColor6),
        .color7(oColor7),
        .color8(oColor8),
        .color9(oColor9),
        .SelectSquare(oSelectSquare)
    );

    ShowColorAtRestart u_show_color (
        .NewWave(wXFramesPast),
        .Rst(iRst),
        .iResetGame(oResetGame),
        .Clk(iClk),
        .NewFrame(iNewFrame),
        .ShowColor(oDisplayColor)
    );

    GameLives u_game_lives (
        .iRst(iRst),
        .iResetLives(oResetGame),
        .iClk(iClk),
        .iCheck(wXFramesPast),
        .iGameActive(oGameActive),
        .iShapeX(iShapeX),
        .iShapeY(iShapeY),
        .iShapeSize(iShapeSize),
        .iColor1(oColor1),
        .iColor2(oColor2),
        .iColor3(oColor3),
        .iColor4(oColor4),
        .iColor5(oColor5),
        .iColor6(oColor6),
        .iColor7(oColor7),
        .iColor8(oColor8),
        .iColor9(oColor9),
        .iSelectSquare(oSelectSquare),
        .oLEDs(oLEDs),
        .oGameOver(wGameOver)
    );
  
endmodule
