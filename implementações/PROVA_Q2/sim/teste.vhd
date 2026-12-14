library ieee;
use ieee.std_logic_1164.all;
entity teste is end;
architecture tb of teste is
 signal clk,reset,passo,saida:std_logic:='0';
 signal entrada,estado:std_logic_vector(3 downto 0):=x"0";
begin
 clk<=not clk after 10 ns;
 dut:entity work.moore port map(clk,reset,passo,entrada,estado,saida);
 process
  procedure borda is begin wait until rising_edge(clk);wait for 1 ns;end;
 begin
  reset<='1';borda;reset<='0';assert estado=x"0" and saida='0' severity failure;
  passo<='1';entrada<=x"0";borda;assert estado=x"1" and saida='0' severity failure;
  entrada<=x"1";borda;assert estado=x"2" severity failure;
  entrada<=x"0";borda;assert estado=x"3" and saida='1' severity failure;
  passo<='0';entrada<=x"9";borda;assert estado=x"3" and saida='1' severity failure;
  passo<='1';borda;assert estado=x"0" and saida='0' severity failure;
  report "PASSOU Q2: passos, estado e saida Moore";wait;
 end process;
end;
