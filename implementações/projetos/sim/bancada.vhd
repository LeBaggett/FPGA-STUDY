library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bancada is end;
architecture teste of bancada is
  signal clk,rst,passo,meio,seg,novo,fim,pixel,ativo,hs,vs : std_logic := '0';
  signal run,ck,d : std_logic := '1';
  signal sw,makecode,prefixo,ultimo,vinte : std_logic_vector(7 downto 0) := x"00";
  signal hist : std_logic_vector(32 downto 0);
  signal estado,y : std_logic_vector(8 downto 0);
  signal comp,cor : std_logic_vector(2 downto 0);
  signal x : std_logic_vector(9 downto 0);
  signal tempo : std_logic_vector(15 downto 0);
  signal binario,anel : std_logic_vector(3 downto 0);
  signal palavra : std_logic_vector(27 downto 0);
  signal rgb : std_logic_vector(11 downto 0);
begin
  clk <= not clk after 10 ns;
  f: entity work.maquinas port map(clk,rst,passo,sw,estado,comp);
  t: entity work.teclado port map(clk,rst,ck,d,makecode,prefixo,ultimo,novo,hist);
  m: entity work.movimento port map(clk,rst,seg,novo,makecode,sw,run,fim,x,y,cor);
  v: entity work.video port map(clk,sw,x,y,cor,fim,pixel,ativo,hs,vs,rgb);
  c: entity work.contadores port map(clk,rst,meio,seg,run,sw,tempo,vinte,binario,anel,palavra);

  process
    procedure ciclo is
    begin
      wait until rising_edge(clk); wait for 1 ns;
    end;
    procedure entrada(n:natural) is
    begin
      sw<=std_logic_vector(to_unsigned(n,8)); passo<='1'; ciclo; passo<='0';
    end;
    procedure envia(codigo:std_logic_vector(7 downto 0); erro:std_logic:='0') is
      variable p : std_logic := '1';
      variable quadro : std_logic_vector(10 downto 0);
    begin
      for k in 0 to 7 loop p:=p xor codigo(k); end loop;
      quadro:='1' & (p xor erro) & codigo & '0';
      for k in 0 to 10 loop
        d<=quadro(k); wait for 5 us; ck<='0'; wait for 35 us; ck<='1'; wait for 30 us;
      end loop;
    end;
    variable visiveis,baixos_h,baixos_v,azuis : natural := 0;
  begin
    rst<='1'; ciclo; rst<='0';
    entrada(0); assert estado(2 downto 0)="001" severity failure;
    entrada(0); assert estado(2 downto 0)="000" severity failure;
    entrada(0); entrada(1); entrada(0);
    assert estado(2 downto 0)="111" and estado(8 downto 5)=x"2" severity failure;
    entrada(15); assert estado(3)='1' severity failure;
    entrada(10); entrada(4); entrada(2);
    assert estado(3)='0' severity failure;
    for k in 0 to 255 loop
      sw<=std_logic_vector(to_unsigned(k,8)); wait for 1 ns;
      if k/16 < k mod 16 then assert comp="100" severity failure;
      elsif k/16 = k mod 16 then assert comp="010" severity failure;
      else assert comp="001" severity failure;
      end if;
    end loop;
    -- Acelera o tempo injetando enables em vez de esperar uma hora.
    meio<='1'; seg<='1'; ciclo;
    assert anel="0100" and tempo=x"0001" and palavra(27 downto 21)="0001000" severity failure;
    for k in 2 to 3600 loop
      ciclo;
      if k=21 then assert vinte=x"00" severity failure; end if;
      if k=60 then assert tempo=x"0100" severity failure; end if;
    end loop;
    assert tempo=x"0000" severity failure;
    meio<='0'; seg<='0';
    envia(x"23",'1'); assert makecode=x"00" severity failure;
    envia(x"23"); envia(x"F0"); envia(x"23");
    assert makecode=x"23" and prefixo=x"F0" and ultimo=x"23" and unsigned(x)=312 severity failure;
    assert hist(30 downto 23)=x"23" and hist(19 downto 12)=x"F0" and hist(8 downto 1)=x"23" severity failure;
    sw<=x"40"; rst<='1'; ciclo; rst<='0';
    wait until fim='1';
    for k in 1 to 800*525 loop
      wait until rising_edge(pixel); wait for 1 ns;
      if ativo='1' then visiveis:=visiveis+1; end if;
      if hs='0' then baixos_h:=baixos_h+1; end if;
      if vs='0' then baixos_v:=baixos_v+1; end if;
      if rgb=x"00F" then azuis:=azuis+1; end if;
    end loop;
    assert visiveis=640*480 and baixos_h=96*525 and baixos_v=2*800 and azuis=512*352 severity failure;
    report "PASSOU: FSM, comparador, tempo, anel, PS2, movimento e VGA";
    wait;
  end process;
end;
