------------------------------------------------------------------------------------------
-- Práctica : Introducción al entornode diseño: simulación, síntesis e implementación
-- Fichero : bcd2sseg.vhd
-- Autor : Alejandro Bermúdez de León
-- Fecha : 11-02-2026
-- Versión : 0.1
-- Histórico: 0.1 versión inicial
------------------------------------------------------------------------------------------
-- Descripción : Este módulo implementa la integracón de todos los componenetes de la practica
------------------------------------------------------------------------------------------


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pr1hp is
     port(
     clk100 : in std_logic;
     rst_n : in std_logic;
     bin : in std_logic_vector(7 downto 0);
     an : out std_logic_vector(7 downto 0);
     sseg : out std_logic_vector(7 downto 0)
     );
end pr1hp;


architecture structural of pr1hp is

    signal sbcd_u, sbcd_c, sbcd_d: std_logic_vector(3 downto 0);
    signal s_sseg1, s_sseg2, s_sseg3: std_logic_vector(7 downto 0);

      begin
      
      bin2bcd_unit: entity work.bin2bcd port map(bin=>bin, bcd_u=>sbcd_u, bcd_c=>sbcd_c, bcd_d=>sbcd_d);
      
      bcd2sseg_unit1: entity work.bcd2sseg port map(bcd=>sbcd_u, sseg=>s_sseg1);
      bcd2sseg_unit2: entity work.bcd2sseg port map(bcd=>sbcd_d, sseg=>s_sseg2);
      bcd2sseg_unit3: entity work.bcd2sseg port map(bcd=>sbcd_c, sseg=>s_sseg3);

      sseg2disp_unit: entity work.sseg2disp port map(clk100=>clk100, rst_n=>rst_n, sseg0=>s_sseg1, sseg1=>s_sseg2,sseg2=>s_sseg3, sseg3=>"11111111", sseg4 =>"11111111",sseg5=>"11111111", sseg6=>"11111111", sseg7=>"11111111", an=>an, sseg=>sseg);
      
end structural ;
