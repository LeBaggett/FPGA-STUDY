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
  modulador: entity work.modulacao port map(CLOCK_50,rst,ch,rodando,ondas,leitura);
  visores: entity work.painel port map(
    pagina_painel,rodando,pisca,tempo,vinte,binario,anel,palavra,estado,compara,ch,
    makecode,prefixo,ultimo,quadros,ondas,leitura,HEX0,HEX1,HEX2,HEX3,LEDG,LEDR);
  pagina_painel <= "111";
  meio <= '0';
  segundo <= '0';
  pisca <= '0';
  makecode <= x"00";
  prefixo <= x"00";
  ultimo <= x"00";
  novo <= '0';
  quadros <= (others=>'0');
  tempo <= x"0000";
  vinte <= x"00";
  binario <= x"0";
  anel <= x"0";
  palavra <= (others=>'1');
  estado <= (others=>'0');
  compara <= (others=>'0');
  VGA_HS<='1'; VGA_VS<='1'; VGA_R<=(others=>'0'); VGA_G<=(others=>'0'); VGA_B<=(others=>'0');
  VGA_CLK<='0'; VGA_BLANK<='0'; VGA_SYNC<='0';
end architecture;
