library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity teste is end;
architecture tb of teste is
 signal clk,reset,ck,d,novo,up,down:std_logic:='0';
 signal codigo,valor:std_logic_vector(7 downto 0);
 signal sentido:std_logic_vector(1 downto 0);
begin
 clk<=not clk after 10 ns;
 rx:entity work.ps2 port map(clk,reset,ck,d,codigo,novo);
 cnt:entity work.contador port map(clk,reset,novo,up,down,codigo,valor,sentido);
 process
  procedure passo is begin wait until rising_edge(clk);wait for 1 ns;end;
  procedure byte_ps2(b:std_logic_vector(7 downto 0)) is
   variable parity:std_logic:='1'; variable frame:std_logic_vector(10 downto 0);
  begin
   for i in 0 to 7 loop parity:=parity xor b(i);end loop;
   frame:='1'&parity&b&'0';
   for i in 0 to 10 loop d<=frame(i);wait for 10 us;ck<='0';wait for 30 us;ck<='1';wait for 30 us;end loop;
  end;
 begin
  ck<='1';d<='1';reset<='1';passo;reset<='0';
  byte_ps2(x"1C");passo;assert sentido="01" severity failure;
  up<='1';passo;up<='0';assert valor=x"01" severity failure;
  byte_ps2(x"F0");byte_ps2(x"1C");passo;assert sentido="01" severity failure;
  byte_ps2(x"32");passo;assert sentido="10" severity failure;
  down<='1';passo;down<='0';assert valor=x"00" severity failure;
  report "PASSOU Q1: PS2, make/break, duas direcoes e HEX";wait;
 end process;
end;
