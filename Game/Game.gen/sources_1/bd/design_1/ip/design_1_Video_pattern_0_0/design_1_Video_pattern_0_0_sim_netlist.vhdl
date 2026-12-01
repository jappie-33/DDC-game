-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
-- Date        : Wed Nov 18 20:27:38 2026
-- Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/kuipe/vivado/Game/Game.gen/sources_1/bd/design_1/ip/design_1_Video_pattern_0_0/design_1_Video_pattern_0_0_sim_netlist.vhdl
-- Design      : design_1_Video_pattern_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_Video_pattern_0_0 is
  port (
    iClk : in STD_LOGIC;
    iRst : in STD_LOGIC;
    i_CountH : in STD_LOGIC_VECTOR ( 9 downto 0 );
    i_CountV : in STD_LOGIC_VECTOR ( 9 downto 0 );
    oRed : out STD_LOGIC_VECTOR ( 7 downto 0 );
    oBlue : out STD_LOGIC_VECTOR ( 7 downto 0 );
    oGreen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    oActive : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_Video_pattern_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_Video_pattern_0_0 : entity is "design_1_Video_pattern_0_0,Video_pattern,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_Video_pattern_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_Video_pattern_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_Video_pattern_0_0 : entity is "Video_pattern,Vivado 2025.2.1";
end design_1_Video_pattern_0_0;

architecture STRUCTURE of design_1_Video_pattern_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^oactive\ : STD_LOGIC;
  signal oActive_INST_0_i_1_n_0 : STD_LOGIC;
  signal \^oblue\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \oBlue[4]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \^ogreen\ : STD_LOGIC_VECTOR ( 5 downto 2 );
  signal \oGreen[7]_INST_0_i_10_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_11_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_12_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_13_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_14_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_15_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_16_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_17_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_18_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_19_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_20_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_21_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_22_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_23_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_24_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_25_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_26_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_27_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_28_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_29_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_30_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_31_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_6_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_7_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_8_n_0\ : STD_LOGIC;
  signal \oGreen[7]_INST_0_i_9_n_0\ : STD_LOGIC;
  signal \^ored\ : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \oRed[4]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \oRed[5]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \oRed[5]_INST_0_i_2_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of oActive_INST_0_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \oGreen[7]_INST_0_i_10\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \oGreen[7]_INST_0_i_13\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \oGreen[7]_INST_0_i_14\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \oGreen[7]_INST_0_i_18\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \oGreen[7]_INST_0_i_2\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \oGreen[7]_INST_0_i_22\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \oGreen[7]_INST_0_i_24\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \oGreen[7]_INST_0_i_27\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \oGreen[7]_INST_0_i_28\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \oGreen[7]_INST_0_i_29\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \oGreen[7]_INST_0_i_30\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \oGreen[7]_INST_0_i_6\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \oGreen[7]_INST_0_i_8\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \oGreen[7]_INST_0_i_9\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \oRed[5]_INST_0_i_2\ : label is "soft_lutpair3";
begin
  oActive <= \^oactive\;
  oBlue(7) <= \^oblue\(7);
  oBlue(6) <= \<const0>\;
  oBlue(5 downto 4) <= \^oblue\(5 downto 4);
  oBlue(3) <= \<const0>\;
  oBlue(2) <= \<const0>\;
  oBlue(1 downto 0) <= \^oblue\(1 downto 0);
  oGreen(7) <= \^ored\(7);
  oGreen(6) <= \^ored\(3);
  oGreen(5 downto 2) <= \^ogreen\(5 downto 2);
  oGreen(1) <= \^ored\(1);
  oGreen(0) <= \^ored\(1);
  oRed(7) <= \^ored\(7);
  oRed(6) <= \^ogreen\(2);
  oRed(5 downto 3) <= \^ored\(5 downto 3);
  oRed(2) <= \^ogreen\(2);
  oRed(1) <= \^ored\(1);
  oRed(0) <= \^ored\(1);
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
oActive_INST_0: unisim.vcomponents.LUT4
    generic map(
      INIT => X"001F"
    )
        port map (
      I0 => i_CountH(8),
      I1 => i_CountH(7),
      I2 => i_CountH(9),
      I3 => oActive_INST_0_i_1_n_0,
      O => \^oactive\
    );
oActive_INST_0_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EAAAAAAA"
    )
        port map (
      I0 => i_CountV(9),
      I1 => i_CountV(5),
      I2 => i_CountV(6),
      I3 => i_CountV(8),
      I4 => i_CountV(7),
      O => oActive_INST_0_i_1_n_0
    );
