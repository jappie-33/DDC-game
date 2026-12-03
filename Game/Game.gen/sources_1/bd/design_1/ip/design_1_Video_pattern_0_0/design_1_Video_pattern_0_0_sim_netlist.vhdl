-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
-- Date        : Thu Dec  3 18:11:13 2026
-- Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/kuipe/vivado/DDC-game/Game/Game.gen/sources_1/bd/design_1/ip/design_1_Video_pattern_0_0/design_1_Video_pattern_0_0_sim_netlist.vhdl
-- Design      : design_1_Video_pattern_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_Video_pattern_0_0_Video_pattern is
  port (
    oActive : out STD_LOGIC;
    i_CountV_8_sp_1 : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 3 downto 0 );
    i_CountH : in STD_LOGIC_VECTOR ( 9 downto 0 );
    i_CountV : in STD_LOGIC_VECTOR ( 9 downto 0 );
    DisplayColor : in STD_LOGIC;
    Color2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Color3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Color1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Color4 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_Video_pattern_0_0_Video_pattern : entity is "Video_pattern";
end design_1_Video_pattern_0_0_Video_pattern;

architecture STRUCTURE of design_1_Video_pattern_0_0_Video_pattern is
  signal data0 : STD_LOGIC_VECTOR ( 23 downto 7 );
  signal data1 : STD_LOGIC_VECTOR ( 23 downto 15 );
  signal data3 : STD_LOGIC_VECTOR ( 23 downto 7 );
  signal i_CountV_8_sn_1 : STD_LOGIC;
  signal \inSquare20__8\ : STD_LOGIC;
  signal \inSquare2__0\ : STD_LOGIC;
  signal \inSquare30__7\ : STD_LOGIC;
  signal \inSquare3__2\ : STD_LOGIC;
  signal \^oactive\ : STD_LOGIC;
  signal oActive_INST_0_i_1_n_0 : STD_LOGIC;
  signal oActive_INST_0_i_2_n_0 : STD_LOGIC;
  signal \rgb[14]_i_1_n_0\ : STD_LOGIC;
  signal \rgb[14]_i_2_n_0\ : STD_LOGIC;
  signal \rgb[14]_i_3_n_0\ : STD_LOGIC;
  signal \rgb[14]_i_5_n_0\ : STD_LOGIC;
  signal \rgb[14]_i_7_n_0\ : STD_LOGIC;
  signal \rgb[14]_i_8_n_0\ : STD_LOGIC;
  signal \rgb[15]_i_1_n_0\ : STD_LOGIC;
  signal \rgb[15]_i_2_n_0\ : STD_LOGIC;
  signal \rgb[15]_i_4_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_10_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_12_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_13_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_14_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_15_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_16_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_17_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_1_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_21_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_22_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_23_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_2_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_3_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_4_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_5_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_8_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_9_n_0\ : STD_LOGIC;
  signal \rgb[7]_i_10_n_0\ : STD_LOGIC;
  signal \rgb[7]_i_11_n_0\ : STD_LOGIC;
  signal \rgb[7]_i_12_n_0\ : STD_LOGIC;
  signal \rgb[7]_i_13_n_0\ : STD_LOGIC;
  signal \rgb[7]_i_1_n_0\ : STD_LOGIC;
  signal \rgb[7]_i_2_n_0\ : STD_LOGIC;
  signal \rgb[7]_i_3_n_0\ : STD_LOGIC;
  signal \rgb[7]_i_4_n_0\ : STD_LOGIC;
  signal \rgb[7]_i_5_n_0\ : STD_LOGIC;
  signal \rgb[7]_i_6_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of newFrame_INST_0_i_2 : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of oActive_INST_0_i_1 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of oActive_INST_0_i_2 : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \rgb[14]_i_3\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \rgb[14]_i_4\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \rgb[14]_i_6\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \rgb[14]_i_7\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \rgb[14]_i_8\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \rgb[15]_i_2\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \rgb[15]_i_3\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \rgb[15]_i_5\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \rgb[15]_i_6\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \rgb[23]_i_10\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \rgb[23]_i_11\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \rgb[23]_i_19\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \rgb[23]_i_20\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \rgb[23]_i_23\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \rgb[23]_i_7\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \rgb[23]_i_8\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \rgb[23]_i_9\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \rgb[7]_i_11\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \rgb[7]_i_12\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \rgb[7]_i_13\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \rgb[7]_i_2\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \rgb[7]_i_3\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \rgb[7]_i_4\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \rgb[7]_i_5\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \rgb[7]_i_6\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \rgb[7]_i_8\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \rgb[7]_i_9\ : label is "soft_lutpair11";
