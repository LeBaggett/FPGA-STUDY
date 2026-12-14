library ieee;
use work.config_prova.all;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity teclado is
  port (
    CLOCK_50 : in std_logic;
    rst : in std_logic;
    PS2_CLK : in std_logic;
    PS2_DAT : in std_logic;
    makecode : out std_logic_vector(7 downto 0);
    prefixo : out std_logic_vector(7 downto 0);
    ultimo : out std_logic_vector(7 downto 0);
    novo : out std_logic;
    quadros : out std_logic_vector(32 downto 0)
  );
end entity;

architecture rtl of teclado is
  signal ck : std_logic_vector(2 downto 0) := "111";
  signal d : std_logic_vector(1 downto 0) := "11";
  signal frame : std_logic_vector(9 downto 0);
  signal hist : std_logic_vector(32 downto 0) := (others=>'0');
  signal i : natural range 0 to 10 := 0;
  signal espera : natural range 0 to (50*TIMEOUT_US) := 0;
  signal soltando,par : std_logic := '0';
begin
  quadros <= hist;
  process(CLOCK_50)
    variable codigo : std_logic_vector(7 downto 0);
  begin
    if rising_edge(CLOCK_50) then
      ck <= ck(1 downto 0) & PS2_CLK;
      d <= d(0) & PS2_DAT;
      novo <= '0';
      if rst='1' then
        i<=0; espera<=0; soltando<='0'; hist<=(others=>'0');
        makecode<=x"00"; prefixo<=x"00"; ultimo<=x"00";
      elsif ck(2 downto 1)="10" then
        espera<=0;
        -- Start, oito dados LSB primeiro, paridade impar, stop.
        if i=0 then
          if d(1)='0' then frame(0)<='0'; i<=1; par<='0'; end if;
        elsif i<10 then
          frame(i)<=d(1); par<=par xor d(1); i<=i+1;
        else
          i<=0;
          codigo:=frame(8 downto 1);
          if par='1' and d(1)='1' then
            hist<=hist(21 downto 0) & d(1) & frame;
            if soltando='1' then ultimo<=codigo; soltando<='0';
            elsif codigo=x"F0" then prefixo<=codigo; soltando<='1';
            elsif codigo/=x"E0" then
              makecode<=codigo; novo<='1'; prefixo<=x"00"; ultimo<=x"00";
            end if;
          else soltando<='0';
          end if;
        end if;
      elsif espera=(50*TIMEOUT_US) then
        i<=0; soltando<='0'; -- descarta quadro interrompido apos TIMEOUT_US
      else espera<=espera+1;
      end if;
    end if;
  end process;
end architecture;
