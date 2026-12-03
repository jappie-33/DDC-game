`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.12.2026 12:13:34
// Design Name: 
// Module Name: RandomNumberGenerator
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


module RandomNumberGenerator(
input Clk,SeedChange,
input wire [3:0] seed,
output reg [2:0] color1,color2,color3,color4,
output reg [1:0] SelectSquare

);
reg  [3:0] x = 0;
wire [3:0] x1 = ((5 * x)  + 3) % 16;
wire [3:0] x2 = ((5 * x1) + 3) % 16;
wire [3:0] x3 = ((5 * x2) + 3) % 16;
wire [3:0] x4 = ((5 * x3) + 3) % 16;
wire [3:0] x5 = ((5 * x4) + 3) % 16;
always@(posedge Clk)
begin 
if (SeedChange == 1)
    x <= seed;
end
function [2:0] ValueToColor(input [3:0] val);
if (val==0|| val == 5) ValueToColor= 0;
else if (val == 6 || val == 11) ValueToColor = 1;
else if (val == 2 || val == 12) ValueToColor = 2;
else if (val == 4 || val == 15)  ValueToColor = 3;
else if (val == 1 || val == 10)  ValueToColor = 4;
else if (val == 3 || val == 14)  ValueToColor = 5;
else if (val == 7 || val == 9)  ValueToColor = 6;
else ValueToColor = 7;
endfunction
function [1:0] ValueToSquare(input [3:0] val);
if (val == 2 || val == 7 || val == 9  || val == 14) ValueToSquare = 1;
else if (val == 0 || val == 5 || val == 11 || val == 13) ValueToSquare = 2;
else if (val == 3 || val == 6 || val == 8  || val == 15) ValueToSquare = 3;
else ValueToSquare = 4; 
endfunction
always @(*) begin
color1 = ValueToColor(x);
color2 = ValueToColor(x1);
color3 = ValueToColor(x2);
color4 = ValueToColor(x3);
SelectSquare = ValueToSquare (x5);
end
endmodule