begin
  i_CountV_8_sp_1 <= i_CountV_8_sn_1;
  oActive <= \^oactive\;
newFrame_INST_0_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => i_CountV(8),
      I1 => i_CountV(9),
      I2 => i_CountV(7),
      O => i_CountV_8_sn_1
    );
oActive_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000155515551555"
    )
        port map (
      I0 => i_CountV(9),
      I1 => oActive_INST_0_i_1_n_0,
      I2 => i_CountV(8),
      I3 => i_CountV(7),
      I4 => i_CountH(9),
      I5 => oActive_INST_0_i_2_n_0,
      O => \^oactive\
    );
oActive_INST_0_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => i_CountV(5),
      I1 => i_CountV(6),
      O => oActive_INST_0_i_1_n_0
    );
oActive_INST_0_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => i_CountH(8),
      I1 => i_CountH(7),
      O => oActive_INST_0_i_2_n_0
    );
\rgb[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEAFFEAFFEA"
    )
        port map (
      I0 => \rgb[14]_i_2_n_0\,
      I1 => \rgb[14]_i_3_n_0\,
      I2 => data0(14),
      I3 => \rgb[14]_i_5_n_0\,
      I4 => \rgb[23]_i_10_n_0\,
      I5 => data3(14),
      O => \rgb[14]_i_1_n_0\
    );
\rgb[14]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000B00B00000000"
    )
        port map (
      I0 => DisplayColor,
      I1 => \inSquare3__2\,
      I2 => Color2(0),
      I3 => \rgb[14]_i_7_n_0\,
      I4 => \inSquare30__7\,
      I5 => \inSquare20__8\,
      O => \rgb[14]_i_2_n_0\
    );
\rgb[14]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0305"
    )
        port map (
      I0 => \inSquare3__2\,
      I1 => \inSquare30__7\,
      I2 => \inSquare20__8\,
      I3 => DisplayColor,
      O => \rgb[14]_i_3_n_0\
    );
\rgb[14]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D2"
    )
        port map (
      I0 => Color1(2),
      I1 => Color1(1),
      I2 => Color1(0),
      O => data0(14)
    );
\rgb[14]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A70000A700000000"
    )
        port map (
      I0 => \inSquare30__7\,
      I1 => \inSquare20__8\,
      I2 => DisplayColor,
      I3 => Color3(0),
      I4 => \rgb[14]_i_8_n_0\,
      I5 => \inSquare3__2\,
      O => \rgb[14]_i_5_n_0\
    );
\rgb[14]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D2"
    )
        port map (
      I0 => Color4(2),
      I1 => Color4(1),
      I2 => Color4(0),
      O => data3(14)
    );
\rgb[14]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Color2(1),
      I1 => Color2(2),
      O => \rgb[14]_i_7_n_0\
    );
\rgb[14]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Color3(1),
      I1 => Color3(2),
      O => \rgb[14]_i_8_n_0\
    );
\rgb[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF888"
    )
        port map (
      I0 => \rgb[15]_i_2_n_0\,
      I1 => \rgb[23]_i_9_n_0\,
      I2 => \rgb[23]_i_10_n_0\,
      I3 => data3(15),
      I4 => \rgb[15]_i_4_n_0\,
      O => \rgb[15]_i_1_n_0\
    );
\rgb[15]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A828"
    )
        port map (
      I0 => \inSquare3__2\,
      I1 => Color3(2),
      I2 => Color3(0),
      I3 => Color3(1),
      O => \rgb[15]_i_2_n_0\
    );
