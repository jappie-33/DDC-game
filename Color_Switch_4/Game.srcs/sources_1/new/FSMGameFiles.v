`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 11:37:14
// Design Name: 
// Module Name: FSMGameFiles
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


module FSMGameFiles(
input [1:0] lives,
input StartReset,Clk,Rst,
output reg [1:0] state,
output reg resetLives
    );
localparam  [1:0] S1 = 1, S2 = 2 , S3 =0;
reg [1:0] nextState;
always @(posedge Clk) begin
    if (Rst) 
        state <= S1;
    else
        state <= nextState;
end
always @(*) begin
    case(state)
        S1: begin
            if( StartReset == 1)begin
                 nextState = S2;
                 resetLives = 1;
            end
        end
        S2: begin
            if(lives == 0) nextState = S3;
        end
        S3: begin
            if(StartReset == 1)begin 
                nextState = S2;
                resetLives = 1;
            end 
        end 
    endcase
end
endmodule
