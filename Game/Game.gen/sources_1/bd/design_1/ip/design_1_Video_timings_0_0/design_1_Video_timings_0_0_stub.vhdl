-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
-- Date        : Wed Nov 18 19:45:58 2026
-- Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/kuipe/vivado/Game/Game.gen/sources_1/bd/design_1/ip/design_1_Video_timings_0_0/design_1_Video_timings_0_0_stub.vhdl
-- Design      : design_1_Video_timings_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_Video_timings_0_0 is
  Port ( 
    iClk : in STD_LOGIC;
    iRst : in STD_LOGIC;
    oCountH : out STD_LOGIC_VECTOR ( 9 downto 0 );
    oCountV : out STD_LOGIC_VECTOR ( 9 downto 0 );
    oHS : out STD_LOGIC;
    oVS : out STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_Video_timings_0_0 : entity is "design_1_Video_timings_0_0,Video_timings,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1_Video_timings_0_0 : entity is "design_1_Video_timings_0_0,Video_timings,{x_ipProduct=Vivado 2025.2.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=Video_timings,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,horizontal_pixels=640,H_FP=16,H_PW=96,H_BP=48,H_totaal=800,H_bits=10,HEIGHT=480,V_FP=10,V_PW=2,V_BP=33,V_TOT=525,V_bits=10}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_Video_timings_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_Video_timings_0_0 : entity is "module_ref";
end design_1_Video_timings_0_0;

architecture stub of design_1_Video_timings_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "iClk,iRst,oCountH[9:0],oCountV[9:0],oHS,oVS";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "Video_timings,Vivado 2025.2.1";
begin
end;
