`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.12.2026 17:41:36
// Design Name: 
// Module Name: ShowColorAtRestart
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


module ShowColorAtRestart#(
parameter LIM =120,
parameter N = $clog2(LIM-1)
)
(
input NewWave,Rst,iResetGame,Clk,NewFrame,
output reg ShowColor
    );
reg [N-1:0] counter;
always @(posedge Clk)
begin
if (Rst || iResetGame) begin
    counter <=0;
    ShowColor <= 1;
    end
else if (NewWave) begin
    counter <=0;
    ShowColor <= 1;
    end
else if (NewFrame) begin
    if (counter < LIM) begin
        counter <= counter + 1;
        ShowColor <= 1;
        end
    else ShowColor <= 0;
    end
end
endmodule
