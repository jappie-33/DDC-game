-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2.1 (win64) Build 6403652 Thu Mar 19 19:48:24 GMT 2026
-- Date        : Wed Nov 18 19:45:58 2026
-- Host        : ADQ5QC175DA94 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/kuipe/vivado/Game/Game.gen/sources_1/bd/design_1/ip/design_1_Video_timings_0_0/design_1_Video_timings_0_0_sim_netlist.vhdl
-- Design      : design_1_Video_timings_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_Video_timings_0_0_Counter is
  port (
    Q : out STD_LOGIC_VECTOR ( 9 downto 0 );
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    oHS : out STD_LOGIC;
    iClk : in STD_LOGIC;
    iRst : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_Video_timings_0_0_Counter : entity is "Counter";
end design_1_Video_timings_0_0_Counter;

architecture STRUCTURE of design_1_Video_timings_0_0_Counter is
  signal \^q\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \r_CntCurr[9]_i_1_n_0\ : STD_LOGIC;
  signal \r_CntCurr[9]_i_3_n_0\ : STD_LOGIC;
  signal \r_CntCurr[9]_i_4_n_0\ : STD_LOGIC;
  signal w_CntNext : STD_LOGIC_VECTOR ( 9 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \r_CntCurr[0]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \r_CntCurr[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \r_CntCurr[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \r_CntCurr[3]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \r_CntCurr[4]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \r_CntCurr[7]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \r_CntCurr[8]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \r_CntCurr[9]_i_3\ : label is "soft_lutpair0";
begin
  Q(9 downto 0) <= \^q\(9 downto 0);
oHS_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF81FFFFFFFFFF"
    )
        port map (
      I0 => \^q\(6),
      I1 => \^q\(5),
      I2 => \^q\(4),
      I3 => \^q\(7),
      I4 => \^q\(8),
      I5 => \^q\(9),
      O => oHS
    );
\r_CntCurr[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => w_CntNext(0)
    );
\r_CntCurr[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^q\(0),
      I1 => \^q\(1),
      O => w_CntNext(1)
    );
\r_CntCurr[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \^q\(1),
      I1 => \^q\(0),
      I2 => \^q\(2),
      O => w_CntNext(2)
    );
\r_CntCurr[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \^q\(2),
      I1 => \^q\(0),
      I2 => \^q\(1),
      I3 => \^q\(3),
      O => w_CntNext(3)
    );
\r_CntCurr[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \^q\(3),
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => \^q\(2),
      I4 => \^q\(4),
      O => w_CntNext(4)
    );
\r_CntCurr[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \^q\(4),
      I1 => \^q\(2),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => \^q\(3),
      I5 => \^q\(5),
      O => w_CntNext(5)
    );
\r_CntCurr[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D2"
    )
        port map (
      I0 => \^q\(5),
      I1 => \r_CntCurr[9]_i_3_n_0\,
      I2 => \^q\(6),
      O => w_CntNext(6)
    );
\r_CntCurr[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DF20"
    )
        port map (
      I0 => \^q\(6),
      I1 => \r_CntCurr[9]_i_3_n_0\,
      I2 => \^q\(5),
      I3 => \^q\(7),
      O => w_CntNext(7)
    );
\r_CntCurr[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7FF0800"
    )
        port map (
      I0 => \^q\(7),
      I1 => \^q\(5),
      I2 => \r_CntCurr[9]_i_3_n_0\,
      I3 => \^q\(6),
      I4 => \^q\(8),
      O => w_CntNext(8)
    );
\r_CntCurr[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \r_CntCurr[9]_i_3_n_0\,
      I1 => \r_CntCurr[9]_i_4_n_0\,
      I2 => iRst,
      O => \r_CntCurr[9]_i_1_n_0\
    );
\r_CntCurr[9]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000008"
    )
        port map (
      I0 => \^q\(8),
      I1 => \^q\(9),
      I2 => \^q\(7),
      I3 => \^q\(6),
      I4 => \^q\(5),
      I5 => \r_CntCurr[9]_i_3_n_0\,
      O => E(0)
    );
\r_CntCurr[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F7FFFFFF08000000"
    )
        port map (
      I0 => \^q\(8),
      I1 => \^q\(6),
      I2 => \r_CntCurr[9]_i_3_n_0\,
      I3 => \^q\(5),
      I4 => \^q\(7),
      I5 => \^q\(9),
      O => w_CntNext(9)
    );
\r_CntCurr[9]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => \^q\(3),
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => \^q\(2),
      I4 => \^q\(4),
      O => \r_CntCurr[9]_i_3_n_0\
    );
\r_CntCurr[9]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"01000000"
    )
        port map (
      I0 => \^q\(5),
      I1 => \^q\(6),
      I2 => \^q\(7),
      I3 => \^q\(9),
      I4 => \^q\(8),
      O => \r_CntCurr[9]_i_4_n_0\
    );
