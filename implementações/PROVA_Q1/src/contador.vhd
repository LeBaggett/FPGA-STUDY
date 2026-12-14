library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.config.all;
entity contador is port(clk,reset,novo,passo_up,passo_down:in std_logic; codigo:in std_logic_vector(7 downto 0); valor:out std_logic_vector(7 downto 0); sentido:out std_logic_vector(1 downto 0)); end;
architecture rtl of contador is
 signal n:natural range 0 to MAX_CONTAGEM:=0;
 signal dir:std_logic_vector(1 downto 0):="00";
 signal soltura:std_logic:='0';
begin
 valor<=std_logic_vector(to_unsigned(n,8));sentido<=dir;
 process(clk)
 begin
  if rising_edge(clk) then
   if reset='1' then n<=0;dir<="00";soltura<='0';
   elsif novo='1' then
    if codigo=x"F0" then soltura<='1';
    elsif soltura='1' then soltura<='0';
    elsif codigo=TECLA_CRESCE then dir<="01";
    elsif codigo=TECLA_DECRESCE then dir<="10";
    end if;
   else
    if dir="01" and passo_up='1' then
     if n=MAX_CONTAGEM then n<=0;else n<=n+1;end if;
    elsif dir="10" and passo_down='1' then
     if n=0 then n<=MAX_CONTAGEM;else n<=n-1;end if;
    end if;
   end if;
  end if;
 end process;
end;
