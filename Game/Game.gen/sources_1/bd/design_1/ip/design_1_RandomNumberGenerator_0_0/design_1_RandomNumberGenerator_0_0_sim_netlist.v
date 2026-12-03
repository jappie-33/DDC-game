// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
// Date        : Thu Dec  3 19:49:21 2026
// Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/kuipe/vivado/DDC-game/Game/Game.gen/sources_1/bd/design_1/ip/design_1_RandomNumberGenerator_0_0/design_1_RandomNumberGenerator_0_0_sim_netlist.v
// Design      : design_1_RandomNumberGenerator_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_RandomNumberGenerator_0_0,RandomNumberGenerator,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "RandomNumberGenerator,Vivado 2025.2.1" *) 
(* NotValidForBitStream *)
module design_1_RandomNumberGenerator_0_0
   (Clk,
    SeedChange,
    seed,
    color1,
    color2,
    color3,
    color4,
    SelectSquare);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 Clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input Clk;
  input SeedChange;
  input [3:0]seed;
  output [2:0]color1;
  output [2:0]color2;
  output [2:0]color3;
  output [2:0]color4;
  output [1:0]SelectSquare;

  wire Clk;
  wire SeedChange;
  wire [1:0]SelectSquare;
  wire [2:0]color1;
  wire [2:0]color2;
  wire [2:0]color3;
  wire [2:0]color4;
  wire [3:0]seed;

  design_1_RandomNumberGenerator_0_0_RandomNumberGenerator inst
       (.Clk(Clk),
        .SeedChange(SeedChange),
        .SelectSquare(SelectSquare),
        .color1(color1),
        .color2(color2),
        .color3(color3),
        .color4(color4),
        .seed(seed));
endmodule

(* ORIG_REF_NAME = "RandomNumberGenerator" *) 
module design_1_RandomNumberGenerator_0_0_RandomNumberGenerator
   (color4,
    color1,
    SelectSquare,
    color2,
    color3,
    SeedChange,
    seed,
    Clk);
  output [2:0]color4;
  output [2:0]color1;
  output [1:0]SelectSquare;
  output [2:0]color2;
  output [2:0]color3;
  input SeedChange;
  input [3:0]seed;
  input Clk;

  wire Clk;
  wire SeedChange;
  wire [1:0]SelectSquare;
  wire [2:0]color1;
  wire [2:0]color2;
  wire [2:0]color3;
  wire [2:0]color4;
  wire [3:0]seed;
  wire [3:0]x;

  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h8AE3)) 
    \SelectSquare[0]_INST_0 
       (.I0(x[3]),
        .I1(x[0]),
        .I2(x[1]),
        .I3(x[2]),
        .O(SelectSquare[0]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h1CCE)) 
    \SelectSquare[1]_INST_0 
       (.I0(x[3]),
        .I1(x[2]),
        .I2(x[1]),
        .I3(x[0]),
        .O(SelectSquare[1]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hBC86)) 
    \color1[0]_INST_0 
       (.I0(x[3]),
        .I1(x[2]),
        .I2(x[0]),
        .I3(x[1]),
        .O(color1[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hCA1E)) 
    \color1[1]_INST_0 
       (.I0(x[3]),
        .I1(x[2]),
        .I2(x[1]),
        .I3(x[0]),
        .O(color1[1]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h678A)) 
    \color1[2]_INST_0 
       (.I0(x[3]),
        .I1(x[1]),
        .I2(x[2]),
        .I3(x[0]),
        .O(color1[2]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hC19B)) 
    \color2[0]_INST_0 
       (.I0(x[3]),
        .I1(x[2]),
        .I2(x[0]),
        .I3(x[1]),
        .O(color2[0]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h19DC)) 
    \color2[1]_INST_0 
       (.I0(x[3]),
        .I1(x[2]),
        .I2(x[0]),
        .I3(x[1]),
        .O(color2[1]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hA1D5)) 
    \color2[2]_INST_0 
       (.I0(x[3]),
        .I1(x[2]),
        .I2(x[1]),
        .I3(x[0]),
        .O(color2[2]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h157C)) 
    \color3[0]_INST_0 
       (.I0(x[3]),
        .I1(x[2]),
        .I2(x[0]),
        .I3(x[1]),
        .O(color3[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h9C71)) 
    \color3[1]_INST_0 
       (.I0(x[3]),
        .I1(x[2]),
        .I2(x[1]),
        .I3(x[0]),
        .O(color3[1]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hD4AA)) 
    \color3[2]_INST_0 
       (.I0(x[3]),
        .I1(x[2]),
        .I2(x[0]),
        .I3(x[1]),
        .O(color3[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h5CE1)) 
    \color4[0]_INST_0 
       (.I0(x[3]),
        .I1(x[2]),
        .I2(x[1]),
        .I3(x[0]),
        .O(color4[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h7239)) 
    \color4[1]_INST_0 
       (.I0(x[3]),
        .I1(x[2]),
        .I2(x[1]),
        .I3(x[0]),
        .O(color4[1]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h459D)) 
    \color4[2]_INST_0 
       (.I0(x[3]),
        .I1(x[2]),
        .I2(x[1]),
        .I3(x[0]),
        .O(color4[2]));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg[0] 
       (.C(Clk),
        .CE(SeedChange),
        .D(seed[0]),
        .Q(x[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg[1] 
       (.C(Clk),
        .CE(SeedChange),
        .D(seed[1]),
        .Q(x[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg[2] 
       (.C(Clk),
        .CE(SeedChange),
        .D(seed[2]),
        .Q(x[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg[3] 
       (.C(Clk),
        .CE(SeedChange),
        .D(seed[3]),
        .Q(x[3]),
        .R(1'b0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
