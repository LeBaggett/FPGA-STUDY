library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity dac is
  port (
    rgb : in std_logic_vector(11 downto 0);
    VGA_R : out std_logic_vector(3 downto 0);
    VGA_G : out std_logic_vector(3 downto 0);
    VGA_B : out std_logic_vector(3 downto 0)
  );
end entity;

architecture rtl of dac is
begin
  -- Cada canal da ROM tem quatro bits. Repita os MSBs no DAC de dez bits.
  VGA_R <= rgb(11 downto 8);
  VGA_G <= rgb(7 downto 4);
  VGA_B <= rgb(3 downto 0);

end architecture;
