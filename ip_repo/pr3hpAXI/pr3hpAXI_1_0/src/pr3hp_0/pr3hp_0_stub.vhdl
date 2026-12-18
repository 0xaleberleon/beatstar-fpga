-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Fri Mar 27 11:48:21 2026
-- Host        : pcasic6 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub u:/ip_repo/pr3hpAXI/pr3hpAXI_1_0/src/pr3hp_0/pr3hp_0_stub.vhdl
-- Design      : pr3hp_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a100tcsg324-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pr3hp_0 is
  Port ( 
    b : out STD_LOGIC_VECTOR ( 3 downto 0 );
    clk100 : in STD_LOGIC;
    g : out STD_LOGIC_VECTOR ( 3 downto 0 );
    hsync : out STD_LOGIC;
    note0_track : in STD_LOGIC_VECTOR ( 1 downto 0 );
    note0_y : in STD_LOGIC_VECTOR ( 10 downto 0 );
    note1_track : in STD_LOGIC_VECTOR ( 1 downto 0 );
    note1_y : in STD_LOGIC_VECTOR ( 10 downto 0 );
    note2_track : in STD_LOGIC_VECTOR ( 1 downto 0 );
    note2_y : in STD_LOGIC_VECTOR ( 10 downto 0 );
    note3_track : in STD_LOGIC_VECTOR ( 1 downto 0 );
    note3_y : in STD_LOGIC_VECTOR ( 10 downto 0 );
    r : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rst_n : in STD_LOGIC;
    vsync : out STD_LOGIC
  );

end pr3hp_0;

architecture stub of pr3hp_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "b[3:0],clk100,g[3:0],hsync,note0_track[1:0],note0_y[10:0],note1_track[1:0],note1_y[10:0],note2_track[1:0],note2_y[10:0],note3_track[1:0],note3_y[10:0],r[3:0],rst_n,vsync";
attribute x_core_info : string;
attribute x_core_info of stub : architecture is "design_1,Vivado 2023.1";
begin
end;
