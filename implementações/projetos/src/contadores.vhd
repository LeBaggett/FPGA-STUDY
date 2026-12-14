library ieee;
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
  signal s,m : natural range 0 to 59 := 0;
  signal c : natural range 0 to 20 := 0;
  signal n : unsigned(3 downto 0) := x"0";
  signal r,p : std_logic_vector(3 downto 0) := "1000";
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
        s<=0; m<=0; c<=0; n<=x"0"; r<="1000"; p<="1000";
      elsif rodando='1' then
        if segundo='1' then
          if c=20 then c<=0; else c<=c+1; end if;
          if s=59 then
            s<=0;
            if m=59 then m<=0; else m<=m+1; end if;
          else s<=s+1;
          end if;
        end if;
        if meio='1' then
          n<=n+1; -- quatro bits descartam o carry de 15+1
          if ch(1)='1' then r<=r(0) & r(3 downto 1); end if;
          -- A palavra usa outro anel para ter velocidade independente.
          if ch(0)='0' then p<=p(2 downto 0) & p(3);
          elsif segundo='1' then p<=p(0) & p(3 downto 1);
          end if;
        end if;
      end if;
    end if;
  end process;
end architecture;
