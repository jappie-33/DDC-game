-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
-- Date        : Thu Dec  3 19:49:20 2026
-- Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/kuipe/vivado/DDC-game/Game/Game.gen/sources_1/bd/design_1/ip/design_1_ShowColorAtRestart_0_0/design_1_ShowColorAtRestart_0_0_sim_netlist.vhdl
-- Design      : design_1_ShowColorAtRestart_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ShowColorAtRestart_0_0_ShowColorAtRestart is
  port (
    ShowColor : out STD_LOGIC;
    Clk : in STD_LOGIC;
    NewFrame : in STD_LOGIC;
    NewWave : in STD_LOGIC;
    Rst : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ShowColorAtRestart_0_0_ShowColorAtRestart : entity is "ShowColorAtRestart";
end design_1_ShowColorAtRestart_0_0_ShowColorAtRestart;

architecture STRUCTURE of design_1_ShowColorAtRestart_0_0_ShowColorAtRestart is
  signal \^showcolor\ : STD_LOGIC;
  signal ShowColor_i_1_n_0 : STD_LOGIC;
  signal ShowColor_i_2_n_0 : STD_LOGIC;
  signal counter : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \counter[6]_i_1_n_0\ : STD_LOGIC;
  signal \counter[6]_i_4_n_0\ : STD_LOGIC;
  signal counter_reg : STD_LOGIC_VECTOR ( 6 downto 3 );
  signal \counter_reg_n_0_[0]\ : STD_LOGIC;
  signal \counter_reg_n_0_[1]\ : STD_LOGIC;
  signal \counter_reg_n_0_[2]\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 6 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of ShowColor_i_2 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \counter[0]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \counter[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \counter[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \counter[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \counter[4]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \counter[6]_i_3\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \counter[6]_i_4\ : label is "soft_lutpair0";
begin
  ShowColor <= \^showcolor\;
ShowColor_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFE2"
    )
        port map (
      I0 => \^showcolor\,
      I1 => NewFrame,
      I2 => ShowColor_i_2_n_0,
      I3 => NewWave,
      I4 => Rst,
      O => ShowColor_i_1_n_0
    );
ShowColor_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => counter_reg(4),
      I1 => counter_reg(3),
      I2 => counter_reg(6),
      I3 => counter_reg(5),
      O => ShowColor_i_2_n_0
    );
ShowColor_reg: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => ShowColor_i_1_n_0,
      Q => \^showcolor\,
      R => '0'
    );
\counter[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \counter_reg_n_0_[0]\,
      O => p_0_in(0)
    );
\counter[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \counter_reg_n_0_[0]\,
      I1 => \counter_reg_n_0_[1]\,
      O => p_0_in(1)
    );
\counter[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \counter_reg_n_0_[0]\,
      I1 => \counter_reg_n_0_[1]\,
      I2 => \counter_reg_n_0_[2]\,
      O => p_0_in(2)
    );
\counter[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \counter_reg_n_0_[1]\,
      I1 => \counter_reg_n_0_[0]\,
      I2 => \counter_reg_n_0_[2]\,
      I3 => counter_reg(3),
      O => p_0_in(3)
    );
\counter[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \counter_reg_n_0_[2]\,
      I1 => \counter_reg_n_0_[0]\,
      I2 => \counter_reg_n_0_[1]\,
      I3 => counter_reg(3),
      I4 => counter_reg(4),
      O => p_0_in(4)
    );
\counter[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => counter_reg(3),
      I1 => \counter_reg_n_0_[1]\,
      I2 => \counter_reg_n_0_[0]\,
      I3 => \counter_reg_n_0_[2]\,
      I4 => counter_reg(4),
      I5 => counter_reg(5),
      O => p_0_in(5)
    );
\counter[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => Rst,
      I1 => NewWave,
      O => \counter[6]_i_1_n_0\
    );
\counter[6]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2AAAAAAA"
    )
        port map (
      I0 => NewFrame,
      I1 => counter_reg(5),
      I2 => counter_reg(6),
      I3 => counter_reg(3),
      I4 => counter_reg(4),
      O => counter(0)
    );
\counter[6]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \counter[6]_i_4_n_0\,
      I1 => counter_reg(5),
      I2 => counter_reg(6),
      O => p_0_in(6)
    );
\counter[6]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => counter_reg(4),
      I1 => \counter_reg_n_0_[2]\,
      I2 => \counter_reg_n_0_[0]\,
      I3 => \counter_reg_n_0_[1]\,
      I4 => counter_reg(3),
      O => \counter[6]_i_4_n_0\
    );
\counter_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => counter(0),
      D => p_0_in(0),
      Q => \counter_reg_n_0_[0]\,
      R => \counter[6]_i_1_n_0\
    );
\counter_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => counter(0),
      D => p_0_in(1),
      Q => \counter_reg_n_0_[1]\,
      R => \counter[6]_i_1_n_0\
    );
\counter_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => counter(0),
      D => p_0_in(2),
      Q => \counter_reg_n_0_[2]\,
      R => \counter[6]_i_1_n_0\
    );
\counter_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => counter(0),
      D => p_0_in(3),
      Q => counter_reg(3),
      R => \counter[6]_i_1_n_0\
    );
\counter_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => counter(0),
      D => p_0_in(4),
      Q => counter_reg(4),
      R => \counter[6]_i_1_n_0\
    );
\counter_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => counter(0),
      D => p_0_in(5),
      Q => counter_reg(5),
      R => \counter[6]_i_1_n_0\
    );
\counter_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => counter(0),
      D => p_0_in(6),
      Q => counter_reg(6),
      R => \counter[6]_i_1_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ShowColorAtRestart_0_0 is
  port (
    NewWave : in STD_LOGIC;
    Rst : in STD_LOGIC;
    Clk : in STD_LOGIC;
    NewFrame : in STD_LOGIC;
    ShowColor : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_ShowColorAtRestart_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_ShowColorAtRestart_0_0 : entity is "design_1_ShowColorAtRestart_0_0,ShowColorAtRestart,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_ShowColorAtRestart_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_ShowColorAtRestart_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_ShowColorAtRestart_0_0 : entity is "ShowColorAtRestart,Vivado 2025.2.1";
end design_1_ShowColorAtRestart_0_0;

architecture STRUCTURE of design_1_ShowColorAtRestart_0_0 is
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
inst: entity work.design_1_ShowColorAtRestart_0_0_ShowColorAtRestart
     port map (
      Clk => Clk,
      NewFrame => NewFrame,
      NewWave => NewWave,
      Rst => Rst,
      ShowColor => ShowColor
    );
end STRUCTURE;
