`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.12.2026 21:39:26
// Design Name: 
// Module Name: GameLives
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


module GameLives(
    input iRst, iClk,
    input iCheck,
    input wire [9:0] iShapeX,
    input wire [9:0] iShapeY,
    input wire [5:0]iShapeSize,
    input wire [2:0] iColor1, iColor2, iColor3, iColor4,
    input wire [1:0] iSelectSquare,
    output reg [3:0] oLEDs,
    output wire oGameOver
    );
    reg [2:0]rLives;
    
    wire [9:0] CenterX  = iShapeX + (iShapeSize/2);
    wire [9:0] CenterY = iShapeY + (iShapeSize/2);
    reg [2:0] rCurrentColor;
    
    always @(*) begin
        if (CenterX < 320 && CenterY < 240)
            rCurrentColor = iColor1;
        else if (CenterX >= 320 && CenterY < 240)
            rCurrentColor = iColor2;
        else if (CenterX < 320 && CenterY >= 240)
            rCurrentColor = iColor3;
        else
            rCurrentColor = iColor4;
    end 
    
    reg [2:0] rTargetColor;
    always @(*) begin
        case (iSelectSquare)
            1:    rTargetColor = iColor1;
            2:    rTargetColor = iColor2;
            3:    rTargetColor = iColor3;
            default: rTargetColor = iColor4;
        endcase
    end   
    
    always @(posedge iClk) begin
        if (iRst) begin
            rLives <= 3'd4;
        end
        else if (iCheck && (rLives > 0)) begin
            if (rCurrentColor != rTargetColor)
                rLives <= rLives - 1;
        end
    end
    
    always @(*) begin
        case (rLives)
            3'd4:    oLEDs = 4'b1111;
            3'd3:    oLEDs = 4'b0111;
            3'd2:    oLEDs = 4'b0011;
            3'd1:    oLEDs = 4'b0001;
            default: oLEDs = 4'b0000;
        endcase
    end

    assign oGameOver = (rLives == 3'd0);
endmodule
