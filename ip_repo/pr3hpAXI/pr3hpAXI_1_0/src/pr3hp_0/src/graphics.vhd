------------------------------------------------------------------------------------------
-- Práctica : Introducción al entornode diseño: simulación, síntesis e implementación
-- Fichero : graphics.vhd
-- Autor : Alejandro Bermúdez de León
-- Fecha : 10-03-2026
-- Versión : 0.1
-- Histórico: 0.1 versión inicial
-----------------------------------------------------------------------------------------------
-- Descripción : Este módulo implementa el funcionamiento del módulo graphics. 
-----------------------------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.p_beat.all;
use ieee.numeric_std.all;


entity graphics is
  port(
    clk100 : in std_logic;
    video_on : in std_logic;
    px_x : in std_logic_vector (10 downto 0);
    px_y : in std_logic_vector (10 downto 0);
    note0_track : in std_logic_vector (1 downto 0);
    note1_track : in std_logic_vector (1 downto 0);
    note2_track : in std_logic_vector (1 downto 0);
    note3_track : in std_logic_vector (1 downto 0);
    note0_y : in std_logic_vector (10 downto 0);
    note1_y : in std_logic_vector (10 downto 0);
    note2_y : in std_logic_vector (10 downto 0);
    note3_y : in std_logic_vector (10 downto 0);
    r : out std_logic_vector(3 downto 0);
    g : out std_logic_vector(3 downto 0);
    b : out std_logic_vector(3 downto 0)
  );
end graphics;

architecture structural of graphics is

 signal note0_x, note1_x, note2_x, note3_x: unsigned(10 downto 0);             
 signal note0_rom_enable, note1_rom_enable, note2_rom_enable, note3_rom_enable, note_rom_enable: std_logic;  
 signal note_relative_x, note_relative_y: std_logic_vector (10 downto 0);
 signal note_addr: std_logic_vector(12 downto 0);
 signal note_rom:  std_logic_vector(11 downto 0);
 
 signal track_rom_enable : std_logic;
 signal track_relative_x : std_logic_vector(6 downto 0);
 signal track_relative_y : std_logic_vector(9 downto 0);
 signal track_addr       : std_logic_vector(16 downto 0);
 signal track_rom        : std_logic_vector(11 downto 0); 

 signal bg_rom_enable : std_logic;
 signal bg_relative_x : std_logic_vector(2 downto 0);
 signal bg_relative_y : std_logic_vector(9 downto 0);
 signal bg_addr       : std_logic_vector(12 downto 0);
 signal bg_rom        : std_logic_vector(11 downto 0);

 component note_object_rom
        Port (
            clka  : in STD_LOGIC;
            ena   : in STD_LOGIC;
            addra : in STD_LOGIC_VECTOR(12 downto 0);
            douta : out STD_LOGIC_VECTOR(11 downto 0)
        );
    end component;
    
 component track_object_rom
    Port (
        clka  : in STD_LOGIC;
        ena   : in STD_LOGIC;
        addra : in STD_LOGIC_VECTOR(16 downto 0);
        douta : out STD_LOGIC_VECTOR(11 downto 0)
    );
	end component;
    
  component bg_object_rom
    Port (
        clka  : in STD_LOGIC;
        ena   : in STD_LOGIC;
        addra : in STD_LOGIC_VECTOR(12 downto 0);
        douta : out STD_LOGIC_VECTOR(11 downto 0)
   );
end component; 


begin

