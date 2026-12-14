library ieee;
use ieee.std_logic_1164.all;
use work.config.all;
entity base_tempo is port(clk,reset:in std_logic; passo_up,passo_down:out std_logic); end;
architecture rtl of base_tempo is
 constant N_UP:positive:=50000*MS_CRESCE;
 constant N_DOWN:positive:=50000*MS_DECRESCE;
 signal cu:natural range 0 to N_UP-1:=0;
 signal cd:natural range 0 to N_DOWN-1:=0;
begin
 process(clk)
 begin
  if rising_edge(clk) then
   passo_up<='0';passo_down<='0';
   if reset='1' then cu<=0;cd<=0;
   else
    if cu=N_UP-1 then cu<=0;passo_up<='1';else cu<=cu+1;end if;
    if cd=N_DOWN-1 then cd<=0;passo_down<='1';else cd<=cd+1;end if;
   end if;
  end if;
 end process;
end;
