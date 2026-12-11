`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.12.2026 22:45:42
// Design Name: 
// Module Name: BlinkCounter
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


module BlinkCounter#(
parameter LIM = 60,
parameter N = $clog2(LIM-1)
)
(
input Clk,Rst,newFrame,
output OnOrOff
   );
reg [N-1:0] counter;
always @(posedge Clk) begin
    if (Rst) begin
        counter <= 0;
    end
    else if (newFrame)begin
        if (counter == LIM - 1) counter <= 0;
        else
        counter <= counter + 1;
    end
end
assign OnOrOff = (counter < (LIM / 2));
endmodule
