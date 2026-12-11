`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.12.2026 14:59:07
// Design Name: 
// Module Name: CircleOverlay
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


module CircleOverlay(
    input wire iClk, iRst, iEnable,
    input wire [9:0]iCountH,
    input wire [9:0]iCountV,
    input wire [9:0]iShapeX,
    input wire [9:0]iShapeY,
    input wire [5:0] iShapeSize,
    input wire [7:0]iBlue,
    input wire [7:0]iGreen,
    input wire [7:0]iRed,
    output reg [7:0]oBlue,
    output reg [7:0]oGreen,
    output reg [7:0]oRed
    );
    wire [10:0] diffX;
    wire [10:0] diffY;
    wire [21:0] SignalH;
    wire [21:0] SignalV;
    reg [9:0] CountH_Delayed;
    reg [9:0] CountV_Delayed;
    reg [9:0] ShapeX_Delayed;
    reg [9:0] ShapeY_Delayed;
    reg [5:0] ShapeSize_Delayed;
    wire [22:0] SignalSum;

    assign SignalSum = {1'b0, SignalH} + {1'b0, SignalV};
    
    
    always @(posedge iClk) begin
    if (iRst) begin
    CountH_Delayed <= 10'd0;
    CountV_Delayed <= 10'd0;
    ShapeX_Delayed <= 10'd0;
    ShapeY_Delayed <= 10'd0;
    ShapeSize_Delayed <= 6'd0;
end
else begin
    CountH_Delayed <= iCountH;
    CountV_Delayed <= iCountV;
    ShapeX_Delayed <= iShapeX;
    ShapeY_Delayed <= iShapeY;
    ShapeSize_Delayed <= iShapeSize;
end
end
    
    assign diffX = (CountH_Delayed >= (ShapeX_Delayed + ShapeSize_Delayed/2))? (CountH_Delayed - (ShapeX_Delayed + ShapeSize_Delayed/2)): ((ShapeX_Delayed + ShapeSize_Delayed/2) - CountH_Delayed);
    assign diffY = (CountV_Delayed >= (ShapeY_Delayed + ShapeSize_Delayed/2))? (CountV_Delayed - (ShapeY_Delayed + ShapeSize_Delayed/2)): ((ShapeY_Delayed + ShapeSize_Delayed/2) - CountV_Delayed);
    assign SignalH = diffX * diffX;
    assign SignalV = diffY * diffY;
    always @(*) begin
        if(iEnable && (SignalSum <= (ShapeSize_Delayed/2) * (ShapeSize_Delayed/2))) begin
            oRed   = 8'd0;
            oGreen = 8'd0;
            oBlue  = 8'd0;
        end
        else begin
            oRed   = iRed;
            oGreen = iGreen;
            oBlue  = iBlue;
        end
    end
    
endmodule
