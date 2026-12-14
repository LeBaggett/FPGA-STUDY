library ieee;
use work.config_prova.all;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity video is
  port (
    CLOCK_50 : in std_logic;
    ch : in std_logic_vector(7 downto 0);
    posx : in std_logic_vector(9 downto 0);
    posy : in std_logic_vector(8 downto 0);
    cor : in std_logic_vector(2 downto 0);
    quadro : out std_logic;
    pixel : out std_logic;
    ativo : out std_logic;
    VGA_HS : out std_logic;
    VGA_VS : out std_logic;
    rgb : out std_logic_vector(11 downto 0)
  );
end entity;

architecture rtl of video is
  signal h : natural range 0 to 799 := 0;
  signal v : natural range 0 to 524 := 0;
  signal fase : std_logic := '0';
  signal endereco : natural range 0 to 10799;
  signal dentro : std_logic;
  signal dado : std_logic_vector(11 downto 0);
begin
  memoria: entity work.plot_imagem port map(CLOCK_50,endereco,dado);
  pixel<=fase;
  quadro<='1' when h=799 and v=524 and fase='1' else '0';
  -- Escalas 1,2,4,8 por deslocamento. O centro fica fixo mesmo com recorte.
  process(h,v,ch)
    variable col,lin : integer;
  begin
    col:=h-464; lin:=v-275;
    case ch(1 downto 0) is
      when "01" => col:=(h+168)/2-256; lin:=(v+327)/2-256;
      when "10" => col:=(h+288)/4-128; lin:=(v+417)/4-128;
      when "11" => col:=(h+528)/8-64; lin:=(v+597)/8-64;
      when others => col:=col+60; lin:=lin+45;
    end case;
    endereco<=0; dentro<='0';
    if col>=0 and col<120 and lin>=0 and lin<90 then dentro<='1'; endereco<=lin*120+col; end if;
  end process;
  process(CLOCK_50)
    variable x,y,a,b : integer;
    variable tinta : std_logic_vector(11 downto 0);
  begin
    if rising_edge(CLOCK_50) then
      fase<=not fase;
      -- Fase 0 le a ROM. Fase 1 registra tudo na descida do clock do DAC.
      if fase='1' then
        if h=799 then
          h<=0;
          if v=524 then v<=0; else v<=v+1; end if;
        else h<=h+1;
        end if;
        VGA_HS<='1'; VGA_VS<='1';
        if h<96 then VGA_HS<='0'; end if;
        if v<2 then VGA_VS<='0'; end if;
        x:=h-144; y:=v-35;
        a:=to_integer(unsigned(posx)); b:=to_integer(unsigned(posy));
        tinta(11 downto 8):=(others=>cor(2));
        tinta(7 downto 4):=(others=>cor(1));
        tinta(3 downto 0):=(others=>cor(0));
        rgb<=x"000"; ativo<='0';
        if x>=0 and x<640 and y>=0 and y<480 then
          ativo<='1';
          if ch(7 downto 6)="00" then
            if dentro='1' then rgb<=dado; end if;
          else
            if x>=64 and x<576 and y>=64 and y<416 then
              if ch(7 downto 6)="01" then rgb<=tinta;
              elsif x=64 or x=575 or y=64 or y=415 then rgb<=x"888";
              end if;
            end if;
            if ch(7)='1' and x>=a and x<a+LADO and y>=b and y<b+LADO then rgb<=tinta; end if;
          end if;
        end if;
      end if;
    end if;
  end process;
end architecture;