\oBlue[0]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000100000000000"
    )
        port map (
      I0 => \oRed[5]_INST_0_i_1_n_0\,
      I1 => \oGreen[7]_INST_0_i_1_n_0\,
      I2 => \oGreen[7]_INST_0_i_2_n_0\,
      I3 => \^oactive\,
      I4 => \oGreen[7]_INST_0_i_3_n_0\,
      I5 => \oRed[4]_INST_0_i_1_n_0\,
      O => \^oblue\(0)
    );
\oBlue[1]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000E00000"
    )
        port map (
      I0 => \oRed[5]_INST_0_i_1_n_0\,
      I1 => \oBlue[4]_INST_0_i_1_n_0\,
      I2 => \^oactive\,
      I3 => \oGreen[7]_INST_0_i_3_n_0\,
      I4 => \oGreen[7]_INST_0_i_2_n_0\,
      I5 => \oGreen[7]_INST_0_i_1_n_0\,
      O => \^oblue\(1)
    );
\oBlue[4]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0FEF0F000000000"
    )
        port map (
      I0 => \oBlue[4]_INST_0_i_1_n_0\,
      I1 => \oRed[5]_INST_0_i_1_n_0\,
      I2 => \oGreen[7]_INST_0_i_3_n_0\,
      I3 => \oGreen[7]_INST_0_i_1_n_0\,
      I4 => \oGreen[7]_INST_0_i_2_n_0\,
      I5 => \^oactive\,
      O => \^oblue\(4)
    );
\oBlue[4]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5554555450505554"
    )
        port map (
      I0 => \oGreen[7]_INST_0_i_19_n_0\,
      I1 => i_CountH(8),
      I2 => i_CountH(9),
      I3 => i_CountH(7),
      I4 => \oGreen[7]_INST_0_i_22_n_0\,
      I5 => i_CountH(0),
      O => \oBlue[4]_INST_0_i_1_n_0\
    );
\oBlue[5]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AA08"
    )
        port map (
      I0 => \^oactive\,
      I1 => \oGreen[7]_INST_0_i_2_n_0\,
      I2 => \oGreen[7]_INST_0_i_1_n_0\,
      I3 => \oGreen[7]_INST_0_i_3_n_0\,
      O => \^oblue\(5)
    );
\oBlue[7]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000002"
    )
        port map (
      I0 => \oGreen[7]_INST_0_i_5_n_0\,
      I1 => \oGreen[7]_INST_0_i_3_n_0\,
      I2 => \oRed[4]_INST_0_i_1_n_0\,
      I3 => \oRed[5]_INST_0_i_1_n_0\,
      I4 => \oGreen[7]_INST_0_i_1_n_0\,
      O => \^oblue\(7)
    );
\oGreen[0]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FF000000FD00"
    )
        port map (
      I0 => \oGreen[7]_INST_0_i_2_n_0\,
      I1 => \oGreen[7]_INST_0_i_1_n_0\,
      I2 => \oRed[5]_INST_0_i_1_n_0\,
      I3 => \^oactive\,
      I4 => \oGreen[7]_INST_0_i_3_n_0\,
      I5 => \oRed[4]_INST_0_i_1_n_0\,
      O => \^ored\(1)
    );
\oGreen[2]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0D00"
    )
        port map (
      I0 => \oGreen[7]_INST_0_i_2_n_0\,
      I1 => \oGreen[7]_INST_0_i_1_n_0\,
      I2 => \oGreen[7]_INST_0_i_3_n_0\,
      I3 => \^oactive\,
      O => \^ogreen\(2)
    );
\oGreen[3]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CC04"
    )
        port map (
      I0 => \oGreen[7]_INST_0_i_2_n_0\,
      I1 => \^oactive\,
      I2 => \oGreen[7]_INST_0_i_1_n_0\,
      I3 => \oGreen[7]_INST_0_i_3_n_0\,
      O => \^ogreen\(3)
    );
\oGreen[4]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => \^oactive\,
      I1 => \oRed[4]_INST_0_i_1_n_0\,
      I2 => \oGreen[7]_INST_0_i_1_n_0\,
      O => \^ogreen\(4)
    );
