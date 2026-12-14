library ieee;
use work.config_prova.all;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity controle is
  port (
    CLOCK_50 : in std_logic;
    KEY : in std_logic_vector(3 downto 0);
    SW : in std_logic_vector(7 downto 0);
    rst : out std_logic;
    passo : out std_logic;
    modo : out std_logic_vector(2 downto 0);
    rodando : out std_logic;
    ch : out std_logic_vector(7 downto 0)
  );
end entity;

architecture rtl of controle is
  signal btn : std_logic_vector(3 downto 0);
  signal pagina : unsigned(2 downto 0) := to_unsigned(PAGINA_INICIAL,3);
  signal run : std_logic := '1';
  signal meta : std_logic_vector(7 downto 0);
begin
  -- Dois registradores para entradas externas. Ajuste SW antes de dar passo.
  botoes: for k in 0 to 3 generate
    filtro: entity work.botao_pulso generic map(50000*DEBOUNCE_MS) port map(CLOCK_50, KEY(k), btn(k));
  end generate;
  process(CLOCK_50)
  begin
    if rising_edge(CLOCK_50) then
      meta <= SW;
      ch <= meta;
      if btn(0)='1' then
        pagina <= to_unsigned(PAGINA_INICIAL,3);
        run <= '1';
      else
        if btn(1)='1' then run <= not run; end if;
        if btn(3)='1' then pagina <= pagina+1; end if;
      end if;
    end if;
  end process;
  rst <= btn(0);
  passo <= btn(2);
  rodando <= run;
  modo <= std_logic_vector(pagina);
end architecture;
