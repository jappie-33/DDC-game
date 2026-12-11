`timescale 1ns / 1ps

module Video_pattern(
    input Clk, Rst, DisplayColor,
    input [1:0] iState,
    input [9:0] i_CountH, i_CountV,
    input [3:0] Color1, Color2, Color3, Color4, Color5, Color6, Color7, Color8, Color9,
    input [3:0] SelectSquare,
    output [7:0] oRed, oBlue, oGreen,
    output oActive,
    output newFrame
);
    localparam [4:0] CH_SPACE = 0, // Characters defenieren waar ze staan in de .mem file
                     CH_1 = 1,
                     CH_A = 2,
                     CH_C = 3,
                     CH_E = 4,
                     CH_F = 5,
                     CH_G = 6,
                     CH_H = 7,
                     CH_I = 8,
                     CH_L = 9,
                     CH_M = 10,
                     CH_O = 11,
                     CH_P = 12,
                     CH_R = 13,
                     CH_S = 14,
                     CH_T = 15,
                     CH_W = 16,
                     CH_V = 17;
    localparam [1:0] STATE_GAMEOVER = 0,
                     STATE_START    = 1,
                     STATE_PLAY     = 2;
    // Maakt een array van 8 kolomen en 136 rijen en leest deze uit lijn per lijn vb. start_font[0] = 00000000 (eerste rij van space)
    reg [7:0] start_font [0:143]; 
    initial begin
        $readmemb("start_font.mem", start_font); 
    end
    // Sherm opdelen in vakken voor de vershilende shermen 
    wire inFrame = (i_CountH < 640 && i_CountV < 480); // checken als je wel in zichbare range van sherm zit
    wire inSquare1 = (i_CountH < 213 && i_CountV < 160); // Sherm opdelen in 9 vakken
    wire inSquare2 = (i_CountH >= 213 && i_CountH < 427 && i_CountV < 160);
    wire inSquare3 = (i_CountH >= 427 && i_CountV < 160);
    wire inSquare4 = (i_CountH < 213 && i_CountV >= 160 && i_CountV < 320);
    wire inSquare5 = (i_CountH >= 213 && i_CountH < 427 && i_CountV >= 160 && i_CountV < 320);
    wire inSquare6 = (i_CountH >= 427 && i_CountV >= 160 && i_CountV < 320);
    wire inSquare7 = (i_CountH < 213 && i_CountV >= 320);
    wire inSquare8 = (i_CountH >= 213 && i_CountH < 427 && i_CountV >= 320);
    wire inSquare9 = (i_CountH >= 427 && i_CountV >= 320);
    wire in_line1 = (i_CountH >= 96)  && (i_CountH < 544) && (i_CountV >= 96)  && (i_CountV < 160); // gebruikt voor tekst op startsherm en gameover
    wire in_line2 = (i_CountH >= 80)  && (i_CountH < 560) && (i_CountV >= 192) && (i_CountV < 224);  // gebruikt voor tekst op startsherm en gameover
    wire in_line3 = (i_CountH >= 112) && (i_CountH < 528) && (i_CountV >= 330) && (i_CountV < 346);  // gebruikt voor tekst op startsherm en gameover
    wire in_line1_go = (i_CountH >= 32) && (i_CountH < 608) && (i_CountV >= 96) && (i_CountV < 160); // ook line1 maar verlengt met 2 karakters voor Game over
    wire DisplaySquare =(i_CountH >= 270 && (i_CountH < 370) && (i_CountV >= 20) && (i_CountV < 120)); // kleur display vzk
    wire DisplaySquareBorder =((i_CountH >= 266) && (i_CountH < 374) &&(i_CountV >= 16) && (i_CountV < 124)); // border rond kleur display
    wire FrameCount = (i_CountH == 1 && i_CountV == 1); // gebruikt voor tellen van frames
    wire [9:0] rx1 = i_CountH - 96,  ry1 = i_CountV - 96; // zet het begin coordinaat van het eerste textvak relatief op (0,0)
    wire [9:0] rx2 = i_CountH - 80,  ry2 = i_CountV - 192; // zelfde voor tekstvak 2
    wire [9:0] rx3 = i_CountH - 112, ry3 = i_CountV - 330; // zelfde voor tekstvak 3
    wire [9:0] rx1_go = i_CountH - 32; // geen ry1_go want zelfde hoogte als als gewone ry1
    // Variable nodig voor vetalen van kleur en karakter van .
    reg [23:0] rgb;
    reg [3:0] TargetColor;
    reg [4:0]  c1, c2, c3,c1_go;
    reg [23:0] color1_char, color2_char;
    // VAriable assignen
    assign oActive = inFrame;
    assign oRed   = rgb[23:16];
    assign oGreen = rgb[15:8];
    assign oBlue  = rgb[7:0];
    assign newFrame = FrameCount;
    // Blink counter initieren voor flikerende tekst
    wire blink_on;
    BlinkCounter #(.LIM(90)) blink_timer (.Clk(Clk), .Rst(Rst), .newFrame(FrameCount), .OnOrOff(blink_on));
    // Numbers vertalen naar kleuren voor elk vak en ook voor juiste kleur in display vak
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
    //
    always @(*) begin
        // Regel 1: WELCOME 
        if      (rx1 < 64)  begin c1 = CH_W; color1_char = 24'hFF2E2E; end // Rode w 1 tussen pixel 0 en 63 van rx1
        else if (rx1 < 128) begin c1 = CH_E; color1_char = 24'hFF8C00; end // Oranje e tussen pixel 64 en 127
        else if (rx1 < 192) begin c1 = CH_L; color1_char = 24'hFFE600; end // Geel
        else if (rx1 < 256) begin c1 = CH_C; color1_char = 24'h2BFF4D; end // Groen
        else if (rx1 < 320) begin c1 = CH_O; color1_char = 24'h00F0FF; end // Cyaan
        else if (rx1 < 384) begin c1 = CH_M; color1_char = 24'h4D79FF; end // Blauw
        else if (rx1 < 448) begin c1 = CH_E; color1_char = 24'hFF4DFF; end // Magenta
        else begin c1 = CH_SPACE; color1_char = 24'hFFFFFF; end
        // Regel 2: TO COLOR SELECT 
        if      (rx2 < 32)  begin c2 = CH_T; color2_char = 24'h00F0FF; end // Cyaan
        else if (rx2 < 64)  begin c2 = CH_O; color2_char = 24'hFF4DB8; end // Roze
        else if (rx2 < 96)  begin c2 = CH_SPACE; color2_char = 24'hFFFFFF; end
        else if (rx2 < 128) begin c2 = CH_C; color2_char = 24'hFF2E2E; end // Rood
        else if (rx2 < 160) begin c2 = CH_O; color2_char = 24'hFF8C00; end // Oranje
        else if (rx2 < 192) begin c2 = CH_L; color2_char = 24'hFFE600; end // Geel
        else if (rx2 < 224) begin c2 = CH_O; color2_char = 24'h2BFF4D; end // Groen
        else if (rx2 < 256) begin c2 = CH_R; color2_char = 24'h00F0FF; end // Cyaan
        else if (rx2 < 288) begin c2 = CH_SPACE; color2_char = 24'hFFFFFF; end
        else if (rx2 < 320) begin c2 = CH_S; color2_char = 24'h4D79FF; end // Blauw
        else if (rx2 < 352) begin c2 = CH_E; color2_char = 24'hFF4DFF; end // Magenta
        else if (rx2 < 384) begin c2 = CH_L; color2_char = 24'hFF2E2E; end // Rood
        else if (rx2 < 416) begin c2 = CH_E; color2_char = 24'hFFE600; end // Geel
        else if (rx2 < 448) begin c2 = CH_C; color2_char = 24'h2BFF4D; end // Groen
        else if (rx2 < 480) begin c2 = CH_T; color2_char = 24'h00F0FF; end // Cyaan
        else  begin c2 = CH_SPACE; color2_char = 24'hFFFFFF; end
        // Regel 3: FLIP SW1 TO START THE GAME
        if(rx3 < 16)  c3 = CH_F;
        else if (rx3 < 32)  c3 = CH_L;
        else if (rx3 < 48)  c3 = CH_I;
        else if (rx3 < 64)  c3 = CH_P;
        else if (rx3 < 80)  c3 = CH_SPACE;
        else if (rx3 < 96)  c3 = CH_S;
        else if (rx3 < 112) c3 = CH_W;
        else if (rx3 < 128) c3 = CH_1;
        else if (rx3 < 144) c3 = CH_SPACE;
        else if (rx3 < 160) c3 = CH_T;
        else if (rx3 < 176) c3 = CH_O;
        else if (rx3 < 192) c3 = CH_SPACE;
        else if (rx3 < 208) c3 = CH_S;
        else if (rx3 < 224) c3 = CH_T;
        else if (rx3 < 240) c3 = CH_A;
        else if (rx3 < 256) c3 = CH_R;
        else if (rx3 < 272) c3 = CH_T;
        else if (rx3 < 288) c3 = CH_SPACE;
        else if (rx3 < 304) c3 = CH_T;
        else if (rx3 < 320) c3 = CH_H;
        else if (rx3 < 336) c3 = CH_E;
        else if (rx3 < 352) c3 = CH_SPACE;
        else if (rx3 < 368) c3 = CH_G;
        else if (rx3 < 384) c3 = CH_A;
        else if (rx3 < 400) c3 = CH_M;
        else if (rx3 < 416) c3 = CH_E;
        else c3 = CH_SPACE;
        // Game over ook op lijn 1
        if (rx1_go < 64)  c1_go = CH_G;
        else if (rx1_go < 128) c1_go = CH_A;
        else if (rx1_go < 192) c1_go = CH_M;
        else if (rx1_go < 256) c1_go = CH_E;
        else if (rx1_go < 320) c1_go = CH_SPACE;
        else if (rx1_go < 384) c1_go = CH_O;
        else if (rx1_go < 448) c1_go = CH_V;
        else if (rx1_go < 512) c1_go = CH_E;
        else if (rx1_go < 576) c1_go = CH_R;
        else  c1_go = CH_SPACE;
    end   
    //
    reg [4:0] active_char;
    reg [2:0] active_col;   
    reg [2:0] active_row;   
    always @(*) begin
        if (in_line1 && iState == STATE_START) begin active_char = c1; active_col  = rx1 / 8; active_row  = ry1 / 8; end
        else if (in_line2) begin active_char = c2; active_col  = rx2 / 4;  active_row  = ry2 / 4; end
        else if (iState == STATE_GAMEOVER && in_line1_go) begin active_char = c1_go; active_col = rx1_go / 8; active_row = ry1 / 8; end
        else begin active_char = c3; active_col  = rx3 / 2; active_row  = ry3 / 2; end
    end
    wire [7:0] font_row   = start_font[(active_char * 8) + active_row]; // Zorgt dat je voor een bepaalde character op de jusite kolom uitleest
    wire text_pixel = font_row[7 - active_col]; //omdat de links bit de hoogste binaire waarde is moeten we deze flippen
    // Effectieve sherm opbouwen
    always @(posedge Clk) begin
        if (!inFrame) begin
                rgb <= 24'h000000;
        end
//Als wel in sherm
        else begin
            case(iState)
                STATE_START:begin
                    if (in_line1 && text_pixel)
                        rgb <= color1_char;
                    else if (in_line2 && text_pixel)
                        rgb <= color2_char;
                    else if (in_line3 && text_pixel && blink_on)
                        rgb <= 24'hFFE600; // gele leters
                    else
                        rgb <= 24'h0D1126; // donker blauw als geen text
                end
                STATE_GAMEOVER: begin
                    // nog niet af ook nog GameOver text in het rood.
                    if (in_line1_go && text_pixel)
                        rgb <= 24'hFF2E2E; // rode GAME OVER  
                    else if (in_line3 && text_pixel && blink_on)
                        rgb <= 24'hFFE600; // gele leters
                    else
                        rgb <= 24'h0D1126; // donker blauw als geen text
                end
                STATE_PLAY: begin
                    if (DisplayColor && DisplaySquare) begin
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
                default: begin
                    rgb <= 24'h000000;
                end
            endcase 
        end 
    end

endmodule