\oGreen[5]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => \^oactive\,
      I1 => \oRed[5]_INST_0_i_1_n_0\,
      I2 => \oGreen[7]_INST_0_i_1_n_0\,
      O => \^ogreen\(5)
    );
\oGreen[6]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A080A0A"
    )
        port map (
      I0 => \^oactive\,
      I1 => \oRed[5]_INST_0_i_1_n_0\,
      I2 => \oGreen[7]_INST_0_i_3_n_0\,
      I3 => \oGreen[7]_INST_0_i_1_n_0\,
      I4 => \oGreen[7]_INST_0_i_2_n_0\,
      O => \^ored\(3)
    );
\oGreen[7]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"008A00FF008A008A"
    )
        port map (
      I0 => \^oactive\,
      I1 => \oGreen[7]_INST_0_i_1_n_0\,
      I2 => \oGreen[7]_INST_0_i_2_n_0\,
      I3 => \oGreen[7]_INST_0_i_3_n_0\,
      I4 => \oGreen[7]_INST_0_i_4_n_0\,
      I5 => \oGreen[7]_INST_0_i_5_n_0\,
      O => \^ored\(7)
    );
\oGreen[7]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000C500C5C5"
    )
        port map (
      I0 => \oGreen[7]_INST_0_i_6_n_0\,
      I1 => \oGreen[7]_INST_0_i_7_n_0\,
      I2 => \oGreen[7]_INST_0_i_8_n_0\,
      I3 => \oGreen[7]_INST_0_i_9_n_0\,
      I4 => \oGreen[7]_INST_0_i_10_n_0\,
      I5 => \oGreen[7]_INST_0_i_11_n_0\,
      O => \oGreen[7]_INST_0_i_1_n_0\
    );
\oGreen[7]_INST_0_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => i_CountH(4),
      I1 => i_CountH(6),
      I2 => i_CountH(5),
      I3 => i_CountH(3),
      O => \oGreen[7]_INST_0_i_10_n_0\
    );
\oGreen[7]_INST_0_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"88888880AAAAAAAA"
    )
        port map (
      I0 => i_CountH(9),
      I1 => i_CountH(3),
      I2 => i_CountH(2),
      I3 => i_CountH(1),
      I4 => i_CountH(0),
      I5 => \oGreen[7]_INST_0_i_13_n_0\,
      O => \oGreen[7]_INST_0_i_11_n_0\
    );
\oGreen[7]_INST_0_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A0A0A0A003030330"
    )
        port map (
      I0 => \oGreen[7]_INST_0_i_24_n_0\,
      I1 => \oGreen[7]_INST_0_i_25_n_0\,
      I2 => i_CountH(2),
      I3 => i_CountH(1),
      I4 => i_CountH(0),
      I5 => i_CountH(3),
      O => \oGreen[7]_INST_0_i_12_n_0\
    );
\oGreen[7]_INST_0_i_13\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => i_CountH(7),
      I1 => i_CountH(8),
      I2 => i_CountH(6),
      I3 => i_CountH(4),
      I4 => i_CountH(5),
      O => \oGreen[7]_INST_0_i_13_n_0\
    );
\oGreen[7]_INST_0_i_14\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FECC"
    )
        port map (
      I0 => i_CountH(1),
      I1 => i_CountH(3),
      I2 => i_CountH(0),
      I3 => i_CountH(2),
      O => \oGreen[7]_INST_0_i_14_n_0\
    );
\oGreen[7]_INST_0_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"57577777D7575757"
    )
        port map (
      I0 => \oGreen[7]_INST_0_i_8_n_0\,
      I1 => i_CountV(6),
      I2 => i_CountV(5),
      I3 => \oGreen[7]_INST_0_i_26_n_0\,
      I4 => i_CountV(4),
      I5 => \oGreen[7]_INST_0_i_27_n_0\,
      O => \oGreen[7]_INST_0_i_15_n_0\
    );
\oGreen[7]_INST_0_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000007FFFFFFF"
    )
        port map (
      I0 => i_CountH(2),
      I1 => i_CountH(4),
      I2 => i_CountH(6),
      I3 => i_CountH(5),
      I4 => i_CountH(3),
      I5 => \oGreen[7]_INST_0_i_9_n_0\,
      O => \oGreen[7]_INST_0_i_16_n_0\
    );
\oGreen[7]_INST_0_i_17\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => i_CountH(2),
      I1 => i_CountH(4),
      I2 => i_CountH(8),
      I3 => i_CountH(6),
      I4 => i_CountH(9),
      I5 => i_CountH(0),
      O => \oGreen[7]_INST_0_i_17_n_0\
    );
