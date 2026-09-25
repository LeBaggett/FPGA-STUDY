library IEEE;
use IEEE.std_logic_1164.all;

entity decouder_4bits_min is
  port ( 
			clk				: in  std_logic;
			alpha_num		: in 	std_logic;
			bit_0 			: out std_logic;
			bit_1 			: out std_logic;
			bit_2 			: out std_logic;
			bit_3 			: out std_logic;
			d_bus 			: out std_logic_vector(6 downto 0);
			max_count_led 	: out std_logic
  );
end entity decouder_4bits_min;
architecture rtl2 of decouder_4bits_sec is

constant LED : std_logic_vector(39 downto 0) := "1111" & "1110" & "1101" & "1100" & "1011" &
                                                "1010" & "1001" & "1000" & "0111" & "0110" &
                                                "0101" & "0100" & "0011" & "0010" & "0001" & 
                                                "0000";
																
-- Mapeamento dos segmentos: (g, f, e, d, c, b, a) -> 7 bits por caractere
-- Ordem na constante (do i = 19 até i = 0): J, I, H, G, F, E, D, C, B, A, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0
constant DISPLAY : std_logic_vector(139 downto 0) := 
    "1000011" & -- J (i = 19)
    "1111001" & -- I (i = 18)
    "0001001" & -- H (i = 17)
    "1000010" & -- G (i = 16)
    "0001110" & -- F (i = 15)
    "0000110" & -- E (i = 14)
    "0100001" & -- D/d (i = 13)
    "1000110" & -- C (i = 12)
    "0000011" & -- B/b (i = 11)
    "0001000" & -- A (i = 10)
    "0010000" & -- 9 (i = 9)
    "0000000" & -- 8 (i = 8)
    "1111000" & -- 7 (i = 7)
    "0000010" & -- 6 (i = 6)
    "0010010" & -- 5 (i = 5)
    "0011001" & -- 4 (i = 4)
    "0110000" & -- 3 (i = 3)
    "0100100" & -- 2 (i = 2)
    "1111001" & -- 1 (i = 1)
    "1000000";  -- 0 (i = 0)
	 
signal i 	 : natural range 0 to 9 := 0;
signal count : std_logic_vector(3 downto 0);

begin
	
  bit_0 <= count(0);
  bit_1 <= count(1);
  bit_2 <= count(2);
  bit_3 <= count(3);
  
  max_count_led <= '1' when i = 9 else '0';

  count <= LED((i * 4) + 3 downto (i * 4));
	
  condition: process(clk)
  begin
	 
    if rising_edge(clk) then
			
        if i = 19 then i <= 0;
        else i <=  i + 1;
        end if;

    end if;

  end process condition;
  
  d_bus <=  		-- Números (0 a 9)
						"1000000" when i = 0  else -- 0
						"1111001" when i = 1  else -- 1
						"0100100" when i = 2  else -- 2
						"0110000" when i = 3  else -- 3
						"0011001" when i = 4  else -- 4
						"0010010" when i = 5  else -- 5
						"0000010" when i = 6  else -- 6
						"1111000" when i = 7  else -- 7
						"0000000" when i = 8  else -- 8
						"0010000" when i = 9  else -- 9

						-- Letras (A a J)
						"0001000" when i = 10 else -- A
						"0000011" when i = 11 else -- b
						"1000110" when i = 12 else -- C
						"0100001" when i = 13 else -- d
						"0000110" when i = 14 else -- E
						"0001110" when i = 15 else -- F
						"1000010" when i = 16 else -- G
						"0001001" when i = 17 else -- H
						"1111001" when i = 18 else -- I
						"1000011" when i = 19 else -- J
						
						"1111111";
        

end architecture rtl2;
