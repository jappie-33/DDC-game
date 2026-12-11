`timescale 1ns / 1ps

module RandomNumberGenerator(
input Clk,SeedChange,
input wire [3:0] seed,
output reg [3:0] color1,color2,color3,color4,color5,color6,color7,color8,color9,
output reg [3:0] SelectSquare

);
reg  [3:0] x = 0;
wire [3:0] x1 = ((5 * x)  + 3) % 16;
wire [3:0] x2 = ((5 * x1) + 3) % 16;
wire [3:0] x3 = ((5 * x2) + 3) % 16;
wire [3:0] x4 = ((5 * x3) + 3) % 16;
wire [3:0] x5 = ((5 * x4) + 3) % 16;
wire [3:0] x6 = ((5 * x5) + 3) % 16;
wire [3:0] x7 = ((5 * x6) + 3) % 16;
wire [3:0] x8 = ((5 * x7) + 3) % 16;
wire [3:0] x9 = ((5 * x8) + 3) % 16;
always@(posedge Clk)
begin 
if (SeedChange == 1)
    x <= seed;
end
function [3:0] ValueToColor(input [3:0] val);
ValueToColor = val;
endfunction
function [3:0] ValueToSquare(input [3:0] val);
if (val == 0 || val == 9) ValueToSquare = 1;
else if (val == 1 || val == 10) ValueToSquare = 2;
else if (val == 2 || val == 11) ValueToSquare = 3;
else if (val == 3 || val == 12) ValueToSquare = 4;
else if (val == 4 || val == 13) ValueToSquare = 5;
else if (val == 5 || val == 14) ValueToSquare = 6;
else if (val == 6 || val == 15) ValueToSquare = 7;
else if (val == 7) ValueToSquare = 8;
else ValueToSquare = 9;
endfunction
always @(*) begin
color1 = ValueToColor(x);
color2 = ValueToColor(x1);
color3 = ValueToColor(x2);
color4 = ValueToColor(x3);
color5 = ValueToColor(x4);
color6 = ValueToColor(x5);
color7 = ValueToColor(x6);
color8 = ValueToColor(x7);
color9 = ValueToColor(x8);
SelectSquare = ValueToSquare(x9);
end
endmodule