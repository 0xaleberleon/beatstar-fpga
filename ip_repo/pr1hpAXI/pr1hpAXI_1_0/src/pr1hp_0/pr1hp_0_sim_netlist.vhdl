-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon May 11 11:43:33 2026
-- Host        : pcasic6 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim u:/ip_repo/pr1hpAXI/pr1hpAXI_1_0/src/pr1hp_0/pr1hp_0_sim_netlist.vhdl
-- Design      : pr1hp_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a100tcsg324-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pr1hp_0_sseg2disp is
  port (
    an : out STD_LOGIC_VECTOR ( 7 downto 0 );
    sseg : out STD_LOGIC_VECTOR ( 6 downto 0 );
    rst_n : in STD_LOGIC;
    clk100 : in STD_LOGIC;
    bin : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of pr1hp_0_sseg2disp : entity is "sseg2disp";
end pr1hp_0_sseg2disp;

architecture STRUCTURE of pr1hp_0_sseg2disp is
  signal \an[3]_i_1_n_0\ : STD_LOGIC;
  signal \an[4]_i_1_n_0\ : STD_LOGIC;
  signal \an[5]_i_1_n_0\ : STD_LOGIC;
  signal \an[6]_i_1_n_0\ : STD_LOGIC;
  signal \an[7]_i_1_n_0\ : STD_LOGIC;
  signal \an[7]_i_2_n_0\ : STD_LOGIC;
  signal an_count : STD_LOGIC;
  signal \an_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \an_count[1]_i_1_n_0\ : STD_LOGIC;
  signal \an_count[2]_i_1_n_0\ : STD_LOGIC;
  signal \an_count[2]_i_3_n_0\ : STD_LOGIC;
  signal \an_count[2]_i_4_n_0\ : STD_LOGIC;
  signal \an_count[2]_i_5_n_0\ : STD_LOGIC;
  signal \an_count_reg_n_0_[0]\ : STD_LOGIC;
  signal \an_count_reg_n_0_[1]\ : STD_LOGIC;
  signal \an_count_reg_n_0_[2]\ : STD_LOGIC;
  signal \refresh_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \refresh_count[0]_i_3_n_0\ : STD_LOGIC;
  signal refresh_count_reg : STD_LOGIC_VECTOR ( 16 downto 0 );
  signal \refresh_count_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \refresh_count_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \refresh_count_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \refresh_count_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \refresh_count_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \refresh_count_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \refresh_count_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \refresh_count_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \refresh_count_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \refresh_count_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \refresh_count_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \refresh_count_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \refresh_count_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \refresh_count_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \refresh_count_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \refresh_count_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \refresh_count_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \refresh_count_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \refresh_count_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \refresh_count_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \refresh_count_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \refresh_count_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \refresh_count_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \refresh_count_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \refresh_count_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \refresh_count_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \refresh_count_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \refresh_count_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \refresh_count_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \refresh_count_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \refresh_count_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \refresh_count_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \refresh_count_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \sseg[1]_i_1_n_0\ : STD_LOGIC;
  signal \sseg[1]_i_3_n_0\ : STD_LOGIC;
  signal \sseg[1]_i_4_n_0\ : STD_LOGIC;
  signal \sseg[1]_i_5_n_0\ : STD_LOGIC;
  signal \sseg[1]_i_6_n_0\ : STD_LOGIC;
  signal \sseg[1]_i_7_n_0\ : STD_LOGIC;
  signal \sseg[1]_i_8_n_0\ : STD_LOGIC;
  signal \sseg[2]_i_1_n_0\ : STD_LOGIC;
  signal \sseg[2]_i_3_n_0\ : STD_LOGIC;
  signal \sseg[2]_i_4_n_0\ : STD_LOGIC;
  signal \sseg[2]_i_5_n_0\ : STD_LOGIC;
  signal \sseg[2]_i_6_n_0\ : STD_LOGIC;
  signal \sseg[2]_i_7_n_0\ : STD_LOGIC;
  signal \sseg[2]_i_8_n_0\ : STD_LOGIC;
  signal \sseg[3]_i_1_n_0\ : STD_LOGIC;
  signal \sseg[3]_i_3_n_0\ : STD_LOGIC;
  signal \sseg[3]_i_4_n_0\ : STD_LOGIC;
  signal \sseg[3]_i_5_n_0\ : STD_LOGIC;
  signal \sseg[4]_i_1_n_0\ : STD_LOGIC;
  signal \sseg[4]_i_3_n_0\ : STD_LOGIC;
  signal \sseg[4]_i_4_n_0\ : STD_LOGIC;
  signal \sseg[4]_i_5_n_0\ : STD_LOGIC;
  signal \sseg[4]_i_6_n_0\ : STD_LOGIC;
  signal \sseg[4]_i_7_n_0\ : STD_LOGIC;
  signal \sseg[5]_i_1_n_0\ : STD_LOGIC;
  signal \sseg[5]_i_3_n_0\ : STD_LOGIC;
  signal \sseg[5]_i_4_n_0\ : STD_LOGIC;
  signal \sseg[5]_i_5_n_0\ : STD_LOGIC;
  signal \sseg[5]_i_6_n_0\ : STD_LOGIC;
  signal \sseg[6]_i_1_n_0\ : STD_LOGIC;
  signal \sseg[6]_i_2_n_0\ : STD_LOGIC;
  signal \sseg[6]_i_3_n_0\ : STD_LOGIC;
  signal \sseg[6]_i_4_n_0\ : STD_LOGIC;
  signal \sseg[6]_i_5_n_0\ : STD_LOGIC;
  signal \sseg[7]_i_10_n_0\ : STD_LOGIC;
  signal \sseg[7]_i_1_n_0\ : STD_LOGIC;
  signal \sseg[7]_i_3_n_0\ : STD_LOGIC;
  signal \sseg[7]_i_4_n_0\ : STD_LOGIC;
  signal \sseg[7]_i_5_n_0\ : STD_LOGIC;
  signal \sseg[7]_i_6_n_0\ : STD_LOGIC;
  signal \sseg[7]_i_7_n_0\ : STD_LOGIC;
  signal \sseg[7]_i_8_n_0\ : STD_LOGIC;
  signal \sseg[7]_i_9_n_0\ : STD_LOGIC;
  signal \sseg_reg[1]_i_2_n_0\ : STD_LOGIC;
  signal \sseg_reg[2]_i_2_n_0\ : STD_LOGIC;
  signal \sseg_reg[3]_i_2_n_0\ : STD_LOGIC;
  signal \sseg_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \sseg_reg[5]_i_2_n_0\ : STD_LOGIC;
  signal \sseg_reg[7]_i_2_n_0\ : STD_LOGIC;
  signal \NLW_refresh_count_reg[16]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_refresh_count_reg[16]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \an[5]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \an[6]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \an[7]_i_2\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \an_count[0]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \an_count[1]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \an_count[2]_i_1\ : label is "soft_lutpair0";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \refresh_count_reg[0]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \refresh_count_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \refresh_count_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \refresh_count_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \refresh_count_reg[8]_i_1\ : label is 11;
  attribute SOFT_HLUTNM of \sseg[1]_i_3\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \sseg[2]_i_3\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \sseg[3]_i_3\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \sseg[5]_i_4\ : label is "soft_lutpair3";
begin
\an[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \an_count_reg_n_0_[2]\,
      I1 => rst_n,
      O => \an[3]_i_1_n_0\
    );
\an[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \an_count_reg_n_0_[1]\,
      I1 => \an_count_reg_n_0_[0]\,
      O => \an[4]_i_1_n_0\
    );
\an[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \an_count_reg_n_0_[1]\,
      I1 => \an_count_reg_n_0_[0]\,
      O => \an[5]_i_1_n_0\
    );
\an[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \an_count_reg_n_0_[0]\,
      I1 => \an_count_reg_n_0_[1]\,
      O => \an[6]_i_1_n_0\
    );
\an[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => rst_n,
      I1 => \an_count_reg_n_0_[2]\,
      O => \an[7]_i_1_n_0\
    );
\an[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \an_count_reg_n_0_[1]\,
      I1 => \an_count_reg_n_0_[0]\,
      O => \an[7]_i_2_n_0\
    );
\an_count[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"60"
    )
        port map (
      I0 => \an_count_reg_n_0_[0]\,
      I1 => an_count,
      I2 => rst_n,
      O => \an_count[0]_i_1_n_0\
    );
\an_count[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6A00"
    )
        port map (
      I0 => \an_count_reg_n_0_[1]\,
      I1 => an_count,
      I2 => \an_count_reg_n_0_[0]\,
      I3 => rst_n,
      O => \an_count[1]_i_1_n_0\
    );
\an_count[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAA0000"
    )
        port map (
      I0 => \an_count_reg_n_0_[2]\,
      I1 => an_count,
      I2 => \an_count_reg_n_0_[0]\,
      I3 => \an_count_reg_n_0_[1]\,
      I4 => rst_n,
      O => \an_count[2]_i_1_n_0\
    );
\an_count[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000200"
    )
        port map (
      I0 => \an_count[2]_i_3_n_0\,
      I1 => \an_count[2]_i_4_n_0\,
      I2 => \an_count[2]_i_5_n_0\,
      I3 => refresh_count_reg(4),
      I4 => refresh_count_reg(5),
      I5 => refresh_count_reg(14),
      O => an_count
    );
\an_count[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0400000000000000"
    )
        port map (
      I0 => refresh_count_reg(6),
      I1 => refresh_count_reg(0),
      I2 => refresh_count_reg(8),
      I3 => refresh_count_reg(9),
      I4 => refresh_count_reg(16),
      I5 => refresh_count_reg(10),
      O => \an_count[2]_i_3_n_0\
    );
\an_count[2]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFDF"
    )
        port map (
      I0 => refresh_count_reg(7),
      I1 => refresh_count_reg(12),
      I2 => refresh_count_reg(1),
      I3 => refresh_count_reg(13),
      O => \an_count[2]_i_4_n_0\
    );
