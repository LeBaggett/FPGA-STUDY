library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity topo is port(CLOCK_50:in std_logic;KEY:in std_logic_vector(3 downto 0);SW:in std_logic_vector(7 downto 0);PS2_CLK,PS2_DAT:in std_logic;HEX0,HEX1,HEX2,HEX3:out std_logic_vector(6 downto 0);LEDG:out std_logic_vector(7 downto 0);LEDR:out std_logic_vector(9 downto 0));end;
architecture rtl of topo is
 signal reset,novo,up,down,pwm:std_logic;
 signal codigo,valor:std_logic_vector(7 downto 0);
 signal sentido:std_logic_vector(1 downto 0);
 signal spwm:std_logic_vector(2 downto 0);
begin
 reset<=not KEY(0);
 teclado:entity work.ps2 port map(CLOCK_50,reset,PS2_CLK,PS2_DAT,codigo,novo);
 divisor:entity work.base_tempo port map(CLOCK_50,reset,up,down);
 conta:entity work.contador port map(CLOCK_50,reset,novo,up,down,codigo,valor,sentido);
 onda:entity work.modulacao port map(CLOCK_50,reset,pwm,spwm);
 h0:entity work.hex port map(valor(3 downto 0),HEX0);
 h1:entity work.hex port map(valor(7 downto 4),HEX1);
 h2:entity work.hex port map(codigo(3 downto 0),HEX2);
 h3:entity work.hex port map(codigo(7 downto 4),HEX3);
 LEDR(7 downto 0)<=valor;LEDR(9 downto 8)<=sentido;
 LEDG<= "000" & spwm & pwm & novo;
end;
