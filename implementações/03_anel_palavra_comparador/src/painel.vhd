library ieee;
use work.config_prova.all;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity painel is
  port (
    modo : in std_logic_vector(2 downto 0);
    rodando : in std_logic;
    pisca : in std_logic;
    tempo : in std_logic_vector(15 downto 0);
    vinte : in std_logic_vector(7 downto 0);
    binario : in std_logic_vector(3 downto 0);
    anel : in std_logic_vector(3 downto 0);
    palavra : in std_logic_vector(27 downto 0);
    estado : in std_logic_vector(8 downto 0);
    compara : in std_logic_vector(2 downto 0);
    ch : in std_logic_vector(7 downto 0);
    makecode : in std_logic_vector(7 downto 0);
    prefixo : in std_logic_vector(7 downto 0);
    ultimo : in std_logic_vector(7 downto 0);
    quadros : in std_logic_vector(32 downto 0);
    ondas : in std_logic_vector(7 downto 0);
    leitura : in std_logic_vector(15 downto 0);
    HEX0 : out std_logic_vector(6 downto 0);
    HEX1 : out std_logic_vector(6 downto 0);
    HEX2 : out std_logic_vector(6 downto 0);
    HEX3 : out std_logic_vector(6 downto 0);
    LEDG : out std_logic_vector(7 downto 0);
    LEDR : out std_logic_vector(9 downto 0)
  );
end entity;

architecture rtl of painel is
  -- Tabela da AP1. Segmentos gfedcba ativos em zero.
  type tabela is array(0 to 15) of std_logic_vector(6 downto 0);
  constant dig : tabela := (
    "1000000","1111001","0100100","0110000","0011001","0010010","0000010","1111000",
    "0000000","0010000","0001000","0000011","1000110","0100001","0000110","0001110");
  signal valor : std_logic_vector(15 downto 0);
  signal segmentos : std_logic_vector(27 downto 0);
  signal janela : std_logic_vector(7 downto 0);
  signal maximo : std_logic;
begin
  janela <= quadros(25 downto 18) when ch(0)='0' else "000000" & quadros(17 downto 16);
  maximo <= '1' when unsigned(binario)=MAX_BIN else '0';
  LEDR(9 downto 7)<=modo;
  LEDR(6 downto 0)<=ultimo(6 downto 0) when modo="101" else
                    quadros(32 downto 26) when modo="110" else rodando & pisca & maximo & binario;
  with modo select LEDG <=
    "0000" & anel when "010",
    "00000" & compara when "011",
    estado(7 downto 0) when "100",
    makecode when "101",
    ondas when "111",
    janela when "110",
    ch when others;
  with modo select valor <=
    tempo when "000",
    vinte & x"0" & binario when "001",
    x"0" & ch(7 downto 4) & x"0" & ch(3 downto 0) when "011",
    estado(8 downto 5) & "000" & estado(4) & "000" & estado(3) & '0' & estado(2 downto 0) when "100",
    prefixo & makecode when "101",
    quadros(15 downto 0) when "110",
    leitura when "111",
    makecode & ch when others;
  -- Na pagina 6 os dois bits restantes ficam disponiveis via SW0.
  displays: for k in 0 to 3 generate
    segmentos(7*k+6 downto 7*k) <= palavra(7*k+6 downto 7*k) when modo="010" else
      dig(to_integer(unsigned(valor(4*k+3 downto 4*k))));
  end generate;
  HEX0<=segmentos(6 downto 0);
  HEX1<=segmentos(13 downto 7);
  HEX2<=segmentos(20 downto 14);
  HEX3<=segmentos(27 downto 21);
end architecture;