\an_count[2]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DFFF"
    )
        port map (
      I0 => refresh_count_reg(2),
      I1 => refresh_count_reg(11),
      I2 => refresh_count_reg(15),
      I3 => refresh_count_reg(3),
      O => \an_count[2]_i_5_n_0\
    );
\an_count_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \an_count[0]_i_1_n_0\,
      Q => \an_count_reg_n_0_[0]\,
      R => '0'
    );
\an_count_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \an_count[1]_i_1_n_0\,
      Q => \an_count_reg_n_0_[1]\,
      R => '0'
    );
\an_count_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \an_count[2]_i_1_n_0\,
      Q => \an_count_reg_n_0_[2]\,
      R => '0'
    );
\an_reg[0]\: unisim.vcomponents.FDSE
     port map (
      C => clk100,
      CE => rst_n,
      D => \an[4]_i_1_n_0\,
      Q => an(0),
      S => \an[3]_i_1_n_0\
    );
\an_reg[1]\: unisim.vcomponents.FDSE
     port map (
      C => clk100,
      CE => rst_n,
      D => \an[5]_i_1_n_0\,
      Q => an(1),
      S => \an[3]_i_1_n_0\
    );
\an_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => clk100,
      CE => rst_n,
      D => \an[6]_i_1_n_0\,
      Q => an(2),
      S => \an[3]_i_1_n_0\
    );
