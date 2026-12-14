library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity topo is
  port (
    CLOCK_50 : in std_logic;
    KEY : in std_logic_vector(3 downto 0);
    SW : in std_logic_vector(7 downto 0);
    PS2_CLK, PS2_DAT : in std_logic;
    HEX0, HEX1, HEX2, HEX3 : out std_logic_vector(6 downto 0);
    LEDG : out std_logic_vector(7 downto 0);
    LEDR : out std_logic_vector(9 downto 0);
    VGA_HS, VGA_VS : out std_logic;
    VGA_R, VGA_G, VGA_B : out std_logic_vector(10-1 downto 0);
    VGA_CLK, VGA_BLANK, VGA_SYNC : out std_logic
  );
end entity;
architecture rtl of topo is
  constant UNUSED : std_logic_vector(6 downto 0) := (others=>'1');
  signal rst,passo,rodando,meio,segundo,pisca,novo,quadro,pixel,ativo : std_logic;
  signal ch,makecode,prefixo,ultimo,ondas,vinte : std_logic_vector(7 downto 0);
  signal pagina_painel : std_logic_vector(2 downto 0);
  signal pagina : std_logic_vector(2 downto 0);
  signal estado : std_logic_vector(8 downto 0);
  signal compara,cor : std_logic_vector(2 downto 0);
  signal tempo,leitura : std_logic_vector(15 downto 0);
  signal binario,anel : std_logic_vector(3 downto 0);
  signal palavra : std_logic_vector(27 downto 0);
  signal quadros : std_logic_vector(32 downto 0);
  signal posx : std_logic_vector(9 downto 0);
  signal posy : std_logic_vector(8 downto 0);
  signal rgb : std_logic_vector(11 downto 0);
begin
  controles: entity work.controle port map(CLOCK_50,KEY,SW,rst,passo,pagina,rodando,ch);
  -- Uma lista por projeto. O seletor do painel fica fixo nesta versao.
  tempo_base: entity work.divisor port map(CLOCK_50,rst,meio,segundo,pisca);
  receptor: entity work.teclado port map(CLOCK_50,rst,PS2_CLK,PS2_DAT,makecode,prefixo,ultimo,novo,quadros);
  motor: entity work.movimento port map(CLOCK_50,rst,segundo,novo,makecode,ch,rodando,quadro,posx,posy,cor);
  raster: entity work.video port map(CLOCK_50,ch,posx,posy,cor,quadro,pixel,ativo,VGA_HS,VGA_VS,rgb);
  HEX0<=UNUSED; HEX1<=UNUSED; HEX2<=UNUSED; HEX3<=UNUSED; LEDG<=(others=>'0'); LEDR<=(others=>'0');
  tempo <= x"0000";
  vinte <= x"00";
  binario <= x"0";
  anel <= x"0";
  palavra <= (others=>'1');
  estado <= (others=>'0');
  compara <= (others=>'0');
  ondas <= x"00";
  leitura <= x"0000";
  VGA_R<=rgb(11 downto 8) & rgb(11 downto 8) & rgb(11 downto 10);
  VGA_G<=rgb(7 downto 4) & rgb(7 downto 4) & rgb(7 downto 6);
  VGA_B<=rgb(3 downto 0) & rgb(3 downto 0) & rgb(3 downto 2);
  VGA_CLK<=pixel; VGA_BLANK<=ativo; VGA_SYNC<='0';
end architecture;