\r_CntCurr_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => w_CntNext(0),
      Q => \^q\(0),
      R => \r_CntCurr[9]_i_1_n_0\
    );
\r_CntCurr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => w_CntNext(1),
      Q => \^q\(1),
      R => \r_CntCurr[9]_i_1_n_0\
    );
\r_CntCurr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => w_CntNext(2),
      Q => \^q\(2),
      R => \r_CntCurr[9]_i_1_n_0\
    );
\r_CntCurr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => w_CntNext(3),
      Q => \^q\(3),
      R => \r_CntCurr[9]_i_1_n_0\
    );
\r_CntCurr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => w_CntNext(4),
      Q => \^q\(4),
      R => \r_CntCurr[9]_i_1_n_0\
    );
\r_CntCurr_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => w_CntNext(5),
      Q => \^q\(5),
      R => \r_CntCurr[9]_i_1_n_0\
    );
\r_CntCurr_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => w_CntNext(6),
      Q => \^q\(6),
      R => \r_CntCurr[9]_i_1_n_0\
    );
\r_CntCurr_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => w_CntNext(7),
      Q => \^q\(7),
      R => \r_CntCurr[9]_i_1_n_0\
    );
\r_CntCurr_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => w_CntNext(8),
      Q => \^q\(8),
      R => \r_CntCurr[9]_i_1_n_0\
    );
\r_CntCurr_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => w_CntNext(9),
      Q => \^q\(9),
      R => \r_CntCurr[9]_i_1_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_Video_timings_0_0_Counter_enable is
  port (
    Q : out STD_LOGIC_VECTOR ( 9 downto 0 );
    oVS : out STD_LOGIC;
    iRst : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    iClk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_Video_timings_0_0_Counter_enable : entity is "Counter_enable";
end design_1_Video_timings_0_0_Counter_enable;

architecture STRUCTURE of design_1_Video_timings_0_0_Counter_enable is
  signal \^q\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal oVS_INST_0_i_1_n_0 : STD_LOGIC;
  signal r_CntCurr : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \r_CntCurr[3]_i_2_n_0\ : STD_LOGIC;
  signal \r_CntCurr[8]_i_2_n_0\ : STD_LOGIC;
  signal \r_CntCurr[9]_i_3__0_n_0\ : STD_LOGIC;
  signal \r_CntCurr[9]_i_4__0_n_0\ : STD_LOGIC;
  signal \r_CntCurr[9]_i_5_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of oVS_INST_0 : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \r_CntCurr[0]_i_1__0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \r_CntCurr[1]_i_1__0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \r_CntCurr[2]_i_1__0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \r_CntCurr[3]_i_1__0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \r_CntCurr[4]_i_1__0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \r_CntCurr[6]_i_1__0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \r_CntCurr[7]_i_1__0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \r_CntCurr[8]_i_2\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \r_CntCurr[9]_i_3__0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \r_CntCurr[9]_i_4__0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \r_CntCurr[9]_i_5\ : label is "soft_lutpair5";
begin
  Q(9 downto 0) <= \^q\(9 downto 0);
oVS_INST_0: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFDF"
    )
        port map (
      I0 => \^q\(1),
      I1 => \^q\(2),
      I2 => \^q\(3),
      I3 => oVS_INST_0_i_1_n_0,
      O => oVS
    );
