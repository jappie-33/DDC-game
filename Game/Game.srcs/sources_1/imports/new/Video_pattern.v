`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.10.2026 12:19:46
// Design Name: 
// Module Name: Video_pattern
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

module Video_pattern(
input Clk,Rst,DisplayColor,
input[9:0] i_CountH,i_CountV,
input [2:0] Color1,Color2,Color3,Color4,
input [1:0] SelectSquare, State,
output [7:0] oRed,oBlue,oGreen,
output [1:0] lives,
output oActive,
output newFrame
);
// Hulpsignale defenieren
wire inFrame = (i_CountH<640 && i_CountV<480); // zorgt dat je in het effectieve sherm zit en niet in de buffer
wire inSquare1 =(i_CountH <=10'd320 && i_CountV<= 10'd240); // Vakje links boven
wire inSquare2 = (i_CountH> 10'd320 && i_CountV<=10'd240); // Vakje rechts boven
wire inSquare3 = (i_CountH< 10'd320 && i_CountV>10'd240); // Vakje Links onder
wire inSquare4 = (i_CountH>10'd320 && i_CountV>10'd240); // vakje rechts onder
wire DisplaySquare = (i_CountH >= 10'd270 && i_CountH < 10'd370 && i_CountV >= 10'd20 && i_CountV < 10'd120); 
wire DisplaySquareBorder = (i_CountH >= 10'd266 && i_CountH < 10'd374 && i_CountV >= 10'd16 && i_CountV < 10'd124);
wire FrameCount = (i_CountH == 1 && i_CountV == 1); // is 1 x per frame hoog ==> gebruikt voor tellen van frames
reg [23:0] rgb;
reg [2:0] TargetColor;
// Assignem van variable
assign oActive = inFrame; 
// rgb waarde omzetten naar oRed,oGreen en oBlue
assign oRed   = rgb[23:16];
assign oGreen = rgb[15:8];
assign oBlue  = rgb[7:0];
// Frame count linken aan output newFrame
assign newFrame = FrameCount;
function [23:0] NumberToRGB (input [2:0] number); // funcite die nummers van RandomNumberGenerator omzet naar een rgb code waarmee we het sherm kunnen aansturren
if (number == 0) NumberToRGB = 24'hFF0000; // Rood
else if (number == 1) NumberToRGB = 24'h00FF00; // Groen
else if (number == 2) NumberToRGB = 24'h0000FF; // Blauw
else if (number == 3) NumberToRGB = 24'hFFFF00; // Geel
else if (number == 4) NumberToRGB = 24'h00FFFF; // Cyaan 
else if (number == 5) NumberToRGB = 24'hFF00FF; // Magenta 
else if (number == 6) NumberToRGB = 24'hFF8000; // Oranje
else NumberToRGB = 24'hFFFFFF; // Wit 
endfunction
always @(*)
begin
if (SelectSquare == 1) TargetColor = Color1;
else if (SelectSquare == 2) TargetColor = Color2;
else if (SelectSquare == 3) TargetColor = Color3;
else TargetColor = Color4;
end
always @(posedge Clk)

begin
    if (inFrame)begin
        if (State == 1) begin
            rgb = 24'h000000;
        end
        else if (State == 2 ) begin
            if (DisplayColor) begin
                if (DisplaySquare) rgb = NumberToRGB(TargetColor);
                else if (DisplaySquareBorder) rgb = 24'h000000;
                else if (inSquare1) rgb=NumberToRGB(Color1);
                else if (inSquare2) rgb=NumberToRGB(Color2);
                else if (inSquare3) rgb=NumberToRGB(Color3);
                else if (inSquare4) rgb=NumberToRGB(Color4);
             end
                else begin
                    if (inSquare1) rgb=NumberToRGB(Color1);
                    if (inSquare2) rgb=NumberToRGB(Color2);
                    if (inSquare3) rgb=NumberToRGB(Color3);
                    if (inSquare4) rgb=NumberToRGB(Color4);
                end
        end
        else if ( State == 0) begin
            rgb = 24'h000000;
        end
    end
    
    else rgb=24'h000000; // buiten het frame is zowel oRed,oGreen en oBlue =0
end
endmodule
