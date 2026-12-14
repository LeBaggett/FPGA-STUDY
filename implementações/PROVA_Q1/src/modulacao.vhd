library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.config.all;
entity modulacao is port(clk,reset:in std_logic;pwm:out std_logic;spwm:out std_logic_vector(2 downto 0));end;
architecture rtl of modulacao is
 constant NP:positive:=50000000/PWM_HZ;
 constant NS:positive:=50000000/(36*SPWM_HZ);
 signal cp:natural range 0 to NP-1:=0;
 signal cs:natural range 0 to NS-1:=0;
 signal fase:natural range 0 to 35:=0;
 type tabela is array(0 to 35) of natural range 0 to 255;
 constant seno:tabela:=(128,150,171,192,210,225,238,247,253,255,253,247,238,225,210,192,171,150,128,105,84,63,45,30,17,8,2,0,2,8,17,30,45,63,84,105);
 signal portadora:natural range 0 to 255:=0;
begin
 process(clk)
 begin
  if rising_edge(clk) then
   if reset='1' then cp<=0;cs<=0;fase<=0;portadora<=0;pwm<='0';spwm<="000";
   else
    if cp=NP-1 then cp<=0;else cp<=cp+1;end if;
    if cp < (NP*PWM_PERCENTUAL)/100 then pwm<='1';else pwm<='0';end if;
    if cs=NS-1 then
     cs<=0;
     if fase=35 then fase<=0;else fase<=fase+1;end if;
    else cs<=cs+1;end if;
    if portadora=255 then portadora<=0;else portadora<=portadora+1;end if;
    if seno(fase)>portadora then spwm(0)<='1';else spwm(0)<='0';end if;
    if seno((fase+24) mod 36)>portadora then spwm(1)<='1';else spwm(1)<='0';end if;
    if seno((fase+12) mod 36)>portadora then spwm(2)<='1';else spwm(2)<='0';end if;
   end if;
  end if;
 end process;
end;