\an_reg[3]\: unisim.vcomponents.FDSE
     port map (
      C => clk100,
      CE => rst_n,
      D => \an[7]_i_2_n_0\,
      Q => an(3),
      S => \an[3]_i_1_n_0\
    );
\an_reg[4]\: unisim.vcomponents.FDSE
     port map (
      C => clk100,
      CE => rst_n,
      D => \an[4]_i_1_n_0\,
      Q => an(4),
      S => \an[7]_i_1_n_0\
    );
\an_reg[5]\: unisim.vcomponents.FDSE
     port map (
      C => clk100,
      CE => rst_n,
      D => \an[5]_i_1_n_0\,
      Q => an(5),
      S => \an[7]_i_1_n_0\
    );
\an_reg[6]\: unisim.vcomponents.FDSE
     port map (
      C => clk100,
      CE => rst_n,
      D => \an[6]_i_1_n_0\,
      Q => an(6),
      S => \an[7]_i_1_n_0\
    );
\an_reg[7]\: unisim.vcomponents.FDSE
     port map (
      C => clk100,
      CE => rst_n,
      D => \an[7]_i_2_n_0\,
      Q => an(7),
      S => \an[7]_i_1_n_0\
    );
\refresh_count[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => an_count,
      I1 => rst_n,
      O => \refresh_count[0]_i_1_n_0\
    );
