library ieee;
use ieee.std_logic_1164.all;

entity mealy_010 is
    port (clk, reset, passo, bit_in : in std_logic; detectou : out std_logic);
end entity;

architecture rtl of mealy_010 is
    type estado_t is (INICIO, VI_0, VI_01);
    signal estado, proximo : estado_t;
begin
    process(estado, bit_in)
    begin
        proximo <= INICIO;
        detectou <= '0';
        case estado is
            when INICIO =>
                if bit_in = '0' then proximo <= VI_0; end if;
            when VI_0 =>
                if bit_in = '1' then proximo <= VI_01;
                else proximo <= VI_0;
                end if;
            when VI_01 =>
                if bit_in = '0' then
                    detectou <= '1';
                    proximo <= VI_0;  -- O zero final pode iniciar outro 010.
                end if;
        end case;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then estado <= INICIO;
            elsif passo = '1' then estado <= proximo;
            end if;
        end if;
    end process;
end architecture;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mealy_grafo is
    port (
        clk, reset, passo, bit_in : in std_logic;
        saida : out std_logic;
        codigo_estado : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of mealy_grafo is
    type estado_t is (A, B, C, D, E, F, G, H, I, J, L, M, N);
    type arco_t is record
        destino : estado_t;
        valor : std_logic;
    end record;
    type tabela_t is array (estado_t, 0 to 1) of arco_t;

    -- Uma linha por estado, colunas para entrada 0 e 1.
    constant ARCOS : tabela_t := (
        A => ((A, '0'), (B, '1')),
        B => ((B, '0'), (C, '1')),
        C => ((D, '0'), (J, '1')),
        D => ((E, '0'), (I, '0')),
        E => ((C, '1'), (F, '1')),
        F => ((F, '0'), (A, '1')),
        G => ((H, '1'), (E, '0')),
        H => ((J, '1'), (I, '0')),
        I => ((D, '1'), (H, '1')),
        J => ((L, '1'), (G, '0')),
        L => ((L, '0'), (M, '1')),
        M => ((N, '0'), (M, '0')),
        N => ((N, '1'), (G, '0'))
    );
    signal estado : estado_t;
    signal arco : arco_t;
begin
    arco <= ARCOS(estado, 1) when bit_in = '1' else ARCOS(estado, 0);
    saida <= arco.valor;
    codigo_estado <= std_logic_vector(to_unsigned(estado_t'pos(estado) + 1, 4));

    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then estado <= A;
            elsif passo = '1' then estado <= arco.destino;
            end if;
        end if;
    end process;
end architecture;