\rgb[15]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BC"
    )
        port map (
      I0 => Color4(1),
      I1 => Color4(0),
      I2 => Color4(2),
      O => data3(15)
    );
\rgb[15]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00AA00CC000A0C0C"
    )
        port map (
      I0 => data1(15),
      I1 => data0(15),
      I2 => \inSquare3__2\,
      I3 => \inSquare30__7\,
      I4 => \inSquare20__8\,
      I5 => DisplayColor,
      O => \rgb[15]_i_4_n_0\
    );
\rgb[15]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BC"
    )
        port map (
      I0 => Color2(1),
      I1 => Color2(0),
      I2 => Color2(2),
      O => data1(15)
    );
\rgb[15]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BC"
    )
        port map (
      I0 => Color1(1),
      I1 => Color1(0),
      I2 => Color1(2),
      O => data0(15)
    );
\rgb[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5757575555555555"
    )
        port map (
      I0 => \^oactive\,
      I1 => \rgb[23]_i_4_n_0\,
      I2 => i_CountV_8_sn_1,
      I3 => i_CountH(9),
      I4 => i_CountH(8),
      I5 => \rgb[23]_i_5_n_0\,
      O => \rgb[23]_i_1_n_0\
    );
\rgb[23]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7400"
    )
        port map (
      I0 => \inSquare3__2\,
      I1 => DisplayColor,
      I2 => \inSquare20__8\,
      I3 => \inSquare30__7\,
      O => \rgb[23]_i_10_n_0\
    );
\rgb[23]_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E9"
    )
        port map (
      I0 => Color4(1),
      I1 => Color4(0),
      I2 => Color4(2),
      O => data3(23)
    );
\rgb[23]_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00AA00CC000A0C0C"
    )
        port map (
      I0 => data1(23),
      I1 => data0(23),
      I2 => \inSquare3__2\,
      I3 => \inSquare30__7\,
      I4 => \inSquare20__8\,
      I5 => DisplayColor,
      O => \rgb[23]_i_12_n_0\
    );
\rgb[23]_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFEFEFEFEFEFEFE"
    )
        port map (
      I0 => \rgb[23]_i_21_n_0\,
      I1 => i_CountH(7),
      I2 => i_CountH(6),
      I3 => i_CountH(1),
      I4 => i_CountH(2),
      I5 => i_CountH(3),
      O => \rgb[23]_i_13_n_0\
    );
\rgb[23]_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFE0"
    )
        port map (
      I0 => i_CountV(3),
      I1 => i_CountV(2),
      I2 => i_CountV(4),
      I3 => i_CountV(7),
      I4 => i_CountV(9),
      I5 => i_CountV(8),
      O => \rgb[23]_i_14_n_0\
    );
\rgb[23]_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"15555555FFFFFFFF"
    )
        port map (
      I0 => i_CountH(7),
      I1 => i_CountH(4),
      I2 => i_CountH(5),
      I3 => i_CountH(6),
      I4 => \rgb[23]_i_22_n_0\,
      I5 => i_CountH(8),
      O => \rgb[23]_i_15_n_0\
    );
\rgb[23]_i_16\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0001FFFF"
    )
        port map (
      I0 => i_CountV(3),
      I1 => i_CountV(2),
      I2 => i_CountV(0),
      I3 => i_CountV(1),
      I4 => i_CountV(7),
      O => \rgb[23]_i_16_n_0\
    );
\rgb[23]_i_17\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => i_CountH(3),
      I1 => i_CountH(2),
      I2 => i_CountH(1),
      I3 => i_CountH(4),
      I4 => i_CountH(5),
      I5 => i_CountH(0),
      O => \rgb[23]_i_17_n_0\
    );
\rgb[23]_i_18\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A8A8A8A8AAA8A8A8"
    )
        port map (
      I0 => \rgb[23]_i_23_n_0\,
      I1 => i_CountV(9),
      I2 => i_CountV(8),
      I3 => i_CountV(4),
      I4 => oActive_INST_0_i_1_n_0,
      I5 => \rgb[23]_i_16_n_0\,
      O => \inSquare3__2\
    );
