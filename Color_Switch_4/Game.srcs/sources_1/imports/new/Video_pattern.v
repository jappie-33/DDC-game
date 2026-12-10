
`timescale 1ns / 1ps

module Video_pattern(
    input Clk, Rst, DisplayColor,
    input [9:0] i_CountH, i_CountV,
    input [2:0] Color1, Color2, Color3, Color4,
    input [1:0] SelectSquare,
    output [7:0] oRed, oBlue, oGreen,
    output oActive,
    output newFrame,
    input wire iGameOver
);

    // Controle van het zichtbare beeld
    wire inFrame = (i_CountH < 640 && i_CountV < 480);

    // Vier kwadranten
    wire inSquare1 = (i_CountH < 320 && i_CountV < 240);
    wire inSquare2 = (i_CountH >= 320 && i_CountV < 240);
    wire inSquare3 = (i_CountH < 320 && i_CountV >= 240);
    wire inSquare4 = (i_CountH >= 320 && i_CountV >= 240);

    // Centrale kleurweergave
    wire DisplaySquare =
        (i_CountH >= 270 && i_CountH < 370 &&
         i_CountV >= 20 && i_CountV < 120);

    wire DisplaySquareBorder =
        (i_CountH >= 266 && i_CountH < 374 &&
         i_CountV >= 16 && i_CountV < 124);

    wire FrameCount = (i_CountH == 1 && i_CountV == 1);

    reg [23:0] rgb;
    reg [2:0] TargetColor;

    assign oActive = inFrame;

    assign oRed   = rgb[23:16];
    assign oGreen = rgb[15:8];
    assign oBlue  = rgb[7:0];

    assign newFrame = FrameCount;

    // Kleurnummer omzetten naar RGB
    function [23:0] NumberToRGB(input [2:0] number);
        begin
            case (number)
                0: NumberToRGB = 24'hFF0000;
                1: NumberToRGB = 24'h00FF00;
                2: NumberToRGB = 24'h0000FF;
                3: NumberToRGB = 24'hFFFF00;
                4: NumberToRGB = 24'h00FFFF;
                5: NumberToRGB = 24'hFF00FF;
                6: NumberToRGB = 24'hFF8000;
                default: NumberToRGB = 24'hFFFFFF;
            endcase
        end
    endfunction

    // Bepalen welke kleur centraal getoond wordt
    always @(*) begin
        case (SelectSquare)
            1: TargetColor = Color1;
            2: TargetColor = Color2;
            3: TargetColor = Color3;
            default: TargetColor = Color4;
        endcase
    end

    // RGB-generatie
    always @(posedge Clk) begin

        if (!inFrame) begin
            rgb <= 24'hFF0000;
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

        else begin
            rgb <= 24'h000000;
        end
    end

endmodule
