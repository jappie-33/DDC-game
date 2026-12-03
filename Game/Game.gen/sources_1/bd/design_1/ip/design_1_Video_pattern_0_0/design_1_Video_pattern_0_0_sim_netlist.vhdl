-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
-- Date        : Thu Dec  3 16:36:25 2026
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
    oRed : out STD_LOGIC_VECTOR ( 0 to 0 );
    oGreen : out STD_LOGIC_VECTOR ( 1 downto 0 );
    oBlue : out STD_LOGIC_VECTOR ( 0 to 0 );
    i_CountH_9_sp_1 : out STD_LOGIC;
    Clk : in STD_LOGIC;
    Color4 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    i_CountV : in STD_LOGIC_VECTOR ( 9 downto 0 );
    i_CountH : in STD_LOGIC_VECTOR ( 9 downto 0 );
    Color3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Color2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Color1 : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_Video_pattern_0_0_Video_pattern : entity is "Video_pattern";
end design_1_Video_pattern_0_0_Video_pattern;

architecture STRUCTURE of design_1_Video_pattern_0_0_Video_pattern is
  signal data1 : STD_LOGIC_VECTOR ( 23 downto 7 );
  signal data2 : STD_LOGIC_VECTOR ( 23 downto 7 );
  signal data3 : STD_LOGIC_VECTOR ( 23 downto 7 );
  signal i_CountH_9_sn_1 : STD_LOGIC;
  signal \inSquare3__2\ : STD_LOGIC;
  signal inSquare402_in : STD_LOGIC;
  signal \inSquare40__7\ : STD_LOGIC;
  signal oActive_INST_0_i_1_n_0 : STD_LOGIC;
  signal \^oblue\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^ogreen\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^ored\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal rgb : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \rgb[14]_i_1_n_0\ : STD_LOGIC;
  signal \rgb[14]_i_2_n_0\ : STD_LOGIC;
  signal \rgb[14]_i_3_n_0\ : STD_LOGIC;
  signal \rgb[14]_i_4_n_0\ : STD_LOGIC;
  signal \rgb[14]_i_5_n_0\ : STD_LOGIC;
  signal \rgb[14]_i_6_n_0\ : STD_LOGIC;
  signal \rgb[15]_i_1_n_0\ : STD_LOGIC;
  signal \rgb[15]_i_2_n_0\ : STD_LOGIC;
  signal \rgb[15]_i_3_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_12_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_13_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_14_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_15_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_1_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_2_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_3_n_0\ : STD_LOGIC;
  signal \rgb[23]_i_4_n_0\ : STD_LOGIC;
  signal \rgb[7]_i_1_n_0\ : STD_LOGIC;
  signal \rgb[7]_i_2_n_0\ : STD_LOGIC;
  signal \rgb[7]_i_3_n_0\ : STD_LOGIC;
  signal \rgb__0\ : STD_LOGIC_VECTOR ( 23 to 23 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of oActive_INST_0_i_1 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \rgb[14]_i_3\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \rgb[14]_i_4\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \rgb[14]_i_5\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \rgb[14]_i_6\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \rgb[15]_i_3\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \rgb[15]_i_4\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \rgb[15]_i_5\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \rgb[15]_i_6\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \rgb[23]_i_10\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \rgb[23]_i_11\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \rgb[23]_i_12\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \rgb[23]_i_13\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \rgb[23]_i_4\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \rgb[23]_i_8\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \rgb[23]_i_9\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \rgb[7]_i_3\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \rgb[7]_i_5\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \rgb[7]_i_6\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \rgb[7]_i_7\ : label is "soft_lutpair6";
begin
  i_CountH_9_sp_1 <= i_CountH_9_sn_1;
  oBlue(0) <= \^oblue\(0);
  oGreen(1 downto 0) <= \^ogreen\(1 downto 0);
  oRed(0) <= \^ored\(0);
oActive_INST_0: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5700"
    )
        port map (
      I0 => i_CountH(9),
      I1 => i_CountH(8),
      I2 => i_CountH(7),
      I3 => oActive_INST_0_i_1_n_0,
      O => i_CountH_9_sn_1
    );
