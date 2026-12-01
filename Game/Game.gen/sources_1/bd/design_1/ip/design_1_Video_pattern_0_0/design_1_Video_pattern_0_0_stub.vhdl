-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
-- Date        : Wed Nov 18 20:27:38 2026
-- Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/kuipe/vivado/Game/Game.gen/sources_1/bd/design_1/ip/design_1_Video_pattern_0_0/design_1_Video_pattern_0_0_stub.vhdl
-- Design      : design_1_Video_pattern_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_Video_pattern_0_0 is
  Port ( 
    iClk : in STD_LOGIC;
    iRst : in STD_LOGIC;
    i_CountH : in STD_LOGIC_VECTOR ( 9 downto 0 );
    i_CountV : in STD_LOGIC_VECTOR ( 9 downto 0 );
    oRed : out STD_LOGIC_VECTOR ( 7 downto 0 );
    oBlue : out STD_LOGIC_VECTOR ( 7 downto 0 );
    oGreen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    oActive : out STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_Video_pattern_0_0 : entity is "design_1_Video_pattern_0_0,Video_pattern,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1_Video_pattern_0_0 : entity is "design_1_Video_pattern_0_0,Video_pattern,{x_ipProduct=Vivado 2025.2.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=Video_pattern,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_Video_pattern_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_Video_pattern_0_0 : entity is "module_ref";
end design_1_Video_pattern_0_0;

architecture stub of design_1_Video_pattern_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "iClk,iRst,i_CountH[9:0],i_CountV[9:0],oRed[7:0],oBlue[7:0],oGreen[7:0],oActive";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "Video_pattern,Vivado 2025.2.1";
begin
end;
