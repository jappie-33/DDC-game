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
input iGameOver,
input StartReset,Clk,Rst,
output reg [1:0] state,
output reg resetLives,
output wire oGameActive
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
    nextState  = state;
    resetLives = 1'b0;
    case(state)
        S1: begin
            if( StartReset == 1)begin
                 nextState = S2;
                 resetLives = 1'b1;
            end
        end
        S2: begin
            if(iGameOver == 1) nextState = S3;
        end
        S3: begin
            if(StartReset == 1)begin 
                nextState = S2;
                resetLives = 1'b1;
            end 
        end
        default: begin
            nextState  = S1;
            resetLives = 1'b0;
        end
    endcase
end
assign oGameActive = (state == S2);
endmodule