\rgb[23]_i_19\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E9"
    )
        port map (
      I0 => Color2(1),
      I1 => Color2(0),
      I2 => Color2(2),
      O => data1(23)
    );
\rgb[23]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF0155FFFF"
    )
        port map (
      I0 => i_CountH(9),
      I1 => i_CountH(6),
      I2 => i_CountH(7),
      I3 => i_CountH(8),
      I4 => \inSquare30__7\,
      I5 => \inSquare20__8\,
      O => \rgb[23]_i_2_n_0\
    );
\rgb[23]_i_20\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E9"
    )
        port map (
      I0 => Color1(1),
      I1 => Color1(0),
      I2 => Color1(2),
      O => data0(23)
    );
\rgb[23]_i_21\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => i_CountH(4),
      I1 => i_CountH(5),
      O => \rgb[23]_i_21_n_0\
    );
\rgb[23]_i_22\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => i_CountH(3),
      I1 => i_CountH(2),
      I2 => i_CountH(1),
      O => \rgb[23]_i_22_n_0\
    );
\rgb[23]_i_23\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0057"
    )
        port map (
      I0 => i_CountH(8),
      I1 => i_CountH(7),
      I2 => i_CountH(6),
      I3 => i_CountH(9),
      O => \rgb[23]_i_23_n_0\
    );
\rgb[23]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF888"
    )
        port map (
      I0 => \rgb[23]_i_8_n_0\,
      I1 => \rgb[23]_i_9_n_0\,
      I2 => \rgb[23]_i_10_n_0\,
      I3 => data3(23),
      I4 => \rgb[23]_i_12_n_0\,
      O => \rgb[23]_i_3_n_0\
    );
\rgb[23]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"800080008000FFFF"
    )
        port map (
      I0 => i_CountV(5),
      I1 => i_CountV(6),
      I2 => i_CountV(3),
      I3 => i_CountV(4),
      I4 => i_CountH(9),
      I5 => \rgb[23]_i_13_n_0\,
      O => \rgb[23]_i_4_n_0\
    );
\rgb[23]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FE0000000000"
    )
        port map (
      I0 => \rgb[23]_i_14_n_0\,
      I1 => i_CountV(6),
      I2 => i_CountV(5),
      I3 => DisplayColor,
      I4 => i_CountH(9),
      I5 => \rgb[23]_i_15_n_0\,
      O => \rgb[23]_i_5_n_0\
    );
\rgb[23]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFF4000"
    )
        port map (
      I0 => \rgb[23]_i_16_n_0\,
      I1 => i_CountV(6),
      I2 => i_CountV(5),
      I3 => i_CountV(4),
      I4 => i_CountV(8),
      I5 => i_CountV(9),
      O => \inSquare30__7\
    );
\rgb[23]_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FEAAEEAA"
    )
        port map (
      I0 => i_CountH(9),
      I1 => i_CountH(7),
      I2 => \rgb[23]_i_17_n_0\,
      I3 => i_CountH(8),
      I4 => i_CountH(6),
      O => \inSquare20__8\
    );
\rgb[23]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A882"
    )
        port map (
      I0 => \inSquare3__2\,
      I1 => Color3(2),
      I2 => Color3(0),
      I3 => Color3(1),
      O => \rgb[23]_i_8_n_0\
    );
\rgb[23]_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B5"
    )
        port map (
      I0 => DisplayColor,
      I1 => \inSquare20__8\,
      I2 => \inSquare30__7\,
      O => \rgb[23]_i_9_n_0\
    );
\rgb[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFF8F8F8"
    )
        port map (
      I0 => \rgb[7]_i_2_n_0\,
      I1 => \rgb[7]_i_3_n_0\,
      I2 => \rgb[7]_i_4_n_0\,
      I3 => \rgb[23]_i_9_n_0\,
      I4 => \rgb[7]_i_5_n_0\,
      I5 => \rgb[7]_i_6_n_0\,
      O => \rgb[7]_i_1_n_0\
    );
\rgb[7]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => i_CountH(8),
      I1 => i_CountH(6),
      O => \rgb[7]_i_10_n_0\
    );
