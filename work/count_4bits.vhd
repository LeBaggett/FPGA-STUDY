library IEEE;
use IEEE.std_logic_1164.all;

entity count_4bits is
  port (

    clk		  : in  std_logic;
    count 	  : buffer std_logic_vector(3 downto 0);
	 max_count : out std_logic

  );
end entity count_4bits;

architecture rtl2 of count_4bits is

constant display : std_logic_vector(39 downto 0) := "1001" & "1000" & "0111" & "0110" &"0101" & 
                                                    "0100" & "0011" & "0010" & "0001" & "0000";

signal i : natural range 0 to 9 := 0;


begin
  
  max_count <= '1' when i = 9 else '0';

  count <= display((i * 4) + 3 downto (i * 4));
	
  condition: process(clk)
  begin
	 
    if rising_edge(clk) then
			
        if i = 9 then i <= 0;
        else i <=  i + 1;
        end if;

    end if;

  end process condition;

end architecture rtl2;