\refresh_count[0]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => refresh_count_reg(0),
      O => \refresh_count[0]_i_3_n_0\
    );
\refresh_count_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[0]_i_2_n_7\,
      Q => refresh_count_reg(0),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \refresh_count_reg[0]_i_2_n_0\,
      CO(2) => \refresh_count_reg[0]_i_2_n_1\,
      CO(1) => \refresh_count_reg[0]_i_2_n_2\,
      CO(0) => \refresh_count_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \refresh_count_reg[0]_i_2_n_4\,
      O(2) => \refresh_count_reg[0]_i_2_n_5\,
      O(1) => \refresh_count_reg[0]_i_2_n_6\,
      O(0) => \refresh_count_reg[0]_i_2_n_7\,
      S(3 downto 1) => refresh_count_reg(3 downto 1),
      S(0) => \refresh_count[0]_i_3_n_0\
    );
\refresh_count_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[8]_i_1_n_5\,
      Q => refresh_count_reg(10),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[8]_i_1_n_4\,
      Q => refresh_count_reg(11),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[12]_i_1_n_7\,
      Q => refresh_count_reg(12),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \refresh_count_reg[8]_i_1_n_0\,
      CO(3) => \refresh_count_reg[12]_i_1_n_0\,
      CO(2) => \refresh_count_reg[12]_i_1_n_1\,
      CO(1) => \refresh_count_reg[12]_i_1_n_2\,
      CO(0) => \refresh_count_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \refresh_count_reg[12]_i_1_n_4\,
      O(2) => \refresh_count_reg[12]_i_1_n_5\,
      O(1) => \refresh_count_reg[12]_i_1_n_6\,
      O(0) => \refresh_count_reg[12]_i_1_n_7\,
      S(3 downto 0) => refresh_count_reg(15 downto 12)
    );
\refresh_count_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[12]_i_1_n_6\,
      Q => refresh_count_reg(13),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[12]_i_1_n_5\,
      Q => refresh_count_reg(14),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[12]_i_1_n_4\,
      Q => refresh_count_reg(15),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[16]_i_1_n_7\,
      Q => refresh_count_reg(16),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \refresh_count_reg[12]_i_1_n_0\,
      CO(3 downto 0) => \NLW_refresh_count_reg[16]_i_1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_refresh_count_reg[16]_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => \refresh_count_reg[16]_i_1_n_7\,
      S(3 downto 1) => B"000",
      S(0) => refresh_count_reg(16)
    );
\refresh_count_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[0]_i_2_n_6\,
      Q => refresh_count_reg(1),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[0]_i_2_n_5\,
      Q => refresh_count_reg(2),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[0]_i_2_n_4\,
      Q => refresh_count_reg(3),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[4]_i_1_n_7\,
      Q => refresh_count_reg(4),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \refresh_count_reg[0]_i_2_n_0\,
      CO(3) => \refresh_count_reg[4]_i_1_n_0\,
      CO(2) => \refresh_count_reg[4]_i_1_n_1\,
      CO(1) => \refresh_count_reg[4]_i_1_n_2\,
      CO(0) => \refresh_count_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \refresh_count_reg[4]_i_1_n_4\,
      O(2) => \refresh_count_reg[4]_i_1_n_5\,
      O(1) => \refresh_count_reg[4]_i_1_n_6\,
      O(0) => \refresh_count_reg[4]_i_1_n_7\,
      S(3 downto 0) => refresh_count_reg(7 downto 4)
    );
\refresh_count_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[4]_i_1_n_6\,
      Q => refresh_count_reg(5),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[4]_i_1_n_5\,
      Q => refresh_count_reg(6),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[4]_i_1_n_4\,
      Q => refresh_count_reg(7),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[8]_i_1_n_7\,
      Q => refresh_count_reg(8),
      R => \refresh_count[0]_i_1_n_0\
    );
