library ieee;
use work.config_prova.all;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity movimento is
  port (
    CLOCK_50 : in std_logic;
    rst : in std_logic;
    segundo : in std_logic;
    novo : in std_logic;
    makecode : in std_logic_vector(7 downto 0);
    ch : in std_logic_vector(7 downto 0);
    rodando : in std_logic;
    quadro : in std_logic;
    posx : out std_logic_vector(9 downto 0);
    posy : out std_logic_vector(8 downto 0);
    cor : out std_logic_vector(2 downto 0)
  );
end entity;

architecture rtl of movimento is
  signal x : natural range 0 to (640-LADO) := (640-LADO)/2;
  signal y : natural range 0 to (480-LADO) := (480-LADO)/2;
  signal borda : natural range 0 to 3 := 0;
  signal tinta : unsigned(2 downto 0) := to_unsigned(COR_INICIAL,3);
  signal auto_x : natural range 64 to (576-LADO) := 64;
  signal auto_y : natural range 64 to (416-LADO) := 64;
begin
  posx <= std_logic_vector(to_unsigned(auto_x,10)) when ch(7 downto 6)="10" else std_logic_vector(to_unsigned(x,10));
  posy <= std_logic_vector(to_unsigned(auto_y,9)) when ch(7 downto 6)="10" else std_logic_vector(to_unsigned(y,9));
  cor <= std_logic_vector(tinta);
  process(CLOCK_50)
  begin
    if rising_edge(CLOCK_50) then
      if rst='1' then
        x<=(640-LADO)/2; y<=(480-LADO)/2; auto_x<=64; auto_y<=64; borda<=0; tinta<=to_unsigned(COR_INICIAL,3);
      elsif rodando='1' then
        if TROCAR_COR and segundo='1' then
          if tinta=7 then tinta<=to_unsigned(COR_INICIAL,3); else tinta<=tinta+1; end if;
        end if;
        -- Um passo por quadro evita depender da velocidade do monitor.
        if quadro='1' then
          case borda is
            when 0 => if auto_x>=(576-LADO)-1 then borda<=1; else auto_x<=auto_x+2; end if;
            when 1 => if auto_y>=(416-LADO)-1 then borda<=2; else auto_y<=auto_y+2; end if;
            when 2 => if auto_x=64 then borda<=3; else auto_x<=auto_x-2; end if;
            when 3 => if auto_y=64 then borda<=0; else auto_y<=auto_y-2; end if;
          end case;
        end if;
        if novo='1' then
          case makecode is
            when CIMA => if y>=SALTO then y<=y-SALTO; else y<=0; end if;
            when BAIXO => if y+SALTO<=480-LADO then y<=y+SALTO; else y<=480-LADO; end if;
            when ESQUERDA => if x>=SALTO then x<=x-SALTO; else x<=0; end if;
            when DIREITA => if x+SALTO<=640-LADO then x<=x+SALTO; else x<=640-LADO; end if;
            when others => null;
          end case;
        end if;
      end if;
    end if;
  end process;
end architecture;
