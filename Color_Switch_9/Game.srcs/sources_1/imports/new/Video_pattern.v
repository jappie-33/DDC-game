`timescale 1ns / 1ps

module Video_pattern(
    input Clk, Rst, DisplayColor, iGameOver,
    input [9:0] i_CountH, i_CountV,
    input [3:0] Color1, Color2, Color3, Color4, Color5, Color6, Color7, Color8, Color9,
    input [3:0] SelectSquare,
    output [7:0] oRed, oBlue, oGreen,
    output oActive,
    output newFrame
);

    // Controle van het zichtbare beeld
    wire inFrame = (i_CountH < 640 && i_CountV < 480);

    wire inSquare1 = (i_CountH < 213 && i_CountV < 160);
    wire inSquare2 = (i_CountH >= 213 && i_CountH < 427 && i_CountV < 160);
    wire inSquare3 = (i_CountH >= 427 && i_CountV < 160);
    wire inSquare4 = (i_CountH < 213 && i_CountV >= 160 && i_CountV < 320);
    wire inSquare5 = (i_CountH >= 213 && i_CountH < 427 && i_CountV >= 160 && i_CountV < 320);
    wire inSquare6 = (i_CountH >= 427 && i_CountV >= 160 && i_CountV < 320);
    wire inSquare7 = (i_CountH < 213 && i_CountV >= 320);
    wire inSquare8 = (i_CountH >= 213 && i_CountH < 427 && i_CountV >= 320);
    wire inSquare9 = (i_CountH >= 427 && i_CountV >= 320);

    // Centrale kleurweergave
    wire DisplaySquare =
        (i_CountH >= 270 && i_CountH < 370 &&
         i_CountV >= 20 && i_CountV < 120);

    wire DisplaySquareBorder =
        (i_CountH >= 266 && i_CountH < 374 &&
         i_CountV >= 16 && i_CountV < 124);

    wire FrameCount = (i_CountH == 1 && i_CountV == 1);

    reg [23:0] rgb;
    reg [3:0] TargetColor;

    assign oActive = inFrame;

    assign oRed   = rgb[23:16];
    assign oGreen = rgb[15:8];
    assign oBlue  = rgb[7:0];

    assign newFrame = FrameCount;

    // Kleurnummer omzetten naar RGB
    function [23:0] NumberToRGB(input [3:0] number);
        begin
            case (number)
                0:  NumberToRGB = 24'hFF0000;
                1:  NumberToRGB = 24'h00FF00;
                2:  NumberToRGB = 24'h0000FF;
                3:  NumberToRGB = 24'hFFFF00;
                4:  NumberToRGB = 24'h00FFFF;
                5:  NumberToRGB = 24'hFF00FF;
                6:  NumberToRGB = 24'hFF8000;
                7:  NumberToRGB = 24'hFFFFFF;
                8:  NumberToRGB = 24'h8000FF;
                9:  NumberToRGB = 24'h008000;
                10: NumberToRGB = 24'h800000;
                11: NumberToRGB = 24'h000080;
                12: NumberToRGB = 24'h808000;
                13: NumberToRGB = 24'h008080;
                14: NumberToRGB = 24'hFF8080;
                default: NumberToRGB = 24'h80FF80;
            endcase
        end
    endfunction

    // Bepalen welke kleur centraal getoond wordt
    always @(*) begin
        case (SelectSquare)
            1: TargetColor = Color1;
            2: TargetColor = Color2;
            3: TargetColor = Color3;
            4: TargetColor = Color4;
            5: TargetColor = Color5;
            6: TargetColor = Color6;
            7: TargetColor = Color7;
            8: TargetColor = Color8;
            default: TargetColor = Color9;
        endcase
    end

    // RGB-generatie
    always @(posedge Clk) begin

        if (!inFrame) begin
            rgb <= 24'h000000;
        end

        else if (iGameOver) begin
            rgb <= 24'hFF0000;
        end

        else if (DisplayColor && DisplaySquare) begin
            rgb <= NumberToRGB(TargetColor);
        end

        else if (DisplayColor && DisplaySquareBorder) begin
            rgb <= 24'h000000;
        end

        else if (inSquare1) begin
            rgb <= NumberToRGB(Color1);
        end

        else if (inSquare2) begin
            rgb <= NumberToRGB(Color2);
        end

        else if (inSquare3) begin
            rgb <= NumberToRGB(Color3);
        end

        else if (inSquare4) begin
            rgb <= NumberToRGB(Color4);
        end

        else if (inSquare5) begin
            rgb <= NumberToRGB(Color5);
        end

        else if (inSquare6) begin
            rgb <= NumberToRGB(Color6);
        end

        else if (inSquare7) begin
            rgb <= NumberToRGB(Color7);
        end

        else if (inSquare8) begin
            rgb <= NumberToRGB(Color8);
        end

        else if (inSquare9) begin
            rgb <= NumberToRGB(Color9);
        end

        else begin
            rgb <= 24'h000000;
        end
    end

endmodule