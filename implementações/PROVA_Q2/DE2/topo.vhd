library ieee;
use ieee.std_logic_1164.all;
entity topo is port(CLOCK_50:in std_logic;KEY:in std_logic_vector(3 downto 0);SW:in std_logic_vector(7 downto 0);HEX0,HEX1,HEX2,HEX3:out std_logic_vector(6 downto 0);LEDG:out std_logic_vector(7 downto 0);LEDR:out std_logic_vector(9 downto 0));end;
architecture rtl of topo is
 signal reset,passo,saida:std_logic;
 signal estado:std_logic_vector(3 downto 0);
begin
 reset<=not KEY(0);
 -- SW4 faz um passo apenas ao mudar de 0 para 1, apos antirruido.
 botao:entity work.passo_chave port map(CLOCK_50,reset,SW(4),passo);
 maquina:entity work.moore port map(CLOCK_50,reset,passo,SW(3 downto 0),estado,saida);
 digito:entity work.hex port map(estado,HEX0);
 HEX1<=(others=>'1');HEX2<=(others=>'1');HEX3<=(others=>'1');
 LEDG(0)<=saida;LEDG(7 downto 1)<=(others=>'0');
 LEDR(3 downto 0)<=estado;LEDR(9 downto 4)<=(others=>'0');
end;