\refresh_count_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \refresh_count_reg[4]_i_1_n_0\,
      CO(3) => \refresh_count_reg[8]_i_1_n_0\,
      CO(2) => \refresh_count_reg[8]_i_1_n_1\,
      CO(1) => \refresh_count_reg[8]_i_1_n_2\,
      CO(0) => \refresh_count_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \refresh_count_reg[8]_i_1_n_4\,
      O(2) => \refresh_count_reg[8]_i_1_n_5\,
      O(1) => \refresh_count_reg[8]_i_1_n_6\,
      O(0) => \refresh_count_reg[8]_i_1_n_7\,
      S(3 downto 0) => refresh_count_reg(11 downto 8)
    );
\refresh_count_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk100,
      CE => '1',
      D => \refresh_count_reg[8]_i_1_n_6\,
      Q => refresh_count_reg(9),
      R => \refresh_count[0]_i_1_n_0\
    );
\sseg[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FCFFBBBBFCFF8888"
    )
        port map (
      I0 => \sseg_reg[1]_i_2_n_0\,
      I1 => \an_count_reg_n_0_[0]\,
      I2 => \sseg[1]_i_3_n_0\,
      I3 => bin(7),
      I4 => \an_count_reg_n_0_[1]\,
      I5 => \sseg[1]_i_4_n_0\,
      O => \sseg[1]_i_1_n_0\
    );
\sseg[1]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0F1F"
    )
        port map (
      I0 => bin(5),
      I1 => bin(3),
      I2 => bin(6),
      I3 => bin(4),
      O => \sseg[1]_i_3_n_0\
    );
\sseg[1]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \sseg[1]_i_7_n_0\,
      I1 => \sseg[1]_i_8_n_0\,
      I2 => bin(0),
      I3 => \sseg[7]_i_7_n_0\,
      I4 => bin(1),
      I5 => \sseg[7]_i_8_n_0\,
      O => \sseg[1]_i_4_n_0\
    );
\sseg[1]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0626747000099111"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(2),
      I4 => bin(4),
      I5 => bin(6),
      O => \sseg[1]_i_5_n_0\
    );
\sseg[1]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0675267000910991"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(4),
      I4 => bin(2),
      I5 => bin(6),
      O => \sseg[1]_i_6_n_0\
    );
\sseg[1]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4969924992499692"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(4),
      I4 => bin(2),
      I5 => bin(6),
      O => \sseg[1]_i_7_n_0\
    );
\sseg[1]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2496692469244969"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(4),
      I4 => bin(6),
      I5 => bin(2),
      O => \sseg[1]_i_8_n_0\
    );
\sseg[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFCBBBBFFFC8888"
    )
        port map (
      I0 => \sseg_reg[2]_i_2_n_0\,
      I1 => \an_count_reg_n_0_[0]\,
      I2 => \sseg[2]_i_3_n_0\,
      I3 => bin(7),
      I4 => \an_count_reg_n_0_[1]\,
      I5 => \sseg[2]_i_4_n_0\,
      O => \sseg[2]_i_1_n_0\
    );
\sseg[2]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CCC80000"
    )
        port map (
      I0 => bin(2),
      I1 => bin(6),
      I2 => bin(4),
      I3 => bin(3),
      I4 => bin(5),
      O => \sseg[2]_i_3_n_0\
    );
\sseg[2]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \sseg[2]_i_7_n_0\,
      I1 => \sseg[2]_i_8_n_0\,
      I2 => bin(0),
      I3 => \sseg[7]_i_8_n_0\,
      I4 => bin(1),
      I5 => \sseg[7]_i_9_n_0\,
      O => \sseg[2]_i_4_n_0\
    );
\sseg[2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6664998811199266"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(2),
      I3 => bin(3),
      I4 => bin(4),
      I5 => bin(6),
      O => \sseg[2]_i_5_n_0\
    );
\sseg[2]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"66D91196669819B6"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(4),
      I4 => bin(6),
      I5 => bin(2),
      O => \sseg[2]_i_6_n_0\
    );
\sseg[2]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"69DBDB966D6969DB"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(6),
      I4 => bin(2),
      I5 => bin(4),
      O => \sseg[2]_i_7_n_0\
    );
\sseg[2]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B6966DB66DB6696D"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(4),
      I4 => bin(6),
      I5 => bin(2),
      O => \sseg[2]_i_8_n_0\
    );
