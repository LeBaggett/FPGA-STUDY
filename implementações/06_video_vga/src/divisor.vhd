library ieee;
use work.config_prova.all;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity divisor is
  port (
    CLOCK_50 : in std_logic;
    rst : in std_logic;
    meio : out std_logic;
    segundo : out std_logic;
    pisca : out std_logic
  );
end entity;

architecture rtl of divisor is
  constant LIMITE : positive := 50000*PASSO_MS;
  signal n : natural range 0 to LIMITE-1 := 0;
  signal fase, luz : std_logic := '0';
begin
  -- 50 mil ciclos por ms. Enables duram somente 20 ns.
  meio <= '1' when n=LIMITE-1 else '0';
  segundo <= fase when n=LIMITE-1 else '0';
  pisca <= luz;
  process(CLOCK_50)
  begin
    if rising_edge(CLOCK_50) then
      if rst='1' then n<=0; fase<='0'; luz<='0';
      elsif n=LIMITE-1 then
        n<=0;
        fase<=not fase;
        if fase='1' then luz<=not luz; end if;
      else n<=n+1;
      end if;
    end if;
  end process;
end architecture;