\oGreen[7]_INST_0_i_18\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => i_CountH(3),
      I1 => i_CountH(0),
      I2 => i_CountH(9),
      I3 => i_CountH(5),
      O => \oGreen[7]_INST_0_i_18_n_0\
    );
\oGreen[7]_INST_0_i_19\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBBBBBBBBBBABABA"
    )
        port map (
      I0 => i_CountH(9),
      I1 => \oGreen[7]_INST_0_i_28_n_0\,
      I2 => i_CountH(5),
      I3 => i_CountH(2),
      I4 => i_CountH(1),
      I5 => i_CountH(3),
      O => \oGreen[7]_INST_0_i_19_n_0\
    );
\oGreen[7]_INST_0_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFF7FFFF"
    )
        port map (
      I0 => i_CountH(8),
      I1 => i_CountV(5),
      I2 => i_CountH(7),
      I3 => i_CountH(9),
      I4 => \oGreen[7]_INST_0_i_12_n_0\,
      O => \oGreen[7]_INST_0_i_2_n_0\
    );
\oGreen[7]_INST_0_i_20\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000057770000"
    )
        port map (
      I0 => i_CountH(5),
      I1 => i_CountH(4),
      I2 => \oGreen[7]_INST_0_i_29_n_0\,
      I3 => i_CountH(3),
      I4 => \oGreen[7]_INST_0_i_30_n_0\,
      I5 => i_CountH(9),
      O => \oGreen[7]_INST_0_i_20_n_0\
    );
\oGreen[7]_INST_0_i_21\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF0000BFFF"
    )
        port map (
      I0 => i_CountH(3),
      I1 => i_CountH(2),
      I2 => i_CountH(6),
      I3 => i_CountH(8),
      I4 => i_CountH(5),
      I5 => \oGreen[7]_INST_0_i_31_n_0\,
      O => \oGreen[7]_INST_0_i_21_n_0\
    );
\oGreen[7]_INST_0_i_22\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => i_CountH(6),
      I1 => i_CountH(8),
      I2 => i_CountH(4),
      I3 => i_CountH(2),
      O => \oGreen[7]_INST_0_i_22_n_0\
    );
\oGreen[7]_INST_0_i_23\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFEFFFEFFFE"
    )
        port map (
      I0 => i_CountV(8),
      I1 => i_CountV(9),
      I2 => i_CountV(3),
      I3 => i_CountV(4),
      I4 => i_CountV(1),
      I5 => i_CountV(0),
      O => \oGreen[7]_INST_0_i_23_n_0\
    );
\oGreen[7]_INST_0_i_24\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => i_CountH(5),
      I1 => i_CountH(4),
      I2 => i_CountH(6),
      O => \oGreen[7]_INST_0_i_24_n_0\
    );
\oGreen[7]_INST_0_i_25\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => i_CountH(5),
      I1 => i_CountH(6),
      I2 => i_CountH(4),
      O => \oGreen[7]_INST_0_i_25_n_0\
    );
\oGreen[7]_INST_0_i_26\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => i_CountV(1),
      I1 => i_CountV(0),
      O => \oGreen[7]_INST_0_i_26_n_0\
    );
\oGreen[7]_INST_0_i_27\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => i_CountV(3),
      I1 => i_CountV(2),
      O => \oGreen[7]_INST_0_i_27_n_0\
    );
\oGreen[7]_INST_0_i_28\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1FFFFFFF"
    )
        port map (
      I0 => i_CountH(5),
      I1 => i_CountH(4),
      I2 => i_CountH(7),
      I3 => i_CountH(8),
      I4 => i_CountH(6),
      O => \oGreen[7]_INST_0_i_28_n_0\
    );
\oGreen[7]_INST_0_i_29\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => i_CountH(2),
      I1 => i_CountH(1),
      O => \oGreen[7]_INST_0_i_29_n_0\
    );
\oGreen[7]_INST_0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000005D"
    )
        port map (
      I0 => i_CountH(9),
      I1 => \oGreen[7]_INST_0_i_13_n_0\,
      I2 => \oGreen[7]_INST_0_i_14_n_0\,
      I3 => \oGreen[7]_INST_0_i_15_n_0\,
      I4 => \oGreen[7]_INST_0_i_16_n_0\,
      O => \oGreen[7]_INST_0_i_3_n_0\
    );
