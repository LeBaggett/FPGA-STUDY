library IEEE;
use IEEE.std_logic_1164.all;

entity freq_div is
    port ( 
        clk_in		: in  std_logic;
        clk_out	: buffer std_logic
    );
end freq_div;

architecture rtl of freq_div is
	 signal count     : natural range 0 to 11999999 := 0;
   signal y_out     : std_logic := '0';

begin

    div_freq: process (clk_out)

    begin
        if rising_edge(clk_in) then
            if count = 11999999 then 
            	count <= 0; 
               y_out <= not y_out;
            else
                count <= count + 1;
            end if;         
        end if;
    end process div_freq;

    clk_out <= y_out;

end rtl;
