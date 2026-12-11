`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.10.2026 09:27:52
// Design Name: 
// Module Name: video_timings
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


module video_timings #(
    parameter WIDTH = 640,
    parameter H_FP = 16,
    parameter H_PW = 96,
    parameter H_BP = 48,
    parameter H_TOT = WIDTH + H_FP + H_PW + H_BP,
    parameter H_bits = $clog2(H_TOT), // $clog2 returns the ceiling of log_2

    parameter HEIGHT = 480,
    parameter V_FP = 10,
    parameter V_PW = 2,
    parameter V_BP = 33,
    parameter V_TOT = HEIGHT + V_FP + V_PW + V_BP,
    parameter V_bits = $clog2(V_TOT)
)(
    input wire iClk, iRst,
    output wire [H_bits-1:0] oCountH,
    output wire [V_bits-1:0] oCountV,
    output wire oHS, oVS
    
);
    
    counter_NoEnable#(.LIM (H_TOT)) counter_H(.iClk(iClk), .iRst(iRst), .oQ(oCountH));
    counter_Enable#(.LIM (V_TOT)) counter_V( .iClk(iClk), . iRst(iRst), .iEn(oCountH == H_TOT-1), .oQ(oCountV));
    
    assign oHS = ((oCountH < WIDTH + H_FP) || (oCountH >= WIDTH + H_FP + H_PW));
    assign oVS = ((oCountV < HEIGHT + V_FP) || (oCountV >= HEIGHT + V_FP + V_PW));
    
endmodule 