\sseg[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FCBBFCBBFCBBFC88"
    )
        port map (
      I0 => \sseg_reg[3]_i_2_n_0\,
      I1 => \an_count_reg_n_0_[0]\,
      I2 => \sseg[7]_i_3_n_0\,
      I3 => \an_count_reg_n_0_[1]\,
      I4 => \sseg[3]_i_3_n_0\,
      I5 => bin(0),
      O => \sseg[3]_i_1_n_0\
    );
\sseg[3]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sseg[7]_i_9_n_0\,
      I1 => bin(1),
      I2 => \sseg[7]_i_10_n_0\,
      O => \sseg[3]_i_3_n_0\
    );
\sseg[3]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9EAC266F9296F664"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(2),
      I4 => bin(6),
      I5 => bin(4),
      O => \sseg[3]_i_4_n_0\
    );
\sseg[3]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9EDBB6F6BE966FF6"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(4),
      I4 => bin(6),
      I5 => bin(2),
      O => \sseg[3]_i_5_n_0\
    );
\sseg[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFAEFEFFFFAEAEA"
    )
        port map (
      I0 => \an_count_reg_n_0_[2]\,
      I1 => \sseg_reg[4]_i_2_n_0\,
      I2 => \an_count_reg_n_0_[0]\,
      I3 => \sseg[7]_i_3_n_0\,
      I4 => \an_count_reg_n_0_[1]\,
      I5 => \sseg[4]_i_3_n_0\,
      O => \sseg[4]_i_1_n_0\
    );
\sseg[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \sseg[4]_i_6_n_0\,
      I1 => \sseg[4]_i_7_n_0\,
      I2 => bin(0),
      I3 => \sseg[7]_i_9_n_0\,
      I4 => bin(1),
      I5 => \sseg[7]_i_10_n_0\,
      O => \sseg[4]_i_3_n_0\
    );
\sseg[4]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1EAC020F1216F040"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(2),
      I4 => bin(6),
      I5 => bin(4),
      O => \sseg[4]_i_4_n_0\
    );
\sseg[4]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1E5380F03E160BD0"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(4),
      I4 => bin(6),
      I5 => bin(2),
      O => \sseg[4]_i_5_n_0\
    );
\sseg[4]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4DFBB24DB24DDFB2"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(4),
      I4 => bin(2),
      I5 => bin(6),
      O => \sseg[4]_i_6_n_0\
    );
\sseg[4]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"24DFFB24FB244DFB"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(4),
      I4 => bin(2),
      I5 => bin(6),
      O => \sseg[4]_i_7_n_0\
    );
\sseg[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC88FC88FCBBFC88"
    )
        port map (
      I0 => \sseg_reg[5]_i_2_n_0\,
      I1 => \an_count_reg_n_0_[0]\,
      I2 => \sseg[5]_i_3_n_0\,
      I3 => \an_count_reg_n_0_[1]\,
      I4 => \sseg[5]_i_4_n_0\,
      I5 => bin(0),
      O => \sseg[5]_i_1_n_0\
    );
\sseg[5]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAA80000"
    )
        port map (
      I0 => bin(6),
      I1 => bin(4),
      I2 => bin(3),
      I3 => bin(5),
      I4 => bin(7),
      O => \sseg[5]_i_3_n_0\
    );
\sseg[5]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sseg[7]_i_8_n_0\,
      I1 => bin(1),
      I2 => \sseg[7]_i_9_n_0\,
      O => \sseg[5]_i_4_n_0\
    );
\sseg[5]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6011401008000802"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(6),
      I4 => bin(2),
      I5 => bin(4),
      O => \sseg[5]_i_5_n_0\
    );
\sseg[5]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6001401000000800"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(6),
      I4 => bin(2),
      I5 => bin(4),
      O => \sseg[5]_i_6_n_0\
    );
\sseg[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFE2FFFFFFE20000"
    )
        port map (
      I0 => \sseg[6]_i_2_n_0\,
      I1 => bin(1),
      I2 => \sseg[6]_i_3_n_0\,
      I3 => \an_count_reg_n_0_[1]\,
      I4 => \an_count_reg_n_0_[0]\,
      I5 => \sseg[6]_i_4_n_0\,
      O => \sseg[6]_i_1_n_0\
    );
