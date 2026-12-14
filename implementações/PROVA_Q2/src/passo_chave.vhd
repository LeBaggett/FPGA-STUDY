library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.config.all;
entity passo_chave is port(clk,reset,chave:in std_logic;pulso:out std_logic);end;
architecture rtl of passo_chave is
 signal meta,sync,estavel:std_logic:='0';
 signal cont:natural range 0 to 50000*ANTIRRUIDO_MS:=0;
begin
 process(clk)begin
  if rising_edge(clk) then
   meta<=chave;sync<=meta;pulso<='0';
   if reset='1' then cont<=0;estavel<='0';
   elsif sync=estavel then cont<=0;
   elsif cont=50000*ANTIRRUIDO_MS then
    estavel<=sync;cont<=0;
    if sync='1' then pulso<='1';end if;
   else cont<=cont+1;
   end if;
  end if;
 end process;
end;