oActive_INST_0_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"15555555"
    )
        port map (
      I0 => i_CountV(9),
      I1 => i_CountV(7),
      I2 => i_CountV(8),
      I3 => i_CountV(5),
      I4 => i_CountV(6),
      O => oActive_INST_0_i_1_n_0
    );
\rgb[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000EEE22222"
    )
        port map (
      I0 => \^ogreen\(0),
      I1 => \rgb[23]_i_2_n_0\,
      I2 => \rgb[14]_i_2_n_0\,
      I3 => \rgb[14]_i_3_n_0\,
      I4 => i_CountH_9_sn_1,
      I5 => \rgb__0\(23),
      O => \rgb[14]_i_1_n_0\
    );
\rgb[14]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000BB88B8B8B8B8"
    )
        port map (
      I0 => \rgb[14]_i_4_n_0\,
      I1 => \inSquare3__2\,
      I2 => \rgb[14]_i_5_n_0\,
      I3 => \rgb[14]_i_6_n_0\,
      I4 => inSquare402_in,
      I5 => \inSquare40__7\,
      O => \rgb[14]_i_2_n_0\
    );
\rgb[14]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D3000000"
    )
        port map (
      I0 => Color4(2),
      I1 => Color4(1),
      I2 => Color4(0),
      I3 => inSquare402_in,
      I4 => \inSquare40__7\,
      O => \rgb[14]_i_3_n_0\
    );
\rgb[14]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A6"
    )
        port map (
      I0 => Color3(0),
      I1 => Color3(2),
      I2 => Color3(1),
      O => \rgb[14]_i_4_n_0\
    );
\rgb[14]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A6"
    )
        port map (
      I0 => Color1(0),
      I1 => Color1(2),
      I2 => Color1(1),
      O => \rgb[14]_i_5_n_0\
    );
\rgb[14]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A6"
    )
        port map (
      I0 => Color2(0),
      I1 => Color2(2),
      I2 => Color2(1),
      O => \rgb[14]_i_6_n_0\
    );
\rgb[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000EEE22222"
    )
        port map (
      I0 => \^ogreen\(1),
      I1 => \rgb[23]_i_2_n_0\,
      I2 => \rgb[15]_i_2_n_0\,
      I3 => \rgb[15]_i_3_n_0\,
      I4 => i_CountH_9_sn_1,
      I5 => \rgb__0\(23),
      O => \rgb[15]_i_1_n_0\
    );
\rgb[15]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000BB88B8B8B8B8"
    )
        port map (
      I0 => data1(15),
      I1 => \inSquare3__2\,
      I2 => data3(15),
      I3 => data2(15),
      I4 => inSquare402_in,
      I5 => \inSquare40__7\,
      O => \rgb[15]_i_2_n_0\
    );
\rgb[15]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DB000000"
    )
        port map (
      I0 => Color4(2),
      I1 => Color4(1),
      I2 => Color4(0),
      I3 => inSquare402_in,
      I4 => \inSquare40__7\,
      O => \rgb[15]_i_3_n_0\
    );
\rgb[15]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BC"
    )
        port map (
      I0 => Color3(1),
      I1 => Color3(2),
      I2 => Color3(0),
      O => data1(15)
    );
\rgb[15]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BC"
    )
        port map (
      I0 => Color1(1),
      I1 => Color1(2),
      I2 => Color1(0),
      O => data3(15)
    );
\rgb[15]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BC"
    )
        port map (
      I0 => Color2(1),
      I1 => Color2(2),
      I2 => Color2(0),
      O => data2(15)
    );
\rgb[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFEEE22222"
    )
        port map (
      I0 => \^ored\(0),
      I1 => \rgb[23]_i_2_n_0\,
      I2 => \rgb[23]_i_3_n_0\,
      I3 => \rgb[23]_i_4_n_0\,
      I4 => i_CountH_9_sn_1,
      I5 => \rgb__0\(23),
      O => \rgb[23]_i_1_n_0\
    );