\sseg[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80005A20000540A0"
    )
        port map (
      I0 => bin(7),
      I1 => bin(2),
      I2 => bin(5),
      I3 => bin(4),
      I4 => bin(6),
      I5 => bin(3),
      O => \sseg[6]_i_2_n_0\
    );
\sseg[6]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8060806000680148"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(4),
      I3 => bin(6),
      I4 => bin(2),
      I5 => bin(3),
      O => \sseg[6]_i_3_n_0\
    );
\sseg[6]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FCE230E2"
    )
        port map (
      I0 => \sseg[6]_i_5_n_0\,
      I1 => bin(1),
      I2 => \sseg[7]_i_10_n_0\,
      I3 => bin(0),
      I4 => \sseg[7]_i_9_n_0\,
      I5 => \an_count_reg_n_0_[1]\,
      O => \sseg[6]_i_4_n_0\
    );
\sseg[6]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0420204992040420"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(2),
      I4 => bin(6),
      I5 => bin(4),
      O => \sseg[6]_i_5_n_0\
    );
\sseg[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFAEFEFFFFAEAEA"
    )
        port map (
      I0 => \an_count_reg_n_0_[2]\,
      I1 => \sseg_reg[7]_i_2_n_0\,
      I2 => \an_count_reg_n_0_[0]\,
      I3 => \sseg[7]_i_3_n_0\,
      I4 => \an_count_reg_n_0_[1]\,
      I5 => \sseg[7]_i_4_n_0\,
      O => \sseg[7]_i_1_n_0\
    );
\sseg[7]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4920004900499200"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(4),
      I4 => bin(2),
      I5 => bin(6),
      O => \sseg[7]_i_10_n_0\
    );
\sseg[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5A5A5A4A0A0A0AAA"
    )
        port map (
      I0 => bin(7),
      I1 => bin(2),
      I2 => bin(6),
      I3 => bin(4),
      I4 => bin(3),
      I5 => bin(5),
      O => \sseg[7]_i_3_n_0\
    );
\sseg[7]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \sseg[7]_i_7_n_0\,
      I1 => \sseg[7]_i_8_n_0\,
      I2 => bin(0),
      I3 => \sseg[7]_i_9_n_0\,
      I4 => bin(1),
      I5 => \sseg[7]_i_10_n_0\,
      O => \sseg[7]_i_4_n_0\
    );
\sseg[7]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0EAC020700007040"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(2),
      I4 => bin(6),
      I5 => bin(4),
      O => \sseg[7]_i_5_n_0\
    );
\sseg[7]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0E2E000340007050"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(2),
      I4 => bin(6),
      I5 => bin(4),
      O => \sseg[7]_i_6_n_0\
    );
\sseg[7]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0092920449000092"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(3),
      I3 => bin(2),
      I4 => bin(6),
      I5 => bin(4),
      O => \sseg[7]_i_7_n_0\
    );
\sseg[7]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2440022409904009"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(2),
      I3 => bin(6),
      I4 => bin(4),
      I5 => bin(3),
      O => \sseg[7]_i_8_n_0\
    );
\sseg[7]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9002099024400224"
    )
        port map (
      I0 => bin(7),
      I1 => bin(5),
      I2 => bin(6),
      I3 => bin(2),
      I4 => bin(4),
      I5 => bin(3),
      O => \sseg[7]_i_9_n_0\
    );
\sseg_reg[1]\: unisim.vcomponents.FDSE
     port map (
      C => clk100,
      CE => rst_n,
      D => \sseg[1]_i_1_n_0\,
      Q => sseg(0),
      S => \an[3]_i_1_n_0\
    );
\sseg_reg[1]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \sseg[1]_i_5_n_0\,
      I1 => \sseg[1]_i_6_n_0\,
      O => \sseg_reg[1]_i_2_n_0\,
      S => bin(1)
    );
\sseg_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => clk100,
      CE => rst_n,
      D => \sseg[2]_i_1_n_0\,
      Q => sseg(1),
      S => \an[3]_i_1_n_0\
    );
\sseg_reg[2]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \sseg[2]_i_5_n_0\,
      I1 => \sseg[2]_i_6_n_0\,
      O => \sseg_reg[2]_i_2_n_0\,
      S => bin(1)
    );
