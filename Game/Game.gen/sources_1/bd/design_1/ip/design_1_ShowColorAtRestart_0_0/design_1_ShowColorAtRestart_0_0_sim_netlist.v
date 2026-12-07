// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
// Date        : Thu Dec  3 19:49:20 2026
// Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/kuipe/vivado/DDC-game/Game/Game.gen/sources_1/bd/design_1/ip/design_1_ShowColorAtRestart_0_0/design_1_ShowColorAtRestart_0_0_sim_netlist.v
// Design      : design_1_ShowColorAtRestart_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_ShowColorAtRestart_0_0,ShowColorAtRestart,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "ShowColorAtRestart,Vivado 2025.2.1" *) 
(* NotValidForBitStream *)
module design_1_ShowColorAtRestart_0_0
   (NewWave,
    Rst,
    Clk,
    NewFrame,
    ShowColor);
  input NewWave;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 Rst RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input Rst;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 Clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Clk, ASSOCIATED_RESET Rst, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input Clk;
  input NewFrame;
  output ShowColor;

  wire Clk;
  wire NewFrame;
  wire NewWave;
  wire Rst;
  wire ShowColor;

  design_1_ShowColorAtRestart_0_0_ShowColorAtRestart inst
       (.Clk(Clk),
        .NewFrame(NewFrame),
        .NewWave(NewWave),
        .Rst(Rst),
        .ShowColor(ShowColor));
endmodule

(* ORIG_REF_NAME = "ShowColorAtRestart" *) 
module design_1_ShowColorAtRestart_0_0_ShowColorAtRestart
   (ShowColor,
    Clk,
    NewFrame,
    NewWave,
    Rst);
  output ShowColor;
  input Clk;
  input NewFrame;
  input NewWave;
  input Rst;

  wire Clk;
  wire NewFrame;
  wire NewWave;
  wire Rst;
  wire ShowColor;
  wire ShowColor_i_1_n_0;
  wire ShowColor_i_2_n_0;
  wire [0:0]counter;
  wire \counter[6]_i_1_n_0 ;
  wire \counter[6]_i_4_n_0 ;
  wire [6:3]counter_reg;
  wire \counter_reg_n_0_[0] ;
  wire \counter_reg_n_0_[1] ;
  wire \counter_reg_n_0_[2] ;
  wire [6:0]p_0_in;

  LUT5 #(
    .INIT(32'hFFFFFFE2)) 
    ShowColor_i_1
       (.I0(ShowColor),
        .I1(NewFrame),
        .I2(ShowColor_i_2_n_0),
        .I3(NewWave),
        .I4(Rst),
        .O(ShowColor_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    ShowColor_i_2
       (.I0(counter_reg[4]),
        .I1(counter_reg[3]),
        .I2(counter_reg[6]),
        .I3(counter_reg[5]),
        .O(ShowColor_i_2_n_0));
  FDRE ShowColor_reg
       (.C(Clk),
        .CE(1'b1),
        .D(ShowColor_i_1_n_0),
        .Q(ShowColor),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \counter[0]_i_1 
       (.I0(\counter_reg_n_0_[0] ),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \counter[1]_i_1 
       (.I0(\counter_reg_n_0_[0] ),
        .I1(\counter_reg_n_0_[1] ),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \counter[2]_i_1 
       (.I0(\counter_reg_n_0_[0] ),
        .I1(\counter_reg_n_0_[1] ),
        .I2(\counter_reg_n_0_[2] ),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \counter[3]_i_1 
       (.I0(\counter_reg_n_0_[1] ),
        .I1(\counter_reg_n_0_[0] ),
        .I2(\counter_reg_n_0_[2] ),
        .I3(counter_reg[3]),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \counter[4]_i_1 
       (.I0(\counter_reg_n_0_[2] ),
        .I1(\counter_reg_n_0_[0] ),
        .I2(\counter_reg_n_0_[1] ),
        .I3(counter_reg[3]),
        .I4(counter_reg[4]),
        .O(p_0_in[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \counter[5]_i_1 
       (.I0(counter_reg[3]),
        .I1(\counter_reg_n_0_[1] ),
        .I2(\counter_reg_n_0_[0] ),
        .I3(\counter_reg_n_0_[2] ),
        .I4(counter_reg[4]),
        .I5(counter_reg[5]),
        .O(p_0_in[5]));
  LUT2 #(
    .INIT(4'hE)) 
    \counter[6]_i_1 
       (.I0(Rst),
        .I1(NewWave),
        .O(\counter[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h2AAAAAAA)) 
    \counter[6]_i_2 
       (.I0(NewFrame),
        .I1(counter_reg[5]),
        .I2(counter_reg[6]),
        .I3(counter_reg[3]),
        .I4(counter_reg[4]),
        .O(counter));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \counter[6]_i_3 
       (.I0(\counter[6]_i_4_n_0 ),
        .I1(counter_reg[5]),
        .I2(counter_reg[6]),
        .O(p_0_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \counter[6]_i_4 
       (.I0(counter_reg[4]),
        .I1(\counter_reg_n_0_[2] ),
        .I2(\counter_reg_n_0_[0] ),
        .I3(\counter_reg_n_0_[1] ),
        .I4(counter_reg[3]),
        .O(\counter[6]_i_4_n_0 ));
  FDRE \counter_reg[0] 
       (.C(Clk),
        .CE(counter),
        .D(p_0_in[0]),
        .Q(\counter_reg_n_0_[0] ),
        .R(\counter[6]_i_1_n_0 ));
  FDRE \counter_reg[1] 
       (.C(Clk),
        .CE(counter),
        .D(p_0_in[1]),
        .Q(\counter_reg_n_0_[1] ),
        .R(\counter[6]_i_1_n_0 ));
  FDRE \counter_reg[2] 
       (.C(Clk),
        .CE(counter),
        .D(p_0_in[2]),
        .Q(\counter_reg_n_0_[2] ),
        .R(\counter[6]_i_1_n_0 ));
  FDRE \counter_reg[3] 
       (.C(Clk),
        .CE(counter),
        .D(p_0_in[3]),
        .Q(counter_reg[3]),
        .R(\counter[6]_i_1_n_0 ));
  FDRE \counter_reg[4] 
       (.C(Clk),
        .CE(counter),
        .D(p_0_in[4]),
        .Q(counter_reg[4]),
        .R(\counter[6]_i_1_n_0 ));
  FDRE \counter_reg[5] 
       (.C(Clk),
        .CE(counter),
        .D(p_0_in[5]),
        .Q(counter_reg[5]),
        .R(\counter[6]_i_1_n_0 ));
  FDRE \counter_reg[6] 
       (.C(Clk),
        .CE(counter),
        .D(p_0_in[6]),
        .Q(counter_reg[6]),
        .R(\counter[6]_i_1_n_0 ));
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
