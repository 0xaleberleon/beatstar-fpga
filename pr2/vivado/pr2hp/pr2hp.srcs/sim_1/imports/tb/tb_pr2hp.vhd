library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use std.env.finish;
use STD.textio.all;

entity tb_pr2hp is
end;

architecture behavioral of tb_pr2hp is
 
  -- number of bits of f
  constant N : positive := 8;
 
  signal t_clk100  : std_logic;
  signal t_rst_n   : std_logic;
  signal t_f       : std_logic_vector(N-1 downto 0); 
  signal t_sout    : std_logic; 

  constant Tclk100 : time := 10 ns;
  
  -- Type to allow a table of test values
  type Fvalues is array (natural range <>) of Integer;

  -- some values to test
  constant F : Fvalues := (2, 100, 250);

  -- pr2hp component instantiation
  component pr2hp
  generic(
    N : integer
  );  
  port(
    clk100 : in std_logic;	 
    rst_n  : in std_logic;
    f      : in std_logic_vector(N-1 downto 0);
	sout   : out std_logic
  );
  end component pr2hp;
  
  
begin

  top_pr2hp:
      pr2hp
      generic map (N => N)
      port map(
          clk100 => t_clk100, 
          rst_n => t_rst_n,
          f => t_f, 
          sout => t_sout
      );
		
  -- Clock generator
  clk_gen: process
  begin
     t_clk100 <= '0';
     wait for Tclk100/2;
     t_clk100 <= '1';
     wait for Tclk100/2;
  end process;

  -- Stimulus generator
  stim_gen: process
    variable status : std_logic;
    variable TestF : std_logic_vector(N-1 downto 0);
    variable s_TIME : time := 0 ns;
    variable e_TIME : integer := 0;
    variable L : LINE;
  begin
    t_rst_n <= '0';
    t_f <= (others => '0');
    wait until rising_edge(t_clk100);
    t_rst_n <= '1';

    write(L, STRING'("expected f:"), LEFT, 15);
    write(L, STRING'("measured f:"), LEFT, 15);
    writeline(OUTPUT,L);

	status := '0';	
    for I in F'RANGE loop
      -- convert integer value to std_logic_vector
      TestF := std_logic_vector(to_unsigned(F(I), N));
	  write(L, F(I), LEFT, 15);
      t_f <= TestF;
	  wait until rising_edge( t_sout );
      s_TIME := now;
	  wait until rising_edge( t_sout );
      e_TIME := (now - s_TIME)/(Tclk100);	  
	  write(L, e_TIME, LEFT, 15);
	  if (F(I) /= e_TIME) then
	    write(L, STRING'("X"), LEFT, 6);
		status := '1';
	  end if;
      writeline(OUTPUT,L);
	  write(L, STRING'("-----------------------------------"), LEFT);
      writeline(OUTPUT,L);	  
    end loop;	
    
    if (status = '0') then
        write(L, STRING'("*** TEST PASSED"), LEFT, 15);
    else 
        write(L, STRING'("*** TEST FAILED"), LEFT, 15);
	end if;
    writeline(OUTPUT,L);    
    finish;
  end process;


end architecture;