oVS_INST_0_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFBFFFFFFF"
    )
        port map (
      I0 => \^q\(9),
      I1 => \^q\(8),
      I2 => \^q\(6),
      I3 => \^q\(7),
      I4 => \^q\(5),
      I5 => \^q\(4),
      O => oVS_INST_0_i_1_n_0
    );
\r_CntCurr[0]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FF00BF"
    )
        port map (
      I0 => \r_CntCurr[3]_i_2_n_0\,
      I1 => \^q\(3),
      I2 => \^q\(2),
      I3 => \^q\(0),
      I4 => \^q\(1),
      O => r_CntCurr(0)
    );
\r_CntCurr[1]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^q\(0),
      I1 => \^q\(1),
      O => r_CntCurr(1)
    );
\r_CntCurr[2]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"33CCCCC4"
    )
        port map (
      I0 => \^q\(3),
      I1 => \^q\(2),
      I2 => \r_CntCurr[3]_i_2_n_0\,
      I3 => \^q\(1),
      I4 => \^q\(0),
      O => r_CntCurr(2)
    );
\r_CntCurr[3]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66CCCCC4"
    )
        port map (
      I0 => \^q\(2),
      I1 => \^q\(3),
      I2 => \r_CntCurr[3]_i_2_n_0\,
      I3 => \^q\(1),
      I4 => \^q\(0),
      O => r_CntCurr(3)
    );
\r_CntCurr[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFEFFFFFFFF"
    )
        port map (
      I0 => \^q\(5),
      I1 => \^q\(6),
      I2 => \^q\(8),
      I3 => \^q\(7),
      I4 => \^q\(4),
      I5 => \^q\(9),
      O => \r_CntCurr[3]_i_2_n_0\
    );
\r_CntCurr[4]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \^q\(2),
      I1 => \^q\(3),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => \^q\(4),
      O => r_CntCurr(4)
    );
\r_CntCurr[5]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \^q\(4),
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => \^q\(3),
      I4 => \^q\(2),
      I5 => \^q\(5),
      O => r_CntCurr(5)
    );
\r_CntCurr[6]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF40"
    )
        port map (
      I0 => \r_CntCurr[8]_i_2_n_0\,
      I1 => \^q\(4),
      I2 => \^q\(5),
      I3 => \^q\(6),
      O => r_CntCurr(6)
    );
\r_CntCurr[7]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF4000"
    )
        port map (
      I0 => \r_CntCurr[8]_i_2_n_0\,
      I1 => \^q\(5),
      I2 => \^q\(4),
      I3 => \^q\(6),
      I4 => \^q\(7),
      O => r_CntCurr(7)
    );
\r_CntCurr[8]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFFFFFF40000000"
    )
        port map (
      I0 => \r_CntCurr[8]_i_2_n_0\,
      I1 => \^q\(6),
      I2 => \^q\(4),
      I3 => \^q\(5),
      I4 => \^q\(7),
      I5 => \^q\(8),
      O => r_CntCurr(8)
    );
\r_CntCurr[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \^q\(1),
      I1 => \^q\(0),
      I2 => \^q\(3),
      I3 => \^q\(2),
      O => \r_CntCurr[8]_i_2_n_0\
    );
\r_CntCurr[9]_i_2__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFF1000EFFC1000"
    )
        port map (
      I0 => \r_CntCurr[9]_i_3__0_n_0\,
      I1 => \r_CntCurr[9]_i_4__0_n_0\,
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => \^q\(9),
      I5 => \r_CntCurr[9]_i_5_n_0\,
      O => r_CntCurr(9)
    );
\r_CntCurr[9]_i_3__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => \^q\(7),
      I1 => \^q\(5),
      I2 => \^q\(4),
      I3 => \^q\(6),
      I4 => \^q\(8),
      O => \r_CntCurr[9]_i_3__0_n_0\
    );
