library IEEE;
use IEEE.std_logic_1164.all;

entity decouder_4bits_sec is
  port ( 
			clk				: in  std_logic;
			alpha_num		: in 	std_logic;
			on_off			: in    boolean;
			reset				: in 	  boolean;
			bit_0 			: out std_logic;
			bit_1 			: out std_logic;
			bit_2 			: out std_logic;
			bit_3 			: out std_logic;
			d_bus1 			: out std_logic_vector(6 downto 0);
 			d_bus2 			: out std_logic_vector(6 downto 0);
			d_bus3 			: out std_logic_vector(6 downto 0);
			d_bus4 			: out std_logic_vector(6 downto 0);
 
			max_count_led 	: out std_logic

  );
end entity decouder_4bits_sec;
architecture rtl2 of decouder_4bits_sec is

constant LED : std_logic_vector(39 downto 0) := "1001" & "1000" & "0111" & "0110" &"0101" & 
                                                "0100" & "0011" & "0010" & "0001" & "0000";
																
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
	 
signal i  : natural range 0 to 19 := 0;
signal i2 : natural range 0 to 5  := 0;
signal i3 : natural range 0 to 19 := 0;
signal i4 : natural range 0 to 19 := 0;


signal count : std_logic_vector(3 downto 0);

--signal is_min : natural range 0 to 59 := 0;
signal count_min : natural range 0 to 1499999940;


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
		if on_off then
			  if not reset then 
				 i 	<= 0;
				 i2 	<= 0;
				 i3	<= 0;
				 i4	<= 0;
			  end if;
			  
	--        if is_min = 59 then is_min <= 0;
	--        else is_min <= is_min + 1;
			  
			  if i = 9 then 
				 i <= 0;
				 if i2 = 5 then
					i2 <= 0;
					if i3 = 9 then
					  i3 <= 0;
	
					  if i4 = 5 then i4 <= 0;
					  else i4 <= i4 + 1;
					  end if;
	
					else i3 <= i3 + 1;
					end if;
	
				 else i2 <= i2 + 1;
				 end if;
	
			  else i <=  i + 1;
			  end if;
		 else 
		 i 	<= 0;
		 i2 	<= 0;
		 i3	<= 0;
		 i4	<= 0;
		 end if;
	end if;
  end process condition;

--  clk_out_min <= y_out_min;
--
--  div_freq_min: process (clk_sec)
--
--    begin
--        if rising_edge(clk_sec) then
--            if count_min = 1499999940 then 
--            	count_min <= 0; 
--               clk_out_min <= not y_out_min;
--            else
--                count_min <= count_min + 1;
--            end if;         
--        end if;
--    end process div_freq_min;


  d_bus1 <=  		-- Números (0 a 9)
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
        
  d_bus2 <=  		-- Números (0 a 9)
						"1000000" when i2 = 0  else -- 0
						"1111001" when i2 = 1  else -- 1
						"0100100" when i2 = 2  else -- 2
						"0110000" when i2 = 3  else -- 3
						"0011001" when i2 = 4  else -- 4
						"0010010" when i2 = 5  else -- 5
						"0000010" when i2 = 6  else -- 6
						"1111000" when i2 = 7  else -- 7
						"0000000" when i2 = 8  else -- 8
						"0010000" when i2 = 9  else -- 9

						-- Letras (A a J)
						"0001000" when i2 = 10 else -- A
						"0000011" when i2 = 11 else -- b
						"1000110" when i2 = 12 else -- C
						"0100001" when i2 = 13 else -- d
						"0000110" when i2 = 14 else -- E
						"0001110" when i2 = 15 else -- F
						"1000010" when i2 = 16 else -- G
						"0001001" when i2 = 17 else -- H
						"1111001" when i2 = 18 else -- I
						"1000011" when i2 = 19 else -- J
						
						"1111111";

	d_bus3 <=  		-- Números2 (0 a 9)
						"1000000" when i3 = 0  else -- 0
						"1111001" when i3 = 1  else -- 1
						"0100100" when i3 = 2  else -- 2
						"0110000" when i3 = 3  else -- 3
						"0011001" when i3 = 4  else -- 4
						"0010010" when i3 = 5  else -- 5
						"0000010" when i3 = 6  else -- 6
						"1111000" when i3 = 7  else -- 7
						"0000000" when i3 = 8  else -- 8
						"0010000" when i3 = 9  else -- 9

						-- Letras (A a J)
						"0001000" when i3 = 10 else -- A
						"0000011" when i3 = 11 else -- b
						"1000110" when i3 = 12 else -- C
						"0100001" when i3 = 13 else -- d
						"0000110" when i3 = 14 else -- E
						"0001110" when i3 = 15 else -- F
						"1000010" when i3 = 16 else -- G
						"0001001" when i3 = 17 else -- H
						"1111001" when i3 = 18 else -- I
						"1000011" when i3 = 19 else -- J
						
						"1111111";

  d_bus4 <=  		-- Números (0 a 9)
						"1000000" when i4 = 0  else -- 0
						"1111001" when i4 = 1  else -- 1
						"0100100" when i4 = 2  else -- 2
						"0110000" when i4 = 3  else -- 3
						"0011001" when i4 = 4  else -- 4
						"0010010" when i4 = 5  else -- 5
						"0000010" when i4 = 6  else -- 6
						"1111000" when i4 = 7  else -- 7
						"0000000" when i4 = 8  else -- 8
						"0010000" when i4 = 9  else -- 9

						-- Letras (A a J)
						"0001000" when i4 = 10 else -- A
						"0000011" when i4 = 11 else -- b
						"1000110" when i4 = 12 else -- C
						"0100001" when i4 = 13 else -- d
						"0000110" when i4 = 14 else -- E
						"0001110" when i4 = 15 else -- F
						"1000010" when i4 = 16 else -- G
						"0001001" when i4 = 17 else -- H
						"1111001" when i4 = 18 else -- I
						"1000011" when i4 = 19 else -- J
						
						"1111111";
 
end architecture rtl2;
