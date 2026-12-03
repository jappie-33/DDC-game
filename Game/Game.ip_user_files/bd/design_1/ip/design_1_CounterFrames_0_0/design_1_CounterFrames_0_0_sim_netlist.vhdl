-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
-- Date        : Thu Dec  3 18:11:13 2026
-- Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/kuipe/vivado/DDC-game/Game/Game.gen/sources_1/bd/design_1/ip/design_1_CounterFrames_0_0/design_1_CounterFrames_0_0_sim_netlist.vhdl
-- Design      : design_1_CounterFrames_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_CounterFrames_0_0_CounterFrames is
  port (
    XFramesPast : out STD_LOGIC;
    Rst : in STD_LOGIC;
    newFrame : in STD_LOGIC;
    Clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_CounterFrames_0_0_CounterFrames : entity is "CounterFrames";
end design_1_CounterFrames_0_0_CounterFrames;

architecture STRUCTURE of design_1_CounterFrames_0_0_CounterFrames is
  signal XFramesPast_INST_0_i_1_n_0 : STD_LOGIC;
  signal counter : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal \counter[4]_i_2_n_0\ : STD_LOGIC;
  signal \counter[5]_i_2_n_0\ : STD_LOGIC;
  signal \counter[8]_i_2_n_0\ : STD_LOGIC;
  signal \counter_reg_n_0_[0]\ : STD_LOGIC;
  signal \counter_reg_n_0_[1]\ : STD_LOGIC;
  signal \counter_reg_n_0_[2]\ : STD_LOGIC;
  signal \counter_reg_n_0_[3]\ : STD_LOGIC;
  signal \counter_reg_n_0_[4]\ : STD_LOGIC;
  signal \counter_reg_n_0_[5]\ : STD_LOGIC;
  signal \counter_reg_n_0_[6]\ : STD_LOGIC;
  signal \counter_reg_n_0_[7]\ : STD_LOGIC;
  signal \counter_reg_n_0_[8]\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \counter[0]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \counter[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \counter[4]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \counter[4]_i_2\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \counter[5]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \counter[6]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \counter[7]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \counter[8]_i_2\ : label is "soft_lutpair2";
begin
XFramesPast_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000080000000"
    )
        port map (
      I0 => newFrame,
      I1 => \counter_reg_n_0_[3]\,
      I2 => \counter_reg_n_0_[0]\,
      I3 => \counter_reg_n_0_[1]\,
      I4 => \counter_reg_n_0_[5]\,
      I5 => XFramesPast_INST_0_i_1_n_0,
      O => XFramesPast
    );
XFramesPast_INST_0_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFEF"
    )
        port map (
      I0 => \counter_reg_n_0_[2]\,
      I1 => \counter_reg_n_0_[7]\,
      I2 => \counter_reg_n_0_[8]\,
      I3 => \counter_reg_n_0_[6]\,
      I4 => \counter_reg_n_0_[4]\,
      O => XFramesPast_INST_0_i_1_n_0
    );
\counter[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \counter_reg_n_0_[0]\,
      O => counter(0)
    );
\counter[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \counter_reg_n_0_[1]\,
      I1 => \counter_reg_n_0_[0]\,
      O => counter(1)
    );
\counter[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00F7FF00FF00FF00"
    )
        port map (
      I0 => \counter_reg_n_0_[3]\,
      I1 => \counter_reg_n_0_[5]\,
      I2 => XFramesPast_INST_0_i_1_n_0,
      I3 => \counter_reg_n_0_[2]\,
      I4 => \counter_reg_n_0_[0]\,
      I5 => \counter_reg_n_0_[1]\,
      O => counter(2)
    );
\counter[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0FD0F0F0F0F0F0F0"
    )
        port map (
      I0 => \counter_reg_n_0_[5]\,
      I1 => XFramesPast_INST_0_i_1_n_0,
      I2 => \counter_reg_n_0_[3]\,
      I3 => \counter_reg_n_0_[2]\,
      I4 => \counter_reg_n_0_[1]\,
      I5 => \counter_reg_n_0_[0]\,
      O => counter(3)
    );
\counter[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0F00DD0"
    )
        port map (
      I0 => \counter_reg_n_0_[5]\,
      I1 => XFramesPast_INST_0_i_1_n_0,
      I2 => \counter_reg_n_0_[4]\,
      I3 => \counter_reg_n_0_[2]\,
      I4 => \counter[4]_i_2_n_0\,
      O => counter(4)
    );
