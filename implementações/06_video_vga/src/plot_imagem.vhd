library ieee;
use ieee.std_logic_1164.all;
entity plot_imagem is generic(
 largura: integer:=120;
 altura: integer:=90;
 mif: string:="imagem.mif"
 );
 port(
 clock: in std_logic;
 endereco: in integer range 0 to (largura*altura)-1;
 dado: out std_logic_vector(11 downto 0)
 );
end entity;
architecture rtl of plot_imagem is
 type imagem is array (0 to (largura*altura)-1) of
std_logic_vector(11 downto 0);
 signal rom: imagem;
 attribute ram_init_file: string;
 attribute ram_init_file of rom: signal is mif;
begin
 process(clock)
 begin
 if rising_edge(clock) then
 dado<=rom(endereco);
 end if;
 end process;
end architecture;