--------NOTE-----------
  note0_x <= to_unsigned(NOTE_TRACK0_X, 11) when (note0_track = "00") else
    		to_unsigned(NOTE_TRACK1_X, 11) when (note0_track = "01") else
      		to_unsigned(NOTE_TRACK2_X, 11);
            
  note1_x <= to_unsigned(NOTE_TRACK0_X, 11) when (note1_track = "00") else
      		to_unsigned(NOTE_TRACK1_X, 11) when (note1_track = "01") else
        		to_unsigned(NOTE_TRACK2_X, 11);
                
  note2_x <= to_unsigned(NOTE_TRACK0_X, 11) when (note2_track = "00") else
        	to_unsigned(NOTE_TRACK1_X, 11) when (note2_track = "01") else
          	to_unsigned(NOTE_TRACK2_X, 11);
            
  note3_x <= to_unsigned(NOTE_TRACK0_X, 11) when (note3_track = "00") else
           	to_unsigned(NOTE_TRACK1_X, 11) when (note3_track = "01") else
            to_unsigned(NOTE_TRACK2_X, 11);
            
  note0_rom_enable <= '1' when
     ((unsigned(px_x)>=note0_x) and 
     (unsigned(px_x)< note0_x + to_unsigned(NOTE_WIDTH,11))) and
     ((unsigned(px_y)>=unsigned(note0_y)) and (unsigned(px_y)< unsigned(note0_y) + to_unsigned(NOTE_HEIGHT,11))) and
     ((unsigned(px_y) >= to_unsigned(NOTE_HEIGHT, 11))) else
     '0';

  note1_rom_enable <= '1' when
     ((unsigned(px_x)>=note1_x) and 
     (unsigned(px_x)< note1_x + to_unsigned(NOTE_WIDTH,11))) and
     ((unsigned(px_y)>=unsigned(note1_y)) and (unsigned(px_y)< unsigned(note1_y) + to_unsigned(NOTE_HEIGHT,11))) and
     ((unsigned(px_y) >= to_unsigned(NOTE_HEIGHT, 11))) else
     '0';
  note2_rom_enable <= '1' when
     ((unsigned(px_x)>=note2_x) and 
     (unsigned(px_x)< note2_x + to_unsigned(NOTE_WIDTH,11))) and
     ((unsigned(px_y)>=unsigned(note2_y)) and (unsigned(px_y)< unsigned(note2_y) + to_unsigned(NOTE_HEIGHT,11))) and
     ((unsigned(px_y) >= to_unsigned(NOTE_HEIGHT, 11))) else
     '0';
  note3_rom_enable <= '1' when
     ((unsigned(px_x)>=note3_x) and 
     (unsigned(px_x)< note3_x + to_unsigned(NOTE_WIDTH,11))) and
     ((unsigned(px_y)>=unsigned(note3_y)) and (unsigned(px_y)< unsigned(note3_y) + to_unsigned(NOTE_HEIGHT,11))) and
     ((unsigned(px_y) >= to_unsigned(NOTE_HEIGHT, 11))) else
     '0';
     
 note_rom_enable <= note0_rom_enable or note1_rom_enable or
                   note2_rom_enable or note3_rom_enable;
                   
 note_relative_x <= std_logic_vector(unsigned(px_x) - note0_x) when
                   (note0_rom_enable='1') else
                   std_logic_vector(unsigned(px_x) - note1_x) when
                   (note1_rom_enable='1') else
                   std_logic_vector(unsigned(px_x) - note2_x) when
                   (note2_rom_enable='1') else
                   std_logic_vector(unsigned(px_x) - note3_x) when
                   (note3_rom_enable='1') else
                  (others => '0');
                  
 note_relative_y <= std_logic_vector(unsigned(px_y) - unsigned(note0_y)) when
                   (note0_rom_enable='1') else
                   std_logic_vector(unsigned(px_y) - unsigned(note1_y)) when
                   (note1_rom_enable = '1') else
                   std_logic_vector(unsigned(px_y) - unsigned(note2_y)) when
                   (note2_rom_enable = '1') else
                   std_logic_vector(unsigned(px_y) - unsigned(note3_y)) when
                   (note3_rom_enable = '1') else
                  (others => '0');
                  
 note_addr <= note_relative_y(5 downto 0) & note_relative_x(6 downto 0);
 
 note_object: note_object_rom port map
 			(clka => clk100, 
            ena => note_rom_enable, 
            addra => note_addr, 
            douta => note_rom
            );
  
 ------TRACK--------
 track_rom_enable <= '1' when (unsigned(px_x) >= to_unsigned(TRACK_X, 11)) and 
                             (unsigned(px_x) < to_unsigned(HD - TRACK_X, 11)) else '0';

 track_relative_x <= px_x(6 downto 0) when (px_x(7 downto 0) >= "10000000" and px_x(7 downto 0) <= "11111111") else
                    not px_x(6 downto 0);                     

 track_relative_y <= px_y(9 downto 0);

 track_addr <= track_relative_y & track_relative_x;

 track_object: track_object_rom port map(
    clka  => clk100,
    ena   => track_rom_enable,
    addra => track_addr,
    douta => track_rom
 );
 
-------BG-------- 
bg_rom_enable <= '1' when (unsigned(px_x) < to_unsigned(TRACK_X, 11)) or 
                          (unsigned(px_x) >= to_unsigned(HD - TRACK_X, 11)) else '0';

bg_relative_x <= px_x(2 downto 0);

bg_relative_y <= px_y(9 downto 0);

bg_addr <= bg_relative_y & bg_relative_x;

bg_object: bg_object_rom port map(
    clka  => clk100,
    ena   => bg_rom_enable,
    addra => bg_addr,
    douta => bg_rom
);


   process (video_on, note_rom_enable, note_rom, track_rom_enable, track_rom, bg_rom_enable, bg_rom)
begin                                      
    if (video_on = '1') then
        if (note_rom_enable = '1' and note_rom /= x"000") then
            r <= note_rom(11 downto 8);
            g <= note_rom(7 downto 4);
            b <= note_rom(3 downto 0);
            
        elsif (track_rom_enable = '1') then
            r <= track_rom(11 downto 8);
            g <= track_rom(7 downto 4);
            b <= track_rom(3 downto 0);
            
        elsif (bg_rom_enable = '1') then
            r <= bg_rom(11 downto 8);
            g <= bg_rom(7 downto 4);
            b <= bg_rom(3 downto 0);
            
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
  end structural;