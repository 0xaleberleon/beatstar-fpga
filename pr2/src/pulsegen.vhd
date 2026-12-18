library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pulsegen is
    generic(N: integer := 8);
    port(
        clk100 : in  std_logic;
        rst_n  : in  std_logic; 
        f      : in  std_logic_vector(N-1 downto 0);
        sout   : out std_logic
    );
end pulsegen;

architecture structural of pulsegen is
    signal count : unsigned(N-1 downto 0) := (others => '0');
begin
    assert (N >= 2 and N <= 8) report "Error: N fuera de rango (2-8)" severity failure;

    process(clk100)
    begin
        if rising_edge(clk100) then
            if rst_n = '0' then
                count <= (others => '0'); 
            else
                if count >= unsigned(f)-1 then 
                    count <= (others => '0');
                else
                    count <= count + 1;
                end if;
            end if;
        end if;
    end process;

    sout <= '1' when (count = unsigned(f)-1) else '0';

end structural;