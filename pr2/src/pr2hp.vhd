-----------------------------------------------------------------------------------------------
-- Práctica : Introducción al entorno de diseño: simulación, síntesis e implementación
-- Fichero : pr2hp.vhd
-- Autor : Alejandro Bermúdez de León
-- Fecha : 22-02-2026
-- Versión : 0.1
-- Histórico: 0.1 versión inicial
-----------------------------------------------------------------------------------------------
-- Descripción : Este módulo implementa la integracón de todos los componenetes de la practica2 
-----------------------------------------------------------------------------------------------


library ieee;
use ieee.std_logic_1164.all;

entity pr2hp is
    generic(N: integer := 8);
     port(
     clk100 : in std_logic;
     rst_n : in std_logic;
     f : in std_logic_vector(N-1 downto 0);
     sout : out std_logic;
     );
end pr2hp;


architecture structural of pr2hp is

    assert (N >= 2 and N <= 8) report "Error: N fuera de rango" severity failure;

      begin
      
      pulsegen_unit: entity work.pulsegen port map(clk100=>clk100, rst_n=>rst_n, f=>f, sout=>sout);
      
      
end structural ;