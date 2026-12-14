library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity dac is
  port (
    rgb : in std_logic_vector(11 downto 0);
    pixel : in std_logic;
    ativo : in std_logic;
    VGA_R : out std_logic_vector(9 downto 0);
    VGA_G : out std_logic_vector(9 downto 0);
    VGA_B : out std_logic_vector(9 downto 0);
    VGA_CLK : out std_logic;
    VGA_BLANK : out std_logic;
    VGA_SYNC : out std_logic
  );
end entity;

architecture rtl of dac is
begin
  -- Cada canal da ROM tem quatro bits. Repita os MSBs no DAC de dez bits.
  VGA_R <= rgb(11 downto 8) & rgb(11 downto 8) & rgb(11 downto 10);
  VGA_G <= rgb(7 downto 4) & rgb(7 downto 4) & rgb(7 downto 6);
  VGA_B <= rgb(3 downto 0) & rgb(3 downto 0) & rgb(3 downto 2);
  VGA_CLK<=pixel; VGA_BLANK<=ativo; VGA_SYNC<='0';
end architecture;
