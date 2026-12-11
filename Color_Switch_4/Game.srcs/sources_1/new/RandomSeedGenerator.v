`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.12.2026 10:40:40
// Design Name: 
// Module Name: RandomSeedGenerator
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


module RandomSeedGenerator#(
parameter LIM = 13,
parameter N = $clog2(LIM-1)
)
(
input  Button,Rst,Clk,
output reg [N-1:0] Seed
 );
reg [N-1:0] counter;

always @(posedge Clk)
begin
 if (Rst) begin
    counter <=0;
    Seed <= 0;
 end
 else begin
    if(counter == LIM-1)
        counter <=0;
    else
        counter <= counter+1;
    if (Button == 1)
        Seed <= counter;
    end
end
endmodule