\rgb[23]_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E9"
    )
        port map (
      I0 => Color1(0),
      I1 => Color1(1),
      I2 => Color1(2),
      O => data3(23)
    );
\rgb[23]_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E9"
    )
        port map (
      I0 => Color2(0),
      I1 => Color2(1),
      I2 => Color2(2),
      O => data2(23)
    );
\rgb[23]_i_12\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"001F"
    )
        port map (
      I0 => i_CountH(7),
      I1 => i_CountH(6),
      I2 => i_CountH(8),
      I3 => i_CountH(9),
      O => \rgb[23]_i_12_n_0\
    );
\rgb[23]_i_13\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => i_CountV(5),
      I1 => i_CountV(6),
      O => \rgb[23]_i_13_n_0\
    );
\rgb[23]_i_14\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555557"
    )
        port map (
      I0 => i_CountV(7),
      I1 => i_CountV(3),
      I2 => i_CountV(0),
      I3 => i_CountV(1),
      I4 => i_CountV(2),
      O => \rgb[23]_i_14_n_0\
    );
\rgb[23]_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => i_CountH(2),
      I1 => i_CountH(1),
      I2 => i_CountH(5),
      I3 => i_CountH(0),
      I4 => i_CountH(3),
      I5 => i_CountH(4),
      O => \rgb[23]_i_15_n_0\
    );
\rgb[23]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FBFF"
    )
        port map (
      I0 => \inSquare3__2\,
      I1 => inSquare402_in,
      I2 => \inSquare40__7\,
      I3 => i_CountH_9_sn_1,
      O => \rgb[23]_i_2_n_0\
    );
\rgb[23]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000BB88B8B8B8B8"
    )
        port map (
      I0 => data1(23),
      I1 => \inSquare3__2\,
      I2 => data3(23),
      I3 => data2(23),
      I4 => inSquare402_in,
      I5 => \inSquare40__7\,
      O => \rgb[23]_i_3_n_0\
    );
\rgb[23]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E9000000"
    )
        port map (
      I0 => Color4(0),
      I1 => Color4(1),
      I2 => Color4(2),
      I3 => inSquare402_in,
      I4 => \inSquare40__7\,
      O => \rgb[23]_i_4_n_0\
    );
\rgb[23]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0002000000000000"
    )
        port map (
      I0 => i_CountH_9_sn_1,
      I1 => Color4(2),
      I2 => Color4(0),
      I3 => Color4(1),
      I4 => inSquare402_in,
      I5 => \inSquare40__7\,
      O => \rgb__0\(23)
    );
\rgb[23]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAA888A8888"
    )
        port map (
      I0 => \rgb[23]_i_12_n_0\,
      I1 => i_CountV(9),
      I2 => \rgb[23]_i_13_n_0\,
      I3 => \rgb[23]_i_14_n_0\,
      I4 => i_CountV(4),
      I5 => i_CountV(8),
      O => \inSquare3__2\
    );
\rgb[23]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFAEAAAAAA"
    )
        port map (
      I0 => i_CountV(8),
      I1 => i_CountV(4),
      I2 => \rgb[23]_i_14_n_0\,
      I3 => i_CountV(5),
      I4 => i_CountV(6),
      I5 => i_CountV(9),
      O => inSquare402_in
    );
\rgb[23]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FEEEAAAA"
    )
        port map (
      I0 => i_CountH(9),
      I1 => i_CountH(7),
      I2 => \rgb[23]_i_15_n_0\,
      I3 => i_CountH(6),
      I4 => i_CountH(8),
      O => \inSquare40__7\
    );
\rgb[23]_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E9"
    )
        port map (
      I0 => Color3(0),
      I1 => Color3(1),
      I2 => Color3(2),
      O => data1(23)
    );
\rgb[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000EEE22222"
    )
        port map (
      I0 => \^oblue\(0),
      I1 => \rgb[23]_i_2_n_0\,
      I2 => \rgb[7]_i_2_n_0\,
      I3 => \rgb[7]_i_3_n_0\,
      I4 => i_CountH_9_sn_1,
      I5 => rgb(7),
      O => \rgb[7]_i_1_n_0\
    );