\counter[4]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => \counter_reg_n_0_[1]\,
      I1 => \counter_reg_n_0_[0]\,
      I2 => \counter_reg_n_0_[3]\,
      O => \counter[4]_i_2_n_0\
    );
\counter[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"38CCCCCCCCCCCCCC"
    )
        port map (
      I0 => XFramesPast_INST_0_i_1_n_0,
      I1 => \counter_reg_n_0_[5]\,
      I2 => \counter[5]_i_2_n_0\,
      I3 => \counter_reg_n_0_[3]\,
      I4 => \counter_reg_n_0_[0]\,
      I5 => \counter_reg_n_0_[1]\,
      O => counter(5)
    );
\counter[5]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \counter_reg_n_0_[2]\,
      I1 => \counter_reg_n_0_[4]\,
      O => \counter[5]_i_2_n_0\
    );
\counter[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AA6A"
    )
        port map (
      I0 => \counter_reg_n_0_[6]\,
      I1 => \counter_reg_n_0_[4]\,
      I2 => \counter_reg_n_0_[2]\,
      I3 => \counter[8]_i_2_n_0\,
      O => counter(6)
    );
\counter[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAA6AAA"
    )
        port map (
      I0 => \counter_reg_n_0_[7]\,
      I1 => \counter_reg_n_0_[6]\,
      I2 => \counter_reg_n_0_[2]\,
      I3 => \counter_reg_n_0_[4]\,
      I4 => \counter[8]_i_2_n_0\,
      O => counter(7)
    );
\counter[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAA6AAAAAA8"
    )
        port map (
      I0 => \counter_reg_n_0_[8]\,
      I1 => \counter_reg_n_0_[2]\,
      I2 => \counter_reg_n_0_[4]\,
      I3 => \counter_reg_n_0_[6]\,
      I4 => \counter_reg_n_0_[7]\,
      I5 => \counter[8]_i_2_n_0\,
      O => counter(8)
    );
\counter[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \counter_reg_n_0_[3]\,
      I1 => \counter_reg_n_0_[0]\,
      I2 => \counter_reg_n_0_[1]\,
      I3 => \counter_reg_n_0_[5]\,
      O => \counter[8]_i_2_n_0\
    );
\counter_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => newFrame,
      D => counter(0),
      Q => \counter_reg_n_0_[0]\,
      R => Rst
    );
\counter_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => newFrame,
      D => counter(1),
      Q => \counter_reg_n_0_[1]\,
      R => Rst
    );
\counter_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => newFrame,
      D => counter(2),
      Q => \counter_reg_n_0_[2]\,
      R => Rst
    );
\counter_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => newFrame,
      D => counter(3),
      Q => \counter_reg_n_0_[3]\,
      R => Rst
    );
\counter_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => newFrame,
      D => counter(4),
      Q => \counter_reg_n_0_[4]\,
      R => Rst
    );
\counter_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => newFrame,
      D => counter(5),
      Q => \counter_reg_n_0_[5]\,
      R => Rst
    );
\counter_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => newFrame,
      D => counter(6),
      Q => \counter_reg_n_0_[6]\,
      R => Rst
    );
\counter_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => newFrame,
      D => counter(7),
      Q => \counter_reg_n_0_[7]\,
      R => Rst
    );
\counter_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => newFrame,
      D => counter(8),
      Q => \counter_reg_n_0_[8]\,
      R => Rst
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_CounterFrames_0_0 is
  port (
    newFrame : in STD_LOGIC;
    Clk : in STD_LOGIC;
    Rst : in STD_LOGIC;
    XFramesPast : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_CounterFrames_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_CounterFrames_0_0 : entity is "design_1_CounterFrames_0_0,CounterFrames,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_CounterFrames_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_CounterFrames_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_CounterFrames_0_0 : entity is "CounterFrames,Vivado 2025.2.1";
end design_1_CounterFrames_0_0;

architecture STRUCTURE of design_1_CounterFrames_0_0 is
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
inst: entity work.design_1_CounterFrames_0_0_CounterFrames
     port map (
      Clk => Clk,
      Rst => Rst,
      XFramesPast => XFramesPast,
      newFrame => newFrame
    );
end STRUCTURE;