\rgb[7]_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => i_CountH(7),
      I1 => i_CountH(8),
      I2 => i_CountH(9),
      O => \rgb[7]_i_11_n_0\
    );
\rgb[7]_i_12\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => i_CountV(9),
      I1 => i_CountV(8),
      O => \rgb[7]_i_12_n_0\
    );
\rgb[7]_i_13\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => i_CountV(6),
      I1 => i_CountV(5),
      I2 => i_CountV(4),
      O => \rgb[7]_i_13_n_0\
    );
\rgb[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FC15"
    )
        port map (
      I0 => \inSquare3__2\,
      I1 => \inSquare30__7\,
      I2 => \inSquare20__8\,
      I3 => DisplayColor,
      O => \rgb[7]_i_2_n_0\
    );
\rgb[7]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C408"
    )
        port map (
      I0 => Color2(1),
      I1 => \inSquare2__0\,
      I2 => Color2(0),
      I3 => Color2(2),
      O => \rgb[7]_i_3_n_0\
    );
\rgb[7]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02130000"
    )
        port map (
      I0 => DisplayColor,
      I1 => \inSquare20__8\,
      I2 => \inSquare30__7\,
      I3 => \inSquare3__2\,
      I4 => data0(7),
      O => \rgb[7]_i_4_n_0\
    );
\rgb[7]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C408"
    )
        port map (
      I0 => Color3(1),
      I1 => \inSquare3__2\,
      I2 => Color3(0),
      I3 => Color3(2),
      O => \rgb[7]_i_5_n_0\
    );
\rgb[7]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08A80000"
    )
        port map (
      I0 => \inSquare30__7\,
      I1 => \inSquare20__8\,
      I2 => DisplayColor,
      I3 => \inSquare3__2\,
      I4 => data3(7),
      O => \rgb[7]_i_6_n_0\
    );
\rgb[7]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00F800F8000000F8"
    )
        port map (
      I0 => \rgb[7]_i_10_n_0\,
      I1 => \rgb[23]_i_17_n_0\,
      I2 => \rgb[7]_i_11_n_0\,
      I3 => \rgb[7]_i_12_n_0\,
      I4 => \rgb[7]_i_13_n_0\,
      I5 => \rgb[23]_i_16_n_0\,
      O => \inSquare2__0\
    );
\rgb[7]_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"9C"
    )
        port map (
      I0 => Color1(0),
      I1 => Color1(2),
      I2 => Color1(1),
      O => data0(7)
    );
\rgb[7]_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"9C"
    )
        port map (
      I0 => Color4(0),
      I1 => Color4(2),
      I2 => Color4(1),
      O => data3(7)
    );
\rgb_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => \rgb[23]_i_2_n_0\,
      D => \rgb[14]_i_1_n_0\,
      Q => Q(1),
      R => \rgb[23]_i_1_n_0\
    );
\rgb_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => \rgb[23]_i_2_n_0\,
      D => \rgb[15]_i_1_n_0\,
      Q => Q(2),
      R => \rgb[23]_i_1_n_0\
    );
\rgb_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => \rgb[23]_i_2_n_0\,
      D => \rgb[23]_i_3_n_0\,
      Q => Q(3),
      R => \rgb[23]_i_1_n_0\
    );
