library ieee;
use work.config_prova.all;
use ieee.std_logic_1164.all;

entity moore_010 is
    port (
        clk, reset, passo, bit_in : in std_logic;
        progresso : out std_logic_vector(2 downto 0)
    );
end entity;

architecture rtl of moore_010 is
    type estado_t is (INICIO, UM, DOIS, COMPLETO);
    signal estado : estado_t;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                estado <= INICIO;
            elsif passo = '1' then
                case estado is
                    when INICIO | DOIS =>
                        if (estado=INICIO and bit_in=SEQUENCIA(2)) or
                           (estado=DOIS and bit_in=SEQUENCIA(0)) then
                            if estado = DOIS then
                                estado <= COMPLETO;
                            else
                                estado <= UM;
                            end if;
                        else
                            estado <= INICIO;
                        end if;
                    when UM =>
                        -- A lista exige reinicio sem sobreposicao em caso de erro.
                        if bit_in=SEQUENCIA(1) then estado <= DOIS;
                        else estado <= INICIO;
                        end if;
                    when COMPLETO => estado <= INICIO;
                end case;
            end if;
        end if;
    end process;

    with estado select progresso <=
        "000" when INICIO, "001" when UM,
        "011" when DOIS, "111" when COMPLETO;
end architecture;

library ieee;
use work.config_prova.all;
use ieee.std_logic_1164.all;

entity moore_codigo is
    port (
        clk, reset, passo : in std_logic;
        entrada : in std_logic_vector(3 downto 0);
        ativo : out std_logic
    );
end entity;

architecture rtl of moore_codigo is
    type estado_t is (INATIVO, ATIVADO, PRIMEIRO_OK, SEGUNDO_OK);
    signal estado : estado_t;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                estado <= INATIVO;
            elsif passo = '1' then
                case estado is
                    when INATIVO =>
                        if entrada = LIGAR then estado <= ATIVADO; end if;
                    when ATIVADO =>
                        if entrada = DESLIGAR(11 downto 8) then estado <= PRIMEIRO_OK; end if;
                    when PRIMEIRO_OK =>
                        if entrada = DESLIGAR(7 downto 4) then estado <= SEGUNDO_OK;
                        else estado <= ATIVADO;
                        end if;
                    when SEGUNDO_OK =>
                        if entrada = DESLIGAR(3 downto 0) then estado <= INATIVO;
                        else estado <= ATIVADO;
                        end if;
                end case;
            end if;
        end if;
    end process;
    ativo <= '0' when estado = INATIVO else '1';
end architecture;

