library IEEE;
use IEEE.std_logic_1164.all;

entity hex_shift_decouder is
  port ( 
      shift       : in  std_logic_vector(3 downto 0);
      hex_shifter : out std_logic_vector(27 downto 0)
  );
end entity hex_shift_decouder;

architecture rtl2 of hex_shift_decouder is

  signal i : natural range 0 to 3 := 3;


  type t_display_array is array (20 downto 0) of std_logic_vector(6 downto 0);
 
  constant DISPLAY : t_display_array := (
      "0001100", -- P (i = 20)
      "1000011", -- J (i = 19)
      "1111001", -- I (i = 18)
      "0001001", -- H (i = 17)
      "1000010", -- G (i = 16)
      "0001110", -- F (i = 15)
      "0000110", -- E (i = 14)
      "0100001", -- D/d (i = 13)
      "1000110", -- C (i = 12)
      "0000011", -- B/b (i = 11)
      "0001000", -- A (i = 10)
      "0010000", -- 9 (i = 9)
      "0000000", -- 8 (i = 8)
      "1111000", -- 7 (i = 7)
      "0000010", -- 6 (i = 6)
      "0010010", -- 5 (i = 5)
      "0011001", -- 4 (i = 4)
      "0110000", -- 3 (i = 3)
      "0100100", -- 2 (i = 2)
      "1111001", -- 1 (i = 1)
      "1000000"  -- 0 (i = 0)
  );

 
  signal FPGA : std_logic_vector(27 downto 0);

begin

  hex_shifter <= FPGA;


  with shift select
      i <= 3 when "1000",
           2 when "0100",
           1 when "0010",
           0 when "0001",
           3 when others;
        
  
  with i select
      FPGA <= DISPLAY(15) & DISPLAY(20) & DISPLAY(16) & DISPLAY(10) when 3,
              DISPLAY(10) & DISPLAY(15) & DISPLAY(20) & DISPLAY(16) when 2,
              DISPLAY(16) & DISPLAY(10) & DISPLAY(15) & DISPLAY(20) when 1,
              DISPLAY(20) & DISPLAY(16) & DISPLAY(10) & DISPLAY(15) when 0,
              (others => '1') when others;

end architecture rtl2;