\rgb[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000BB88B8B8B8B8"
    )
        port map (
      I0 => data1(7),
      I1 => \inSquare3__2\,
      I2 => data3(7),
      I3 => data2(7),
      I4 => inSquare402_in,
      I5 => \inSquare40__7\,
      O => \rgb[7]_i_2_n_0\
    );
\rgb[7]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D7000000"
    )
        port map (
      I0 => Color4(1),
      I1 => Color4(2),
      I2 => Color4(0),
      I3 => inSquare402_in,
      I4 => \inSquare40__7\,
      O => \rgb[7]_i_3_n_0\
    );
\rgb[7]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => i_CountH_9_sn_1,
      I1 => \inSquare40__7\,
      I2 => inSquare402_in,
      I3 => Color4(1),
      I4 => Color4(2),
      O => rgb(7)
    );
\rgb[7]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C6"
    )
        port map (
      I0 => Color3(1),
      I1 => Color3(2),
      I2 => Color3(0),
      O => data1(7)
    );
\rgb[7]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C6"
    )
        port map (
      I0 => Color1(1),
      I1 => Color1(2),
      I2 => Color1(0),
      O => data3(7)
    );
\rgb[7]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C6"
    )
        port map (
      I0 => Color2(1),
      I1 => Color2(2),
      I2 => Color2(0),
      O => data2(7)
    );
\rgb_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => \rgb[14]_i_1_n_0\,
      Q => \^ogreen\(0),
      R => '0'
    );
\rgb_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => \rgb[15]_i_1_n_0\,
      Q => \^ogreen\(1),
      R => '0'
    );
\rgb_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => \rgb[23]_i_1_n_0\,
      Q => \^ored\(0),
      R => '0'
    );
\rgb_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => \rgb[7]_i_1_n_0\,
      Q => \^oblue\(0),
      R => '0'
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
  signal newFrame_INST_0_i_1_n_0 : STD_LOGIC;
  signal newFrame_INST_0_i_2_n_0 : STD_LOGIC;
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
      i_CountH(9 downto 0) => i_CountH(9 downto 0),
      i_CountH_9_sp_1 => oActive,
      i_CountV(9 downto 0) => i_CountV(9 downto 0),
      oBlue(0) => \^oblue\(6),
      oGreen(1) => \^ogreen\(7),
      oGreen(0) => \^ogreen\(5),
      oRed(0) => \^ored\(6)
    );
newFrame_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => newFrame_INST_0_i_1_n_0,
      I1 => i_CountH(8),
      I2 => i_CountH(9),
      I3 => newFrame_INST_0_i_2_n_0,
      I4 => i_CountV(8),
      I5 => i_CountV(9),
      O => newFrame
    );
newFrame_INST_0_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => i_CountH(5),
      I1 => i_CountH(4),
      I2 => i_CountH(7),
      I3 => i_CountH(6),
      I4 => newFrame_INST_0_i_3_n_0,
      O => newFrame_INST_0_i_1_n_0
    );
newFrame_INST_0_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => i_CountV(5),
      I1 => i_CountV(4),
      I2 => i_CountV(7),
      I3 => i_CountV(6),
      I4 => newFrame_INST_0_i_4_n_0,
      O => newFrame_INST_0_i_2_n_0
    );
newFrame_INST_0_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFEF"
    )
        port map (
      I0 => i_CountH(2),
      I1 => i_CountH(3),
      I2 => i_CountH(0),
      I3 => i_CountH(1),
      O => newFrame_INST_0_i_3_n_0
    );
newFrame_INST_0_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFEF"
    )
        port map (
      I0 => i_CountV(2),
      I1 => i_CountV(3),
      I2 => i_CountV(0),
      I3 => i_CountV(1),
      O => newFrame_INST_0_i_4_n_0
    );
end STRUCTURE;