\rgb_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => \rgb[23]_i_2_n_0\,
      D => \rgb[7]_i_1_n_0\,
      Q => Q(0),
      R => \rgb[23]_i_1_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_Video_pattern_0_0 is
  port (
    Clk : in STD_LOGIC;
    Rst : in STD_LOGIC;
    DisplayColor : in STD_LOGIC;
    i_CountH : in STD_LOGIC_VECTOR ( 9 downto 0 );
    i_CountV : in STD_LOGIC_VECTOR ( 9 downto 0 );
    Color1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Color2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Color3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Color4 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    oRed : out STD_LOGIC_VECTOR ( 7 downto 0 );
    oBlue : out STD_LOGIC_VECTOR ( 7 downto 0 );
    oGreen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    oActive : out STD_LOGIC;
    newFrame : out STD_LOGIC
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
  signal inst_n_1 : STD_LOGIC;
  signal newFrame_INST_0_i_1_n_0 : STD_LOGIC;
  signal newFrame_INST_0_i_3_n_0 : STD_LOGIC;
  signal newFrame_INST_0_i_4_n_0 : STD_LOGIC;
  signal \^oblue\ : STD_LOGIC_VECTOR ( 6 to 6 );
  signal \^ogreen\ : STD_LOGIC_VECTOR ( 7 downto 5 );
  signal \^ored\ : STD_LOGIC_VECTOR ( 6 to 6 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of Clk : signal is "xilinx.com:signal:clock:1.0 Clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of Clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of Clk : signal is "XIL_INTERFACENAME Clk, ASSOCIATED_RESET Rst, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of Rst : signal is "xilinx.com:signal:reset:1.0 Rst RST";
  attribute X_INTERFACE_MODE of Rst : signal is "slave";
  attribute X_INTERFACE_PARAMETER of Rst : signal is "XIL_INTERFACENAME Rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
  oBlue(7) <= \^oblue\(6);
  oBlue(6) <= \^oblue\(6);
  oBlue(5) <= \^oblue\(6);
  oBlue(4) <= \^oblue\(6);
  oBlue(3) <= \^oblue\(6);
  oBlue(2) <= \^oblue\(6);
  oBlue(1) <= \^oblue\(6);
  oBlue(0) <= \^oblue\(6);
  oGreen(7) <= \^ogreen\(7);
  oGreen(6) <= \^ogreen\(5);
  oGreen(5) <= \^ogreen\(5);
  oGreen(4) <= \^ogreen\(5);
  oGreen(3) <= \^ogreen\(5);
  oGreen(2) <= \^ogreen\(5);
  oGreen(1) <= \^ogreen\(5);
  oGreen(0) <= \^ogreen\(5);
  oRed(7) <= \^ored\(6);
  oRed(6) <= \^ored\(6);
  oRed(5) <= \^ored\(6);
  oRed(4) <= \^ored\(6);
  oRed(3) <= \^ored\(6);
  oRed(2) <= \^ored\(6);
  oRed(1) <= \^ored\(6);
  oRed(0) <= \^ored\(6);
inst: entity work.design_1_Video_pattern_0_0_Video_pattern
     port map (
      Clk => Clk,
      Color1(2 downto 0) => Color1(2 downto 0),
      Color2(2 downto 0) => Color2(2 downto 0),
      Color3(2 downto 0) => Color3(2 downto 0),
      Color4(2 downto 0) => Color4(2 downto 0),
      DisplayColor => DisplayColor,
      Q(3) => \^ored\(6),
      Q(2) => \^ogreen\(7),
      Q(1) => \^ogreen\(5),
      Q(0) => \^oblue\(6),
      i_CountH(9 downto 0) => i_CountH(9 downto 0),
      i_CountV(9 downto 0) => i_CountV(9 downto 0),
      i_CountV_8_sp_1 => inst_n_1,
      oActive => oActive
    );
newFrame_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000200000000"
    )
        port map (
      I0 => newFrame_INST_0_i_1_n_0,
      I1 => i_CountH(1),
      I2 => i_CountH(2),
      I3 => i_CountH(3),
      I4 => inst_n_1,
      I5 => newFrame_INST_0_i_3_n_0,
      O => newFrame
    );
newFrame_INST_0_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00200000"
    )
        port map (
      I0 => i_CountV(0),
      I1 => i_CountH(9),
      I2 => i_CountH(0),
      I3 => i_CountH(6),
      I4 => newFrame_INST_0_i_4_n_0,
      O => newFrame_INST_0_i_1_n_0
    );
newFrame_INST_0_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => i_CountH(8),
      I1 => i_CountH(7),
      I2 => i_CountV(3),
      I3 => i_CountV(2),
      I4 => i_CountH(5),
      I5 => i_CountH(4),
      O => newFrame_INST_0_i_3_n_0
    );
newFrame_INST_0_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => i_CountV(6),
      I1 => i_CountV(5),
      I2 => i_CountV(4),
      I3 => i_CountV(1),
      O => newFrame_INST_0_i_4_n_0
    );
end STRUCTURE;
