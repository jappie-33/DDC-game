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
input iClk,iRst,
input[9:0] i_CountH,i_CountV,
output [7:0] oRed,oBlue,oGreen,
output oActive
);


// Beginsherm opbouwen via waardes met een 1 waarde in bepaalde gebieden van het sherm
// Verklaring waarom wire en niet assign => als je assign automatich een 1 bit wire => kan voor problemen zorgen bij een meerdere bit wire
wire inFrame = (i_CountH<640 && i_CountV<480); // zorgt dat je in het effectieve sherm zit en niet in de buffer
wire inGrass =(i_CountH <10'd170 || i_CountH>10'd470); // Je zit in het  gras gedeelte van je sherm
wire inRoad = (i_CountH> 10'd170 && i_CountH<10'd470); // je bevindt je op het rijbaan gebied
wire inBerm = (i_CountH == 10'd170 || i_CountH==10'd470); // kleine betonnen overgang tussen weg en berm
wire inTitleOuter = (i_CountH >= 10'd120 && i_CountH <= 10'd520 && i_CountV >= 10'd40  && i_CountV <= 10'd130); // buitenste kader van Title vak
wire inTitleInner = (i_CountH >= 10'd124 && i_CountH <= 10'd516 && i_CountV >= 10'd44  && i_CountV <= 10'd126); // binne Kader van het tittle vak
wire inTitleBorder = inTitleOuter && !inTitleInner; // controleer als je in de border bevindt
wire inLine1 = (i_CountH >= 10'd268 && i_CountH <= 10'd271);
wire inLine2 = (i_CountH >= 10'd369 && i_CountH <= 10'd372);
wire isDashed = i_CountV[5]; // geeft een dashed effect dit is hoog als de 5 de bit hoog is => 32 bit geel dan 32 pixels asfalt
wire inYellowLines = (inLine1 || inLine2) && isDashed;
reg [23:0] rgb;
// Verilog werkt als meerdere statements True met een prioriteiten systeem => als meer vanboven => meer prioritair
assign oActive = inFrame; // <-- DIT ONTBRAK NOG!
always @(*)
begin
if (!inFrame) begin // als je buiten border stuur een "zwart sherm"
rgb = 24'h000000;
end
else if (inTitleBorder) begin
 rgb = 24'hFFD700;
end
else if (inTitleInner) begin
 rgb = 24'h101830;
 end
// basis van het beginsherm => weg gras lijnen ...
else if (inYellowLines) begin
rgb = 24'hFFFF00; 
end
else if (inGrass) begin
rgb = 24'h1B4332;
end
else if( inRoad) begin
rgb = 24'h333333;
end
else if (inBerm) begin
rgb = 24'hA0A0A0;
end
else begin
rgb = 24'h000000; 
end
end


assign oRed   = rgb[23:16];
assign oGreen = rgb[15:8];
assign oBlue  = rgb[7:0];
endmodule
