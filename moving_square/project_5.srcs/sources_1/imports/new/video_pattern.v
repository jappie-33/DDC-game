`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.10.2026 12:14:05
// Design Name: 
// Module Name: video_pattern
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


module video_pattern #(
    parameter WIDTH = 640,
    parameter H_FP = 16,
    parameter H_PW = 96,
    parameter H_BP = 48,
    parameter H_TOT = WIDTH + H_FP + H_PW + H_BP,
    parameter H_bits = $clog2(H_TOT),

    parameter HEIGHT = 480,
    parameter V_FP = 10,
    parameter V_PW = 2,
    parameter V_BP = 33,
    parameter V_TOT = HEIGHT + V_FP + V_PW + V_BP,
    parameter V_bits = $clog2(V_TOT)
)(
    input wire iClk, iRst,
    input wire [H_bits-1:0] iCountH,
    input wire [V_bits-1:0] iCountV,
    input wire [9:0] iShapeX,
    input wire [9:0] iShapeY,
    input wire [5:0] iShapeSize,
    output wire oActive,
    output reg [7:0] oRed,
    output reg [7:0] oGreen,
    output reg [7:0] oBlue
);

    assign oActive = (iCountH < WIDTH) && (iCountV < HEIGHT);

    always @(*) begin
        if (oActive &&
            (iCountH >= iShapeX) && (iCountH < iShapeX + iShapeSize) &&
            (iCountV >= iShapeY) && (iCountV < iShapeY + iShapeSize)) begin
            oRed   = 8'd255;
            oGreen = 8'd0;
            oBlue  = 8'd0;
        end
        else begin
            oRed   = 8'd0;
            oGreen = 8'd0;
            oBlue  = 8'd0;
        end
    end

endmodule