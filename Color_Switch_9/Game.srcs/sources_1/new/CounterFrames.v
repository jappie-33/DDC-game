`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.12.2026 13:54:47
// Design Name: 
// Module Name: CounterFrames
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


module CounterFrames#(
parameter LIM = 180,
parameter N = $clog2(LIM-1)
)
(
input newFrame,Clk,Rst,Enable,ResetWave,
output XFramesPast
);
reg [N-1:0] counter;
always @ (posedge Clk)
begin
if (Rst == 1 || ResetWave == 1)
    counter <=0;
else if (Enable && newFrame)
    if(counter == LIM - 1)
        counter <= 0;
    else    
        counter <= counter + 1;
end
assign XFramesPast = Enable && newFrame && counter == LIM - 1;
endmodule
