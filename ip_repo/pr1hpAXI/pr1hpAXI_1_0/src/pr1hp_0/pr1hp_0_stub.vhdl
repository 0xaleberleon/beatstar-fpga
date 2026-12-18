-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon May 11 11:43:33 2026
-- Host        : pcasic6 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub u:/ip_repo/pr1hpAXI/pr1hpAXI_1_0/src/pr1hp_0/pr1hp_0_stub.vhdl
-- Design      : pr1hp_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a100tcsg324-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pr1hp_0 is
  Port ( 
    clk100 : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    bin : in STD_LOGIC_VECTOR ( 7 downto 0 );
    an : out STD_LOGIC_VECTOR ( 7 downto 0 );
    sseg : out STD_LOGIC_VECTOR ( 7 downto 0 )
  );

end pr1hp_0;

architecture stub of pr1hp_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk100,rst_n,bin[7:0],an[7:0],sseg[7:0]";
attribute x_core_info : string;
attribute x_core_info of stub : architecture is "pr1hp,Vivado 2023.1";
begin
end;
