-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
-- Date        : Thu Dec  3 19:49:21 2026
-- Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/kuipe/vivado/DDC-game/Game/Game.gen/sources_1/bd/design_1/ip/design_1_RandomNumberGenerator_0_0/design_1_RandomNumberGenerator_0_0_sim_netlist.vhdl
-- Design      : design_1_RandomNumberGenerator_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_RandomNumberGenerator_0_0_RandomNumberGenerator is
  port (
    color4 : out STD_LOGIC_VECTOR ( 2 downto 0 );
    color1 : out STD_LOGIC_VECTOR ( 2 downto 0 );
    SelectSquare : out STD_LOGIC_VECTOR ( 1 downto 0 );
    color2 : out STD_LOGIC_VECTOR ( 2 downto 0 );
    color3 : out STD_LOGIC_VECTOR ( 2 downto 0 );
    SeedChange : in STD_LOGIC;
    seed : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_RandomNumberGenerator_0_0_RandomNumberGenerator : entity is "RandomNumberGenerator";
end design_1_RandomNumberGenerator_0_0_RandomNumberGenerator;

architecture STRUCTURE of design_1_RandomNumberGenerator_0_0_RandomNumberGenerator is
  signal x : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \SelectSquare[0]_INST_0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \SelectSquare[1]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \color1[0]_INST_0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \color1[1]_INST_0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \color1[2]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \color2[0]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \color2[1]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \color2[2]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \color3[0]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \color3[1]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \color3[2]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \color4[0]_INST_0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \color4[1]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \color4[2]_INST_0\ : label is "soft_lutpair5";
begin
\SelectSquare[0]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8AE3"
    )
        port map (
      I0 => x(3),
      I1 => x(0),
      I2 => x(1),
      I3 => x(2),
      O => SelectSquare(0)
    );
\SelectSquare[1]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1CCE"
    )
        port map (
      I0 => x(3),
      I1 => x(2),
      I2 => x(1),
      I3 => x(0),
      O => SelectSquare(1)
    );
\color1[0]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BC86"
    )
        port map (
      I0 => x(3),
      I1 => x(2),
      I2 => x(0),
      I3 => x(1),
      O => color1(0)
    );
\color1[1]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CA1E"
    )
        port map (
      I0 => x(3),
      I1 => x(2),
      I2 => x(1),
      I3 => x(0),
      O => color1(1)
    );
\color1[2]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"678A"
    )
        port map (
      I0 => x(3),
      I1 => x(1),
      I2 => x(2),
      I3 => x(0),
      O => color1(2)
    );
\color2[0]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C19B"
    )
        port map (
      I0 => x(3),
      I1 => x(2),
      I2 => x(0),
      I3 => x(1),
      O => color2(0)
    );
\color2[1]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"19DC"
    )
        port map (
      I0 => x(3),
      I1 => x(2),
      I2 => x(0),
      I3 => x(1),
      O => color2(1)
    );
\color2[2]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A1D5"
    )
        port map (
      I0 => x(3),
      I1 => x(2),
      I2 => x(1),
      I3 => x(0),
      O => color2(2)
    );
\color3[0]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"157C"
    )
        port map (
      I0 => x(3),
      I1 => x(2),
      I2 => x(0),
      I3 => x(1),
      O => color3(0)
    );
\color3[1]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9C71"
    )
        port map (
      I0 => x(3),
      I1 => x(2),
      I2 => x(1),
      I3 => x(0),
      O => color3(1)
    );
\color3[2]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D4AA"
    )
        port map (
      I0 => x(3),
      I1 => x(2),
      I2 => x(0),
      I3 => x(1),
      O => color3(2)
    );
\color4[0]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5CE1"
    )
        port map (
      I0 => x(3),
      I1 => x(2),
      I2 => x(1),
      I3 => x(0),
      O => color4(0)
    );
\color4[1]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7239"
    )
        port map (
      I0 => x(3),
      I1 => x(2),
      I2 => x(1),
      I3 => x(0),
      O => color4(1)
    );
\color4[2]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"459D"
    )
        port map (
      I0 => x(3),
      I1 => x(2),
      I2 => x(1),
      I3 => x(0),
      O => color4(2)
    );
\x_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => SeedChange,
      D => seed(0),
      Q => x(0),
      R => '0'
    );
\x_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => SeedChange,
      D => seed(1),
      Q => x(1),
      R => '0'
    );
\x_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => SeedChange,
      D => seed(2),
      Q => x(2),
      R => '0'
    );
\x_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => SeedChange,
      D => seed(3),
      Q => x(3),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_RandomNumberGenerator_0_0 is
  port (
    Clk : in STD_LOGIC;
    SeedChange : in STD_LOGIC;
    seed : in STD_LOGIC_VECTOR ( 3 downto 0 );
    color1 : out STD_LOGIC_VECTOR ( 2 downto 0 );
    color2 : out STD_LOGIC_VECTOR ( 2 downto 0 );
    color3 : out STD_LOGIC_VECTOR ( 2 downto 0 );
    color4 : out STD_LOGIC_VECTOR ( 2 downto 0 );
    SelectSquare : out STD_LOGIC_VECTOR ( 1 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_RandomNumberGenerator_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_RandomNumberGenerator_0_0 : entity is "design_1_RandomNumberGenerator_0_0,RandomNumberGenerator,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_RandomNumberGenerator_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_RandomNumberGenerator_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_RandomNumberGenerator_0_0 : entity is "RandomNumberGenerator,Vivado 2025.2.1";
end design_1_RandomNumberGenerator_0_0;

architecture STRUCTURE of design_1_RandomNumberGenerator_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of Clk : signal is "xilinx.com:signal:clock:1.0 Clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of Clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of Clk : signal is "XIL_INTERFACENAME Clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
begin
inst: entity work.design_1_RandomNumberGenerator_0_0_RandomNumberGenerator
     port map (
      Clk => Clk,
      SeedChange => SeedChange,
      SelectSquare(1 downto 0) => SelectSquare(1 downto 0),
      color1(2 downto 0) => color1(2 downto 0),
      color2(2 downto 0) => color2(2 downto 0),
      color3(2 downto 0) => color3(2 downto 0),
      color4(2 downto 0) => color4(2 downto 0),
      seed(3 downto 0) => seed(3 downto 0)
    );
end STRUCTURE;
