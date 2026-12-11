`timescale 1ns / 1ps

module GameLives(
    input iRst, iResetLives, iClk,
    input iCheck, iGameActive,
    input wire [9:0] iShapeX,
    input wire [9:0] iShapeY,
    input wire [5:0]iShapeSize,
    input wire [3:0] iColor1, iColor2, iColor3, iColor4, iColor5, iColor6, iColor7, iColor8, iColor9,
    input wire [3:0] iSelectSquare,
    output reg [3:0] oLEDs,
    output wire oGameOver
    );
    reg [2:0]rLives;
    
    wire [9:0] CenterX  = iShapeX + (iShapeSize/2);
    wire [9:0] CenterY = iShapeY + (iShapeSize/2);
    reg [3:0] rCurrentColor;
    
    always @(*) begin
        if (CenterX < 213 && CenterY < 160)
            rCurrentColor = iColor1;
        else if (CenterX >= 213 && CenterX < 427 && CenterY < 160)
            rCurrentColor = iColor2;
        else if (CenterX >= 427 && CenterY < 160)
            rCurrentColor = iColor3;
        else if (CenterX < 213 && CenterY >= 160 && CenterY < 320)
            rCurrentColor = iColor4;
        else if (CenterX >= 213 && CenterX < 427 && CenterY >= 160 && CenterY < 320)
            rCurrentColor = iColor5;
        else if (CenterX >= 427 && CenterY >= 160 && CenterY < 320)
            rCurrentColor = iColor6;
        else if (CenterX < 213 && CenterY >= 320)
            rCurrentColor = iColor7;
        else if (CenterX >= 213 && CenterX < 427 && CenterY >= 320)
            rCurrentColor = iColor8;
        else
            rCurrentColor = iColor9;
    end 
    
    reg [3:0] rTargetColor;
    always @(*) begin
        case (iSelectSquare)
            1:    rTargetColor = iColor1;
            2:    rTargetColor = iColor2;
            3:    rTargetColor = iColor3;
            4:    rTargetColor = iColor4;
            5:    rTargetColor = iColor5;
            6:    rTargetColor = iColor6;
            7:    rTargetColor = iColor7;
            8:    rTargetColor = iColor8;
            default: rTargetColor = iColor9;
        endcase
    end   
    
    always @(posedge iClk) begin
        if (iRst || iResetLives) begin
            rLives <= 3'd4;
        end
        else if (iGameActive && iCheck && (rLives > 0)) begin
            if (rCurrentColor != rTargetColor)
                rLives <= rLives - 1;
        end
    end
    
    always @(*) begin
        case (rLives)
            4:    oLEDs = 4'b1111;
            3:    oLEDs = 4'b0111;
            2:    oLEDs = 4'b0011;
            1:    oLEDs = 4'b0001;
            default: oLEDs = 4'b0000;
        endcase
    end

    assign oGameOver = (rLives == 3'd0);
endmodule