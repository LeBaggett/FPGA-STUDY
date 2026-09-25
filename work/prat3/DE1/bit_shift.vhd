library IEEE;
use IEEE.std_logic_1164.all;

entity bit_shift is
  port (
    clk         : in std_logic;
    enable      : in boolean;
	 direction	 : in boolean;
    bit_shifted : out std_logic_vector(3 downto 0)
	 
  );
end entity bit_shift;

architecture rtl of bit_shift is
  
signal nibble : std_logic_vector(3 downto 0) := "1000";
signal i     : natural range 0 to 3 := 3;
signal temp	 : std_logic;

begin

  
  bit_shifted <= nibble;


  shift_bit: process(clk)

  begin
  if enable then
	if rising_edge(clk) then
		if direction then
	
			if i = 0 then 
				i <= 3;
				nibble <= "1000";
				
			else
				nibble(i) <= '0';
				nibble(i - 1) <= '1';
				i <= i - 1;
				
		
			end if;
		else
			if i = 3 then 
				i <= 0;
				nibble <= "0001";
				
			else
				nibble(i) <= '0';
				nibble(i + 1) <= '1';
				i <= i + 1;
			end if;
			
		end if;
	 end if;
	end if;
  end process shift_bit; 

end architecture rtl;
