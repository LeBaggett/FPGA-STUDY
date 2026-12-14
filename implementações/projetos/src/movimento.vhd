library ieee;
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
  signal x : natural range 0 to 608 := 304;
  signal y : natural range 0 to 448 := 224;
  signal borda : natural range 0 to 3 := 0;
  signal tinta : unsigned(2 downto 0) := "001";
  signal auto_x : natural range 64 to 544 := 64;
  signal auto_y : natural range 64 to 384 := 64;
begin
  posx <= std_logic_vector(to_unsigned(auto_x,10)) when ch(7 downto 6)="10" else std_logic_vector(to_unsigned(x,10));
  posy <= std_logic_vector(to_unsigned(auto_y,9)) when ch(7 downto 6)="10" else std_logic_vector(to_unsigned(y,9));
  cor <= std_logic_vector(tinta);
  process(CLOCK_50)
  begin
    if rising_edge(CLOCK_50) then
      if rst='1' then
        x<=304; y<=224; auto_x<=64; auto_y<=64; borda<=0; tinta<="001";
      elsif rodando='1' then
        if segundo='1' then
          if tinta=7 then tinta<="001"; else tinta<=tinta+1; end if;
        end if;
        -- Um passo por quadro evita depender da velocidade do monitor.
        if quadro='1' then
          case borda is
            when 0 => if auto_x=544 then borda<=1; else auto_x<=auto_x+2; end if;
            when 1 => if auto_y=384 then borda<=2; else auto_y<=auto_y+2; end if;
            when 2 => if auto_x=64 then borda<=3; else auto_x<=auto_x-2; end if;
            when 3 => if auto_y=64 then borda<=0; else auto_y<=auto_y-2; end if;
          end case;
        end if;
        if novo='1' then
          case makecode is
            when x"1D" => if y>=8 then y<=y-8; end if; -- W
            when x"1B" => if y<448 then y<=y+8; end if; -- S
            when x"1C" => if x>=8 then x<=x-8; end if; -- A
            when x"23" => if x<608 then x<=x+8; end if; -- D
            when others => null;
          end case;
        end if;
      end if;
    end if;
  end process;
end architecture;
