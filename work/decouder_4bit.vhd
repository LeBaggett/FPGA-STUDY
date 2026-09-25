library IEEE;
use IEEE.std_logic_1164.all;

entity decouder_4bits_sec is
  port ( bus_4 	: in std_logic_vector(3 downto 0);
			clk		: in  std_logic;
         bit_0 	: out std_logic;
         bit_1 	: out std_logic;
         bit_2 	: out std_logic;
         bit_3 	: out std_logic;
			count 	: buffer std_logic_vector(3 downto 0);
			max_count: out std_logic
  );
end entity decouder_4bit;
architecture rtl2 of decouder_4bits_sec is

constant display : std_logic_vector(39 downto 0) := "1001" & "1000" & "0111" & "0110" &"0101" & 
                                                    "0100" & "0011" & "0010" & "0001" & "0000";

signal i : natural range 0 to 9 := 0;

begin
	
  bit_0 <= bus_4(0);
  bit_1 <= bus_4(1);
  bit_2 <= bus_4(2);
  bit_3 <= bus_4(3);
  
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
