library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.config_prova.all;

-- AP2. A pagina apenas escolhe qual sinal destacar em LEDG7.
entity modulacao is
  port (
    CLOCK_50 : in std_logic;
    rst : in std_logic;
    ch : in std_logic_vector(7 downto 0);
    rodando : in std_logic;
    ondas : out std_logic_vector(7 downto 0);
    leitura : out std_logic_vector(15 downto 0)
  );
end entity;
architecture rtl of modulacao is
  -- A serra percorre 0..N-1. O triangulo sobe e desce em 2*N ciclos.
  constant N_SER : positive := 50000000/SERRA_HZ;
  constant N_TRI : positive := 25000000/TRI_HZ;
  constant REF_SER : natural := (N_SER*DUTY_PCT+50)/100;
  -- No triangulo o pico precisa ser incluido para produzir 100%.
  function referencia return natural is
  begin
    if DUTY_PCT=100 then return N_TRI+1; end if;
    return (N_TRI*DUTY_PCT+50)/100;
  end;
  function bcd(n:natural) return std_logic_vector is
  begin
    return std_logic_vector(to_unsigned(n/100,4) & to_unsigned((n/10) mod 10,4) & to_unsigned(n mod 10,4));
  end;
  signal serra,tri,ca,cb,principal : std_logic;
  signal abc : std_logic_vector(2 downto 0);
begin
  rampa: entity work.pwm_portadora generic map(N_SER-1,false)
    port map(CLOCK_50,rst,REF_SER,serra);
  simetrico: entity work.pwm_portadora generic map(N_TRI,true)
    port map(CLOCK_50,rst,referencia,tri);
  par: entity work.pwm_complementar generic map(DIV_PAR,LIMIAR_PAR)
    port map(CLOCK_50,rst,ca,cb);
  -- 36 amostras por periodo de seno. Arredondamento ao ciclo mais proximo.
  rede: entity work.spwm generic map(DIV_PORTADORA,(50000000+18*SENO_HZ)/(36*SENO_HZ))
    port map(CLOCK_50,rst,abc);
  with ch(7 downto 6) select principal <=
    serra when "00", tri when "01", ca when "10", abc(0) when others;
  ondas <= principal & abc & cb & ca & tri & serra when rodando='1' else x"00";
  with ch(7 downto 6) select leitura <=
    x"1" & bcd(DUTY_PCT) when "00",
    x"2" & bcd(DUTY_PCT) when "01",
    x"3" & bcd(((256-LIMIAR_PAR)*100+128)/256) when "10",
    x"4" & bcd(SENO_HZ) when others;
end architecture;
