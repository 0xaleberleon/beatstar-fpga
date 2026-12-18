-------------------------------------------------------
-- Práctica : Introducción al entornode diseño: simulación, síntesis e implementación
-- Fichero : bin2bcd.vhd
-- Autor : Alejandro Bermúdez de León
-- Fecha : 30-01-2026
-- Versión : 0.1
-- Histórico: 0.1 versión inicial
-------------------------------------------------------------------------------------
-- Descripción : Este módulo implementa la logica del conversor de binario a decimal
-------------------------------------------------------------------------------------


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bin2bcd is
  port(
        bin: in std_logic_vector(7 downto 0);
        bcd_u: out std_logic_vector(3 downto 0);
        bcd_d: out std_logic_vector(3 downto 0);
        bcd_c: out std_logic_vector(3 downto 0)
  	  );
end bin2bcd;


architecture algoritmo of bin2bcd is 
begin
  process(bin)
  
    -- Las variables se actualizan instantáneamente dentro del bucle 
    variable bcd_var : std_logic_vector(11 downto 0);
    variable bin_var : std_logic_vector(7 downto 0);
    
  begin
  
    bcd_var := (others => '0'); -- Inicialización necesaria
    bin_var := bin;

    for i in 0 to 7 loop
      -- 1. Comprobar y sumar 3 si el dígito es > 4 
      if bcd_var(3 downto 0) > "0100" then
        bcd_var(3 downto 0) := std_logic_vector(unsigned(bcd_var(3 downto 0)) + 3);
      end if;
      
      if bcd_var(7 downto 4) > "0100" then
        bcd_var(7 downto 4) := std_logic_vector(unsigned(bcd_var(7 downto 4)) + 3);
      end if;

      if bcd_var(11 downto 8) > "0100" then
        bcd_var(11 downto 8) := std_logic_vector(unsigned(bcd_var(11 downto 8)) + 3);
      end if;

      -- 2. Desplazamiento (Shift left) 
      bcd_var := bcd_var(10 downto 0) & bin_var(7);
      bin_var := bin_var(6 downto 0) & '0';
    end loop;

    -- Asignación final a las salidas (señales)
    bcd_u <= bcd_var(3 downto 0);
    bcd_d <= bcd_var(7 downto 4);
    bcd_c <= bcd_var(11 downto 8);
  end process;
end algoritmo;
