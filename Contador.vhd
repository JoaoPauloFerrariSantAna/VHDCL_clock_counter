LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;
entity contador is
port (
MAX10_CLK1_50 : in std_logic;
LEDR : out std_logic_vector(9 downto 0)
);
end contador;

architecture arch_contador of contador is
	signal clk_div : std_logic := '0';
	signal cont_int : integer range 0 to 50000000 := 0;
	signal cont_binario : std_logic_vector(3 downto 0) := "0000";

begin
	process(MAX10_CLK1_50)
	begin
		if MAX10_CLK1_50'event and MAX10_CLK1_50 = '1' then
			if cont_int <= 25000000 then
				clk_div <= '1';
			else
				clk_div <= '0';
			end if;

			if cont_int = 50000000 then
				cont_int <= 0;
			else
				cont_int <= cont_int + 1;
			end if;
	end if;
	end process;
	
	process(clk_div)
	begin
		if clk_div'event and clk_div = '1' then
			cont_binario <= cont_binario + 1;
		end if;
	end process;

	LEDR(3 downto 0) <= cont_binario ;
	LEDR(8 downto 4) <= "00000";
	LEDR(9) <= clk_div;
end arch_contador;