\r_CntCurr[9]_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \^q\(2),
      I1 => \^q\(3),
      O => \r_CntCurr[9]_i_4__0_n_0\
    );
\r_CntCurr[9]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \^q\(4),
      I1 => \^q\(7),
      I2 => \^q\(8),
      I3 => \^q\(6),
      I4 => \^q\(5),
      O => \r_CntCurr[9]_i_5_n_0\
    );
\r_CntCurr_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => E(0),
      D => r_CntCurr(0),
      Q => \^q\(0),
      R => iRst
    );
\r_CntCurr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => E(0),
      D => r_CntCurr(1),
      Q => \^q\(1),
      R => iRst
    );
\r_CntCurr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => E(0),
      D => r_CntCurr(2),
      Q => \^q\(2),
      R => iRst
    );
\r_CntCurr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => E(0),
      D => r_CntCurr(3),
      Q => \^q\(3),
      R => iRst
    );
\r_CntCurr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => E(0),
      D => r_CntCurr(4),
      Q => \^q\(4),
      R => iRst
    );
\r_CntCurr_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => E(0),
      D => r_CntCurr(5),
      Q => \^q\(5),
      R => iRst
    );
\r_CntCurr_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => E(0),
      D => r_CntCurr(6),
      Q => \^q\(6),
      R => iRst
    );
\r_CntCurr_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => E(0),
      D => r_CntCurr(7),
      Q => \^q\(7),
      R => iRst
    );
\r_CntCurr_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => E(0),
      D => r_CntCurr(8),
      Q => \^q\(8),
      R => iRst
    );
\r_CntCurr_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => E(0),
      D => r_CntCurr(9),
      Q => \^q\(9),
      R => iRst
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_Video_timings_0_0_Video_timings is
  port (
    Q : out STD_LOGIC_VECTOR ( 9 downto 0 );
    oCountH : out STD_LOGIC_VECTOR ( 9 downto 0 );
    oHS : out STD_LOGIC;
    oVS : out STD_LOGIC;
    iRst : in STD_LOGIC;
    iClk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_Video_timings_0_0_Video_timings : entity is "Video_timings";
end design_1_Video_timings_0_0_Video_timings;

architecture STRUCTURE of design_1_Video_timings_0_0_Video_timings is
  signal r_Enb : STD_LOGIC;
begin
Counter_H: entity work.design_1_Video_timings_0_0_Counter
     port map (
      E(0) => r_Enb,
      Q(9 downto 0) => oCountH(9 downto 0),
      iClk => iClk,
      iRst => iRst,
      oHS => oHS
    );
Counter_enable_V: entity work.design_1_Video_timings_0_0_Counter_enable
     port map (
      E(0) => r_Enb,
      Q(9 downto 0) => Q(9 downto 0),
      iClk => iClk,
      iRst => iRst,
      oVS => oVS
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_Video_timings_0_0 is
  port (
    iClk : in STD_LOGIC;
    iRst : in STD_LOGIC;
    oCountH : out STD_LOGIC_VECTOR ( 9 downto 0 );
    oCountV : out STD_LOGIC_VECTOR ( 9 downto 0 );
    oHS : out STD_LOGIC;
    oVS : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_Video_timings_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_Video_timings_0_0 : entity is "design_1_Video_timings_0_0,Video_timings,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_Video_timings_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_Video_timings_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_Video_timings_0_0 : entity is "Video_timings,Vivado 2025.2.1";
end design_1_Video_timings_0_0;

architecture STRUCTURE of design_1_Video_timings_0_0 is
begin
inst: entity work.design_1_Video_timings_0_0_Video_timings
     port map (
      Q(9 downto 0) => oCountV(9 downto 0),
      iClk => iClk,
      iRst => iRst,
      oCountH(9 downto 0) => oCountH(9 downto 0),
      oHS => oHS,
      oVS => oVS
    );
end STRUCTURE;