\sseg_reg[3]\: unisim.vcomponents.FDSE
     port map (
      C => clk100,
      CE => rst_n,
      D => \sseg[3]_i_1_n_0\,
      Q => sseg(2),
      S => \an[3]_i_1_n_0\
    );
\sseg_reg[3]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \sseg[3]_i_4_n_0\,
      I1 => \sseg[3]_i_5_n_0\,
      O => \sseg_reg[3]_i_2_n_0\,
      S => bin(1)
    );
\sseg_reg[4]\: unisim.vcomponents.FDSE
     port map (
      C => clk100,
      CE => rst_n,
      D => \sseg[4]_i_1_n_0\,
      Q => sseg(3),
      S => '0'
    );
\sseg_reg[4]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \sseg[4]_i_4_n_0\,
      I1 => \sseg[4]_i_5_n_0\,
      O => \sseg_reg[4]_i_2_n_0\,
      S => bin(1)
    );
\sseg_reg[5]\: unisim.vcomponents.FDSE
     port map (
      C => clk100,
      CE => rst_n,
      D => \sseg[5]_i_1_n_0\,
      Q => sseg(4),
      S => \an[3]_i_1_n_0\
    );
\sseg_reg[5]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \sseg[5]_i_5_n_0\,
      I1 => \sseg[5]_i_6_n_0\,
      O => \sseg_reg[5]_i_2_n_0\,
      S => bin(1)
    );
\sseg_reg[6]\: unisim.vcomponents.FDSE
     port map (
      C => clk100,
      CE => rst_n,
      D => \sseg[6]_i_1_n_0\,
      Q => sseg(5),
      S => \an[3]_i_1_n_0\
    );
\sseg_reg[7]\: unisim.vcomponents.FDSE
     port map (
      C => clk100,
      CE => rst_n,
      D => \sseg[7]_i_1_n_0\,
      Q => sseg(6),
      S => '0'
    );
\sseg_reg[7]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \sseg[7]_i_5_n_0\,
      I1 => \sseg[7]_i_6_n_0\,
      O => \sseg_reg[7]_i_2_n_0\,
      S => bin(1)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pr1hp_0_pr1hp is
  port (
    an : out STD_LOGIC_VECTOR ( 7 downto 0 );
    sseg : out STD_LOGIC_VECTOR ( 6 downto 0 );
    rst_n : in STD_LOGIC;
    clk100 : in STD_LOGIC;
    bin : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of pr1hp_0_pr1hp : entity is "pr1hp";
end pr1hp_0_pr1hp;

architecture STRUCTURE of pr1hp_0_pr1hp is
begin
sseg2disp_unit: entity work.pr1hp_0_sseg2disp
     port map (
      an(7 downto 0) => an(7 downto 0),
      bin(7 downto 0) => bin(7 downto 0),
      clk100 => clk100,
      rst_n => rst_n,
      sseg(6 downto 0) => sseg(6 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity pr1hp_0 is
  port (
    clk100 : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    bin : in STD_LOGIC_VECTOR ( 7 downto 0 );
    an : out STD_LOGIC_VECTOR ( 7 downto 0 );
    sseg : out STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of pr1hp_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of pr1hp_0 : entity is "pr1hp_0,pr1hp,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of pr1hp_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of pr1hp_0 : entity is "package_project";
  attribute x_core_info : string;
  attribute x_core_info of pr1hp_0 : entity is "pr1hp,Vivado 2023.1";
end pr1hp_0;

architecture STRUCTURE of pr1hp_0 is
  signal \<const1>\ : STD_LOGIC;
  signal \^sseg\ : STD_LOGIC_VECTOR ( 7 downto 1 );
  attribute x_interface_info : string;
  attribute x_interface_info of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
  sseg(7 downto 1) <= \^sseg\(7 downto 1);
  sseg(0) <= \<const1>\;
U0: entity work.pr1hp_0_pr1hp
     port map (
      an(7 downto 0) => an(7 downto 0),
      bin(7 downto 0) => bin(7 downto 0),
      clk100 => clk100,
      rst_n => rst_n,
      sseg(6 downto 0) => \^sseg\(7 downto 1)
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
end STRUCTURE;
