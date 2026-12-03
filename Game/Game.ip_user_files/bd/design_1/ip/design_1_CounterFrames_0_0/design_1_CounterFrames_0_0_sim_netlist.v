// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
// Date        : Thu Dec  3 18:11:13 2026
// Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/kuipe/vivado/DDC-game/Game/Game.gen/sources_1/bd/design_1/ip/design_1_CounterFrames_0_0/design_1_CounterFrames_0_0_sim_netlist.v
// Design      : design_1_CounterFrames_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_CounterFrames_0_0,CounterFrames,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "CounterFrames,Vivado 2025.2.1" *) 
(* NotValidForBitStream *)
module design_1_CounterFrames_0_0
   (newFrame,
    Clk,
    Rst,
    XFramesPast);
  input newFrame;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 Clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Clk, ASSOCIATED_RESET Rst, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input Clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 Rst RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input Rst;
  output XFramesPast;

  wire Clk;
  wire Rst;
  wire XFramesPast;
  wire newFrame;

  design_1_CounterFrames_0_0_CounterFrames inst
       (.Clk(Clk),
        .Rst(Rst),
        .XFramesPast(XFramesPast),
        .newFrame(newFrame));
endmodule

(* ORIG_REF_NAME = "CounterFrames" *) 
module design_1_CounterFrames_0_0_CounterFrames
   (XFramesPast,
    Rst,
    newFrame,
    Clk);
  output XFramesPast;
  input Rst;
  input newFrame;
  input Clk;

  wire Clk;
  wire Rst;
  wire XFramesPast;
  wire XFramesPast_INST_0_i_1_n_0;
  wire [8:0]counter;
  wire \counter[4]_i_2_n_0 ;
  wire \counter[5]_i_2_n_0 ;
  wire \counter[8]_i_2_n_0 ;
  wire \counter_reg_n_0_[0] ;
  wire \counter_reg_n_0_[1] ;
  wire \counter_reg_n_0_[2] ;
  wire \counter_reg_n_0_[3] ;
  wire \counter_reg_n_0_[4] ;
  wire \counter_reg_n_0_[5] ;
  wire \counter_reg_n_0_[6] ;
  wire \counter_reg_n_0_[7] ;
  wire \counter_reg_n_0_[8] ;
  wire newFrame;

  LUT6 #(
    .INIT(64'h0000000080000000)) 
    XFramesPast_INST_0
       (.I0(newFrame),
        .I1(\counter_reg_n_0_[3] ),
        .I2(\counter_reg_n_0_[0] ),
        .I3(\counter_reg_n_0_[1] ),
        .I4(\counter_reg_n_0_[5] ),
        .I5(XFramesPast_INST_0_i_1_n_0),
        .O(XFramesPast));
  LUT5 #(
    .INIT(32'hFFFFFFEF)) 
    XFramesPast_INST_0_i_1
       (.I0(\counter_reg_n_0_[2] ),
        .I1(\counter_reg_n_0_[7] ),
        .I2(\counter_reg_n_0_[8] ),
        .I3(\counter_reg_n_0_[6] ),
        .I4(\counter_reg_n_0_[4] ),
        .O(XFramesPast_INST_0_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \counter[0]_i_1 
       (.I0(\counter_reg_n_0_[0] ),
        .O(counter[0]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \counter[1]_i_1 
       (.I0(\counter_reg_n_0_[1] ),
        .I1(\counter_reg_n_0_[0] ),
        .O(counter[1]));
  LUT6 #(
    .INIT(64'h00F7FF00FF00FF00)) 
    \counter[2]_i_1 
       (.I0(\counter_reg_n_0_[3] ),
        .I1(\counter_reg_n_0_[5] ),
        .I2(XFramesPast_INST_0_i_1_n_0),
        .I3(\counter_reg_n_0_[2] ),
        .I4(\counter_reg_n_0_[0] ),
        .I5(\counter_reg_n_0_[1] ),
        .O(counter[2]));
  LUT6 #(
    .INIT(64'h0FD0F0F0F0F0F0F0)) 
    \counter[3]_i_1 
       (.I0(\counter_reg_n_0_[5] ),
        .I1(XFramesPast_INST_0_i_1_n_0),
        .I2(\counter_reg_n_0_[3] ),
        .I3(\counter_reg_n_0_[2] ),
        .I4(\counter_reg_n_0_[1] ),
        .I5(\counter_reg_n_0_[0] ),
        .O(counter[3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hF0F00DD0)) 
    \counter[4]_i_1 
       (.I0(\counter_reg_n_0_[5] ),
        .I1(XFramesPast_INST_0_i_1_n_0),
        .I2(\counter_reg_n_0_[4] ),
        .I3(\counter_reg_n_0_[2] ),
        .I4(\counter[4]_i_2_n_0 ),
        .O(counter[4]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \counter[4]_i_2 
       (.I0(\counter_reg_n_0_[1] ),
        .I1(\counter_reg_n_0_[0] ),
        .I2(\counter_reg_n_0_[3] ),
        .O(\counter[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h38CCCCCCCCCCCCCC)) 
    \counter[5]_i_1 
       (.I0(XFramesPast_INST_0_i_1_n_0),
        .I1(\counter_reg_n_0_[5] ),
        .I2(\counter[5]_i_2_n_0 ),
        .I3(\counter_reg_n_0_[3] ),
        .I4(\counter_reg_n_0_[0] ),
        .I5(\counter_reg_n_0_[1] ),
        .O(counter[5]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \counter[5]_i_2 
       (.I0(\counter_reg_n_0_[2] ),
        .I1(\counter_reg_n_0_[4] ),
        .O(\counter[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hAA6A)) 
    \counter[6]_i_1 
       (.I0(\counter_reg_n_0_[6] ),
        .I1(\counter_reg_n_0_[4] ),
        .I2(\counter_reg_n_0_[2] ),
        .I3(\counter[8]_i_2_n_0 ),
        .O(counter[6]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hAAAA6AAA)) 
    \counter[7]_i_1 
       (.I0(\counter_reg_n_0_[7] ),
        .I1(\counter_reg_n_0_[6] ),
        .I2(\counter_reg_n_0_[2] ),
        .I3(\counter_reg_n_0_[4] ),
        .I4(\counter[8]_i_2_n_0 ),
        .O(counter[7]));
  LUT6 #(
    .INIT(64'hAAAAAAAA6AAAAAA8)) 
    \counter[8]_i_1 
       (.I0(\counter_reg_n_0_[8] ),
        .I1(\counter_reg_n_0_[2] ),
        .I2(\counter_reg_n_0_[4] ),
        .I3(\counter_reg_n_0_[6] ),
        .I4(\counter_reg_n_0_[7] ),
        .I5(\counter[8]_i_2_n_0 ),
        .O(counter[8]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \counter[8]_i_2 
       (.I0(\counter_reg_n_0_[3] ),
        .I1(\counter_reg_n_0_[0] ),
        .I2(\counter_reg_n_0_[1] ),
        .I3(\counter_reg_n_0_[5] ),
        .O(\counter[8]_i_2_n_0 ));
  FDRE \counter_reg[0] 
       (.C(Clk),
        .CE(newFrame),
        .D(counter[0]),
        .Q(\counter_reg_n_0_[0] ),
        .R(Rst));
  FDRE \counter_reg[1] 
       (.C(Clk),
        .CE(newFrame),
        .D(counter[1]),
        .Q(\counter_reg_n_0_[1] ),
        .R(Rst));
  FDRE \counter_reg[2] 
       (.C(Clk),
        .CE(newFrame),
        .D(counter[2]),
        .Q(\counter_reg_n_0_[2] ),
        .R(Rst));
  FDRE \counter_reg[3] 
       (.C(Clk),
        .CE(newFrame),
        .D(counter[3]),
        .Q(\counter_reg_n_0_[3] ),
        .R(Rst));
  FDRE \counter_reg[4] 
       (.C(Clk),
        .CE(newFrame),
        .D(counter[4]),
        .Q(\counter_reg_n_0_[4] ),
        .R(Rst));
  FDRE \counter_reg[5] 
       (.C(Clk),
        .CE(newFrame),
        .D(counter[5]),
        .Q(\counter_reg_n_0_[5] ),
        .R(Rst));
  FDRE \counter_reg[6] 
       (.C(Clk),
        .CE(newFrame),
        .D(counter[6]),
        .Q(\counter_reg_n_0_[6] ),
        .R(Rst));
  FDRE \counter_reg[7] 
       (.C(Clk),
        .CE(newFrame),
        .D(counter[7]),
        .Q(\counter_reg_n_0_[7] ),
        .R(Rst));
  FDRE \counter_reg[8] 
       (.C(Clk),
        .CE(newFrame),
        .D(counter[8]),
        .Q(\counter_reg_n_0_[8] ),
        .R(Rst));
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
