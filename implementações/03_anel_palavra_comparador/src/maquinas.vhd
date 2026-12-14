library ieee;
use work.config_prova.all;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity maquinas is
  port (
    CLOCK_50 : in std_logic;
    rst : in std_logic;
    passo : in std_logic;
    ch : in std_logic_vector(7 downto 0);
    estado : out std_logic_vector(8 downto 0);
    compara : out std_logic_vector(2 downto 0)
  );
end entity;

architecture rtl of maquinas is
  signal a,b : unsigned(3 downto 0);
begin
  -- Todas recebem o mesmo passo. Mealy reage tambem entre dois passos.
  seq: entity work.moore_010 port map(CLOCK_50,rst,passo,ch(0),estado(2 downto 0));
  senha: entity work.moore_codigo port map(CLOCK_50,rst,passo,ch(3 downto 0),estado(3));
  grafo: entity work.mealy_grafo port map(CLOCK_50,rst,passo,ch(0),estado(4),estado(8 downto 5));
  a <= unsigned(ch(7 downto 4));
  b <= unsigned(ch(3 downto 0));
  -- O bit mais alto vale -8 no modo signed.
  compara <= "100" when (COM_SINAL and signed(a)<signed(b)) or
                        (not COM_SINAL and a<b) else "010" when a=b else "001";
end architecture;