\oGreen[7]_INST_0_i_30\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => i_CountH(8),
      I1 => i_CountH(6),
      O => \oGreen[7]_INST_0_i_30_n_0\
    );
\oGreen[7]_INST_0_i_31\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFF1FFF"
    )
        port map (
      I0 => i_CountH(5),
      I1 => i_CountH(4),
      I2 => i_CountH(1),
      I3 => i_CountH(7),
      I4 => i_CountH(0),
      I5 => i_CountH(9),
      O => \oGreen[7]_INST_0_i_31_n_0\
    );
\oGreen[7]_INST_0_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF35FF"
    )
        port map (
      I0 => \oGreen[7]_INST_0_i_17_n_0\,
      I1 => \oGreen[7]_INST_0_i_18_n_0\,
      I2 => \oGreen[7]_INST_0_i_19_n_0\,
      I3 => \oGreen[7]_INST_0_i_9_n_0\,
      I4 => \oGreen[7]_INST_0_i_20_n_0\,
      O => \oGreen[7]_INST_0_i_4_n_0\
    );
\oGreen[7]_INST_0_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"22020202"
    )
        port map (
      I0 => \^oactive\,
      I1 => \oGreen[7]_INST_0_i_21_n_0\,
      I2 => i_CountH(5),
      I3 => \oGreen[7]_INST_0_i_22_n_0\,
      I4 => i_CountH(3),
      O => \oGreen[7]_INST_0_i_5_n_0\
    );
\oGreen[7]_INST_0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \oGreen[7]_INST_0_i_23_n_0\,
      I1 => i_CountV(5),
      I2 => i_CountV(6),
      I3 => i_CountV(2),
      O => \oGreen[7]_INST_0_i_6_n_0\
    );
\oGreen[7]_INST_0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEAA"
    )
        port map (
      I0 => i_CountV(6),
      I1 => i_CountV(3),
      I2 => i_CountV(4),
      I3 => i_CountV(5),
      O => \oGreen[7]_INST_0_i_7_n_0\
    );
\oGreen[7]_INST_0_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => i_CountV(7),
      I1 => i_CountV(8),
      I2 => i_CountV(9),
      O => \oGreen[7]_INST_0_i_8_n_0\
    );
\oGreen[7]_INST_0_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => i_CountH(8),
      I1 => i_CountH(9),
      I2 => i_CountH(7),
      O => \oGreen[7]_INST_0_i_9_n_0\
    );
\oRed[4]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \oGreen[7]_INST_0_i_3_n_0\,
      I1 => \oRed[4]_INST_0_i_1_n_0\,
      I2 => \oRed[5]_INST_0_i_1_n_0\,
      I3 => \oGreen[7]_INST_0_i_1_n_0\,
      I4 => \^oactive\,
      O => \^ored\(4)
    );
\oRed[4]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000000000EF00"
    )
        port map (
      I0 => i_CountH(0),
      I1 => i_CountH(9),
      I2 => \oGreen[7]_INST_0_i_22_n_0\,
      I3 => \oGreen[7]_INST_0_i_9_n_0\,
      I4 => \oGreen[7]_INST_0_i_19_n_0\,
      I5 => \oGreen[7]_INST_0_i_20_n_0\,
      O => \oRed[4]_INST_0_i_1_n_0\
    );
\oRed[5]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4044"
    )
        port map (
      I0 => \oGreen[7]_INST_0_i_3_n_0\,
      I1 => \^oactive\,
      I2 => \oGreen[7]_INST_0_i_1_n_0\,
      I3 => \oRed[5]_INST_0_i_1_n_0\,
      O => \^ored\(5)
    );
\oRed[5]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBFBFBBBFBFBFBFB"
    )
        port map (
      I0 => \oGreen[7]_INST_0_i_20_n_0\,
      I1 => \oGreen[7]_INST_0_i_9_n_0\,
      I2 => \oGreen[7]_INST_0_i_19_n_0\,
      I3 => i_CountH(5),
      I4 => i_CountH(9),
      I5 => \oRed[5]_INST_0_i_2_n_0\,
      O => \oRed[5]_INST_0_i_1_n_0\
    );
\oRed[5]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => i_CountH(0),
      I1 => i_CountH(3),
      O => \oRed[5]_INST_0_i_2_n_0\
    );
end STRUCTURE;
