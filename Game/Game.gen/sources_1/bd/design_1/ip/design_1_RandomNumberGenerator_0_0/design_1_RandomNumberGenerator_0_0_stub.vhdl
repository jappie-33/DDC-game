-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
-- Date        : Thu Dec  3 19:49:21 2026
-- Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/kuipe/vivado/DDC-game/Game/Game.gen/sources_1/bd/design_1/ip/design_1_RandomNumberGenerator_0_0/design_1_RandomNumberGenerator_0_0_stub.vhdl
-- Design      : design_1_RandomNumberGenerator_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_RandomNumberGenerator_0_0 is
  Port ( 
    Clk : in STD_LOGIC;
    SeedChange : in STD_LOGIC;
    seed : in STD_LOGIC_VECTOR ( 3 downto 0 );
    color1 : out STD_LOGIC_VECTOR ( 2 downto 0 );
    color2 : out STD_LOGIC_VECTOR ( 2 downto 0 );
    color3 : out STD_LOGIC_VECTOR ( 2 downto 0 );
    color4 : out STD_LOGIC_VECTOR ( 2 downto 0 );
    SelectSquare : out STD_LOGIC_VECTOR ( 1 downto 0 )
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_RandomNumberGenerator_0_0 : entity is "design_1_RandomNumberGenerator_0_0,RandomNumberGenerator,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1_RandomNumberGenerator_0_0 : entity is "design_1_RandomNumberGenerator_0_0,RandomNumberGenerator,{x_ipProduct=Vivado 2025.2.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=RandomNumberGenerator,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_RandomNumberGenerator_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_RandomNumberGenerator_0_0 : entity is "module_ref";
end design_1_RandomNumberGenerator_0_0;

architecture stub of design_1_RandomNumberGenerator_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "Clk,SeedChange,seed[3:0],color1[2:0],color2[2:0],color3[2:0],color4[2:0],SelectSquare[1:0]";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of Clk : signal is "xilinx.com:signal:clock:1.0 Clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of Clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of Clk : signal is "XIL_INTERFACENAME Clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "RandomNumberGenerator,Vivado 2025.2.1";
begin
end;
