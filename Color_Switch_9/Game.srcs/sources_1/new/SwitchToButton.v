`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.12.2026 14:34:38
// Design Name: 
// Module Name: SwitchToButton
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


module SwitchToButton(
input Switch, Clk, Rst,
output reg Button
);
reg Sync1,Sync2;
reg currentInput;
always @(posedge Clk) begin
    if(Rst) begin
        currentInput <= Switch;
        Sync1 <= Switch;
        Sync2 <= Switch;
        Button <= 0;
    end
    else begin
        Sync1 <= Switch;
        Sync2 <= Sync1;
        currentInput <= Sync2;
        if (currentInput != Sync2) Button <= 1;
        else Button <= 0;
    end
end

        
endmodule
