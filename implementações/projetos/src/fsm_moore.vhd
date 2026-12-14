library ieee;
use ieee.std_logic_1164.all;

entity moore_010 is
    port (
        clk, reset, passo, bit_in : in std_logic;
        progresso : out std_logic_vector(2 downto 0)
    );
end entity;

architecture rtl of moore_010 is
    type estado_t is (INICIO, VI_0, VI_01, VI_010);
    signal estado : estado_t;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                estado <= INICIO;
            elsif passo = '1' then
                case estado is
                    when INICIO | VI_01 =>
                        if bit_in = '0' then
                            if estado = VI_01 then
                                estado <= VI_010;
                            else
                                estado <= VI_0;
                            end if;
                        else
                            estado <= INICIO;
                        end if;
                    when VI_0 =>
                        -- A lista exige reinicio sem sobreposicao em caso de erro.
                        if bit_in = '1' then estado <= VI_01;
                        else estado <= INICIO;
                        end if;
                    when VI_010 => estado <= INICIO;
                end case;
            end if;
        end if;
    end process;

    with estado select progresso <=
        "000" when INICIO, "001" when VI_0,
        "011" when VI_01, "111" when VI_010;
end architecture;

library ieee;
use ieee.std_logic_1164.all;

entity moore_codigo is
    port (
        clk, reset, passo : in std_logic;
        entrada : in std_logic_vector(3 downto 0);
        ativo : out std_logic
    );
end entity;

architecture rtl of moore_codigo is
    type estado_t is (INATIVO, ATIVADO, VI_10, VI_10_4);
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
                        if entrada = x"F" then estado <= ATIVADO; end if;
                    when ATIVADO =>
                        if entrada = x"A" then estado <= VI_10; end if;
                    when VI_10 =>
                        if entrada = x"4" then estado <= VI_10_4;
                        else estado <= ATIVADO;
                        end if;
                    when VI_10_4 =>
                        if entrada = x"2" then estado <= INATIVO;
                        else estado <= ATIVADO;
                        end if;
                end case;
            end if;
        end if;
    end process;
    ativo <= '0' when estado = INATIVO else '1';
end architecture;

