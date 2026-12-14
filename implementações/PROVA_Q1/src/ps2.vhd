library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity ps2 is port(clk,reset,ps2_clk,ps2_dat:in std_logic; codigo:out std_logic_vector(7 downto 0); valido:out std_logic); end;
architecture rtl of ps2 is
 signal c_sync:std_logic_vector(2 downto 0):="111";
 signal d_sync:std_logic_vector(1 downto 0):="11";
 signal dados:std_logic_vector(7 downto 0):=(others=>'0');
 signal indice:natural range 0 to 10:=0;
 signal paridade:std_logic:='0';
 signal timeout:natural range 0 to 100000:=0;
begin
 process(clk)
 begin
  if rising_edge(clk) then
   c_sync<=c_sync(1 downto 0)&ps2_clk;
   d_sync<=d_sync(0)&ps2_dat;
   valido<='0';
   if reset='1' then indice<=0;timeout<=0;codigo<=x"00";
   elsif c_sync(2 downto 1)="10" then
    timeout<=0;
    if indice=0 then
     if d_sync(1)='0' then indice<=1;paridade<='0'; end if;
    elsif indice<=8 then
     dados(indice-1)<=d_sync(1);
     paridade<=paridade xor d_sync(1);
     indice<=indice+1;
    elsif indice=9 then
     paridade<=paridade xor d_sync(1);indice<=10;
    else
     indice<=0;
     if d_sync(1)='1' and paridade='1' then
      codigo<=dados;valido<='1';
     end if;
    end if;
   elsif timeout=100000 then indice<=0;
   else timeout<=timeout+1;
   end if;
  end if;
 end process;
end;
