library ieee;
use ieee.std_logic_1164.all;

entity botao_pulso is
    generic (CICLOS_ESTAVEIS : positive := 500000);
    port (clk, botao_n : in std_logic; pulso : out std_logic);
end entity;

architecture rtl of botao_pulso is
    signal meta, sincronizado, estavel : std_logic := '1';
    signal cont : natural range 0 to CICLOS_ESTAVEIS - 1 := 0;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            meta <= botao_n;
            sincronizado <= meta;
            pulso <= '0';

            -- Aceita a mudanca apos N amostras consecutivas do novo nivel.
            if sincronizado = estavel then
                cont <= 0;
            elsif cont = CICLOS_ESTAVEIS - 1 then
                estavel <= sincronizado;
                cont <= 0;
                if sincronizado = '0' then
                    pulso <= '1';  -- Um ciclo somente ao apertar.
                end if;
            else
                cont <= cont + 1;
            end if;
        end if;
    end process;
end architecture;
