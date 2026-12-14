library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.config_prova.all;

-- Teste rapido para os valores atuais de config_prova. Nao precisa esperar 1 s.
entity prova_tb is end;
architecture teste of prova_tb is
  signal clk,passo : std_logic := '0';
  signal rst,run : std_logic := '1';
  signal sw,ondas,dec : std_logic_vector(7 downto 0) := x"00";
  signal leitura,tempo : std_logic_vector(15 downto 0);
  signal estado : std_logic_vector(8 downto 0);
  signal comp : std_logic_vector(2 downto 0);
  signal binario,anel : std_logic_vector(3 downto 0);
  signal palavra : std_logic_vector(27 downto 0);
  signal pronto : boolean := false;
begin
  clk<=not clk after 10 ns when not pronto else '0';
  pwm: entity work.modulacao port map(clk,rst,sw,run,ondas,leitura);
  fsm: entity work.maquinas port map(clk,rst,passo,sw,estado,comp);
  cont: entity work.contadores port map(clk,rst,passo,passo,run,sw,tempo,dec,binario,anel,palavra);
  process
    procedure ciclo is
    begin
      wait until rising_edge(clk); wait for 1 ns;
    end;
    variable altos,tri_altos : integer := 0;
    constant ns : integer := 50000000/SERRA_HZ;
    constant nt : integer := 25000000/TRI_HZ;
  begin
    ciclo;
    if PALAVRA_PROVA="UFC" then
      assert palavra="1000001" & "0001110" & "1000110" & "1111111" severity failure;
    end if;
    rst<='0'; passo<='1';
    for i in 2 downto 0 loop
      sw(0)<=SEQUENCIA(i); ciclo;
      if i=2 and DECRESCENTE and MAX_BIN>0 then
        assert unsigned(binario)=MAX_BIN-1 severity failure;
      end if;
    end loop;
    assert estado(2 downto 0)="111" severity failure;
    rst<='1'; ciclo; rst<='0';
    sw(3 downto 0)<=LIGAR; ciclo;
    assert estado(3)='1' severity failure;
    for i in 2 downto 0 loop
      sw(3 downto 0)<=DESLIGAR(i*4+3 downto i*4); ciclo;
    end loop;
    assert estado(3)='0' severity failure;
    passo<='0'; rst<='1'; ciclo; rst<='0';
    -- Um periodo de cada portadora. O pico triangular aparece uma vez.
    for i in 1 to ns+2*nt loop
      ciclo;
      if i<=ns and ondas(0)='1' then altos:=altos+1; end if;
      if i<=2*nt and ondas(1)='1' then tri_altos:=tri_altos+1; end if;
      assert ondas(2)/=ondas(3) severity failure;
    end loop;
    assert altos=(ns*DUTY_PCT+50)/100 severity failure;
    assert abs(tri_altos*100-2*nt*DUTY_PCT)<=200 severity failure;
    for i in 0 to 3 loop
      sw(7 downto 6)<=std_logic_vector(to_unsigned(i,2)); ciclo;
      assert unsigned(leitura(15 downto 12))=i+1 severity failure;
    end loop;
    run<='0'; ciclo; assert ondas=x"00" severity failure;
    report "PASSOU " & PALAVRA_PROVA & " PWM alto/periodo " & integer'image(altos) & "/" & integer'image(ns);
    pronto<=true;
    wait;
  end process;
end;
