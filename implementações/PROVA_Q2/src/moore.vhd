library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity moore is port(clk,reset,passo:in std_logic;entrada:in std_logic_vector(3 downto 0);estado_hex:out std_logic_vector(3 downto 0);saida:out std_logic);end;
architecture rtl of moore is
 -- ADAPTE AQUI: nomes de estados e tabela para o grafo entregue na prova.
 type estado_t is (S0,S1,S2,S3);
 type linha_t is array(0 to 15) of estado_t;
 type tabela_t is array(estado_t) of linha_t;
 -- Exemplo: 0,1,0 leva S0 -> S1 -> S2 -> S3. Outros valores reiniciam.
 constant TRANSICAO:tabela_t := (
  S0=>(0=>S1,others=>S0),
  S1=>(1=>S2,others=>S0),
  S2=>(0=>S3,others=>S0),
  S3=>(0=>S1,others=>S0));
 signal atual:estado_t:=S0;
begin
 process(clk) begin
  if rising_edge(clk) then
   if reset='1' then atual<=S0;
   elsif passo='1' then atual<=TRANSICAO(atual)(to_integer(unsigned(entrada)));
   end if;
  end if;
 end process;
 -- Moore: a saida depende somente do estado atual.
 saida<='1' when atual=S3 else '0';
 estado_hex<=std_logic_vector(to_unsigned(estado_t'pos(atual),4));
end;
