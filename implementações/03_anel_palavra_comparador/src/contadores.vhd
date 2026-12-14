library ieee;
use work.config_prova.all;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity contadores is
  port (
    CLOCK_50 : in std_logic;
    rst : in std_logic;
    meio : in std_logic;
    segundo : in std_logic;
    rodando : in std_logic;
    ch : in std_logic_vector(7 downto 0);
    tempo : out std_logic_vector(15 downto 0);
    vinte : out std_logic_vector(7 downto 0);
    binario : out std_logic_vector(3 downto 0);
    anel : out std_logic_vector(3 downto 0);
    palavra : out std_logic_vector(27 downto 0)
  );
end entity;

architecture rtl of contadores is
  signal s : natural range 0 to MAX_SEG := 0;
  signal m : natural range 0 to MAX_MIN := 0;
  signal c : natural range 0 to MAX_DEC := 0;
  signal n : unsigned(3 downto 0) := x"0";
  signal r : std_logic_vector(3 downto 0) := ANEL_INICIAL;
  signal p : std_logic_vector(3 downto 0) := "1000";
  function bcd(v:natural) return std_logic_vector is
  begin
    return std_logic_vector(to_unsigned(v/10,4) & to_unsigned(v mod 10,4));
  end;
begin
  tempo <= bcd(m) & bcd(s);
  vinte <= bcd(c);
  binario <= std_logic_vector(n);
  anel <= r;
  letras: entity work.hex_shift_decouder port map(p,palavra);
  process(CLOCK_50)
  begin
    if rising_edge(CLOCK_50) then
      if rst='1' then
        s<=0; m<=0; r<=ANEL_INICIAL;
        if DECRESCENTE then c<=MAX_DEC; n<=to_unsigned(MAX_BIN,4);
        else c<=0; n<=x"0";
        end if;
        p<="1000";
      elsif rodando='1' then
        if segundo='1' then
          -- Modulo MAX_DEC+1. O teste vem antes da soma ou subtracao.
          if DECRESCENTE then
            if c=0 then c<=MAX_DEC; else c<=c-1; end if;
          elsif c=MAX_DEC then c<=0;
          else c<=c+1;
          end if;
          if s=MAX_SEG then
            s<=0;
            if m=MAX_MIN then m<=0; else m<=m+1; end if;
          else s<=s+1;
          end if;
        end if;
        if meio='1' then
          if DECRESCENTE then
            if n=0 then n<=to_unsigned(MAX_BIN,4); else n<=n-1; end if;
          elsif n=MAX_BIN then n<=x"0";
          else n<=n+1;
          end if;
          if ch(1)='1' then
            if ANEL_DIREITA then r<=r(0) & r(3 downto 1);
            else r<=r(2 downto 0) & r(3);
            end if;
          end if;
          -- A palavra usa outro anel para ter velocidade independente.
          if ch(0)='0' and (ESQUERDA_RAPIDA or segundo='1') then p<=p(2 downto 0) & p(3);
          elsif ch(0)='1' and (DIREITA_RAPIDA or segundo='1') then p<=p(0) & p(3 downto 1);
          end if;
        end if;
      end if;
    end if;
  end process;
end architecture;
