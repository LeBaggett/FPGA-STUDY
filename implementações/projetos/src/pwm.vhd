library ieee;
use ieee.std_logic_1164.all;

entity pwm_portadora is
    generic (
        TOPO : positive := 4999;
        TRIANGULAR : boolean := false
    );
    port (
        clk, reset : in std_logic;
        referencia : in natural range 0 to TOPO + 1;
        pwm : out std_logic
    );
end entity;

architecture rtl of pwm_portadora is
    signal cont : natural range 0 to TOPO;
    signal subindo : std_logic;
    signal ref_ativa : natural range 0 to TOPO + 1;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                cont <= 0;
                subindo <= '1';
                ref_ativa <= referencia;
                pwm <= '0';
            else
                -- Compara amostras registradas. O resultado tem um ciclo de atraso.
                if cont < ref_ativa then	
                    pwm <= '1';
                else
                    pwm <= '0';
                end if;

                -- Captura a referencia para o proximo periodo, ao retornar a zero.
                if TRIANGULAR then
                    if subindo = '1' then
                        if cont = TOPO then
                            cont <= cont - 1;
                            subindo <= '0';
                            if TOPO = 1 then
                                ref_ativa <= referencia;
                            end if;
                        else
                            cont <= cont + 1;
                        end if;
                    elsif cont = 0 then
                        cont <= 1;
                        subindo <= '1';
                    else
                        cont <= cont - 1;
                        if cont = 1 then
                            ref_ativa <= referencia;
                        end if;
                    end if;
                elsif cont = TOPO then
                    cont <= 0;
                    ref_ativa <= referencia;
                else
                    cont <= cont + 1;
                end if;
            end if;
        end if;
    end process;
end architecture;

library ieee;
use ieee.std_logic_1164.all;

entity ajuste_duty is
    generic (PASSO : positive := 500; MAX_REF : positive := 5000);
    port (
        clk, reset, inc, dec : in std_logic;
        referencia : out natural range 0 to MAX_REF
    );
end entity;

architecture rtl of ajuste_duty is
    signal ref : natural range 0 to MAX_REF;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                ref <= MAX_REF / 2;
            elsif dec = '1' and inc = '0' then
                if ref >= PASSO then
                    ref <= ref - PASSO;
                else
                    ref <= 0;
                end if;
            elsif inc = '1' and dec = '0' then
                if PASSO <= MAX_REF - ref then
                    ref <= ref + PASSO;
                else
                    ref <= MAX_REF;
                end if;
            end if;
        end if;
    end process;
    referencia <= ref;
end architecture;

library ieee;
use ieee.std_logic_1164.all;

entity pwm_complementar is
    generic (DIV_Rampa : positive := 50; LIMIAR : natural := 100);
    port (clk, reset : in std_logic; pwm_a, pwm_b : out std_logic);
end entity;

architecture rtl of pwm_complementar is
    signal divisor : natural range 0 to DIV_Rampa - 1;
    signal rampa : natural range 0 to 255;
    signal comparacao : std_logic;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                divisor <= 0;
                rampa <= 0;
            elsif divisor = DIV_Rampa - 1 then
                divisor <= 0;
                if rampa = 255 then rampa <= 0;
                else rampa <= rampa + 1;
                end if;
            else
                divisor <= divisor + 1;
            end if;
        end if;
    end process;

    -- Com LIMIAR=100, o 100 conta como nivel alto: 156 de 256 amostras.
    comparacao <= '1' when rampa >= LIMIAR else '0';
    pwm_a <= comparacao;
    pwm_b <= not comparacao;
end architecture;
