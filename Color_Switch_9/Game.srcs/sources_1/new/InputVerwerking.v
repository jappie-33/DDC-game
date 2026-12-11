`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 18:25:38
// Design Name: 
// Module Name: InputVerwerking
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


module InputVerwerking(
input  wire Clk,
    input  wire Rst,
    input  wire SW1,
    input  wire PU,
    input  wire PD,
    input  wire PL,
    input  wire PR,
    output wire oRst,
    output wire oStartReset,
    output wire oPU,
    output wire oPD,
    output wire oPL,
    output wire oPR
    );
wire Sw1Debounced;
    debounce_switch db_rst (.i_Clk(Clk), .i_Switch(Rst), .o_Switch(oRst));
    debounce_switch db_sw1 (.i_Clk(Clk), .i_Switch(SW1), .o_Switch(Sw1Debounced));
    debounce_switch db_pu  (.i_Clk(Clk), .i_Switch(PU),  .o_Switch(oPU));
    debounce_switch db_pd  (.i_Clk(Clk), .i_Switch(PD),  .o_Switch(oPD));
    debounce_switch db_pl  (.i_Clk(Clk), .i_Switch(PL),  .o_Switch(oPL));
    debounce_switch db_pr  (.i_Clk(Clk), .i_Switch(PR),  .o_Switch(oPR));
    SwitchToButton u_sw1_to_btn (.Switch(Sw1Debounced),.Clk(Clk),.Rst(iRst),.Button(oStartReset));
endmodule
