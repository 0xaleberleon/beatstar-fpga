--------------------------------------------------------------------
--             Universidad de Las Palmas de Gran Canaria
--        Escuela de Ingeniería de Telecomunicación y Electrónica
--       Grado en Ingenieria en Tecnologias de la Telecomunicación
--                  3º curso - Hardware Programable
--
-- Archivo:     vga_test.vhd
--
-- Descripcion: Módulo que muestra en el monitor un  patrón de 
--              colores. Diseñado para facilitar la verificación 
--              del bloque funcional vgacontroller.
-- 
-- Historial:
--    v0_1: version inicial
--------------------------------------------------------------------

library ieee;
use ieee.std_Logic_1164.all;
use ieee.numeric_std.all;

entity vgatest is
  port(
       video_on : in std_logic;
       px_x     : in std_logic_vector(10 downto 0);
       px_y     : in std_logic_vector(10 downto 0);   
       r        : out std_logic_vector(3 downto 0);
       g        : out std_logic_vector(3 downto 0);
       b        : out std_logic_vector(3 downto 0)
  );
end entity;

architecture test of vgatest is
   type rgb_color_bars is array(0 to 7) of std_logic_vector(3 downto 0);
   constant r_color_bars: rgb_color_bars := (x"F", x"F", x"0", x"0", x"F", x"F", x"0", x"0");
   constant g_color_bars: rgb_color_bars := (x"F", x"F", x"F", x"F", x"0", x"0", x"0", x"0");
   constant b_color_bars: rgb_color_bars := (x"F", x"0", x"F", x"0", x"F", x"0", x"F", x"0");

   begin
   vgapattern : process(video_on, px_x, px_y)
   begin

      
      if (video_on = '1') then
         if (unsigned(px_x) >= 0) and (unsigned(px_x) < 1023) then
            if (unsigned(px_y) > 288) and (unsigned(px_y) < 432) then
               r <= NOT r_color_bars((to_integer(unsigned(px_x(10 downto 7)))));  
               g <= NOT g_color_bars((to_integer(unsigned(px_x(10 downto 7)))));
               b <= NOT b_color_bars((to_integer(unsigned(px_x(10 downto 7)))));        
            else
               r <= r_color_bars((to_integer(unsigned(px_x(10 downto 7)))));
               g <= g_color_bars((to_integer(unsigned(px_x(10 downto 7)))));
               b <= b_color_bars((to_integer(unsigned(px_x(10 downto 7)))));        
            end if;
         else
            r <= x"0";
            g <= x"0";
            b <= x"0";         
         end if;
      else   
         r <= x"0";
         g <= x"0";
         b <= x"0";
      end if;
  end process;

end test;