------------------------------------------------------------------------------------------
-- Práctica : Introducción al entornode diseño: simulación, síntesis e implementación
-- Fichero : vgacontroller.vhd
-- Autor : Alejandro Bermúdez de León
-- Fecha : 10-03-2026
-- Versión : 0.1
-- Histórico: 0.1 versión inicial
-----------------------------------------------------------------------------------------------
-- Descripción : Este módulo implementa el funcionamiento del vgacontroller 
-----------------------------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.p_beat.all;
use ieee.numeric_std.all;


entity vgacontroller is
     port(
       clk100: in std_logic;
       rst_n: in std_logic;
       hsync: out std_logic;
       vsync: out std_logic;
       video_on: out std_logic;
       px_x: out std_logic_vector(10 downto 0);
       px_y: out std_logic_vector(10 downto 0)
     );
end entity vgacontroller;

architecture structural of vgacontroller is

    signal count_50hz : unsigned(1 downto 0) := (others => '0');
    signal count_Hsync: unsigned(10 downto 0) := (others => '0');
    signal count_Vsync: unsigned(10 downto 0) := (others => '0');
    signal enable : std_logic := '0';

    begin
    --process 50MHz
    process(clk100)
    begin
        if rising_edge(clk100) then
            if rst_n = '0' then
                count_50hz <= (others => '0');
            else
                if count_50hz < (CP-1) then 
                    count_50hz <= count_50hz + 1;
                else
                	count_50hz <= (others => '0'); 
                end if;
            end if;
        end if;
    end process;
        
    --process hsync
    process(clk100)
    begin
        if rising_edge(clk100) then
            if rst_n = '0' then
                count_Hsync <= (others => '0');
            else
            	if enable = '1' then              
                  if count_Hsync <  HD + HF + HR + HB - 1 then 
                      count_Hsync <= count_Hsync + 1;
                  else
                      count_Hsync <= (others => '0');
                  end if;
                end if;
            end if;
        end if;
    end process;
    
    --process vsync
    process(clk100)
    begin
        if rising_edge(clk100) then
            if rst_n = '0' then
                count_Vsync <= (others => '0');
            else
            	if enable = '1' then 
                	if count_Hsync = HD + HF + HR + HB – 1 then
                      if count_Vsync <  VD + VF + VR + VB - 1 then 
                          count_Vsync <= count_Vsync + 1;
                      else
                          count_Vsync <= (others => '0');
                      end if;
                   	end if;
                end if;
            end if;
        end if;
    end process;
    
    enable <= '1' when count_50hz = 0 else '0';
    hsync <= HP when (count_Hsync > HD + HF - 1 and count_Hsync < HD + HF + HR ) else NOT HP;    
    vsync <= VP when (count_Vsync > VD + VF - 1 and count_Vsync < VD + VF + VR) else NOT VP;    
	video_on <= '1' when (count_Hsync < HD) and (count_Vsync < VD) else '0';
	px_x <= std_logic_vector(count_Hsync);
    px_y <= std_logic_vector(count_Vsync);

end structural;