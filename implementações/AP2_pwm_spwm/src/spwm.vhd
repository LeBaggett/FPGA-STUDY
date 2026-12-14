library ieee;
use ieee.std_logic_1164.all;

entity spwm is
    generic (DIV_TRI : positive := 98; DIV_SENO : positive := 23148);
    port (clk, reset : in std_logic; fases : out std_logic_vector(2 downto 0));
end entity;

architecture rtl of spwm is
    type lut_t is array (0 to 35) of natural range 0 to 255;
    constant SENO : lut_t := (
        128,150,171,192,210,225,238,247,253,
        255,253,247,238,225,210,192,171,150,
        128,105,84,63,45,30,17,8,2,
        0,2,8,17,30,45,63,84,105
    );
    signal cont_tri : natural range 0 to DIV_TRI - 1;
    signal cont_seno : natural range 0 to DIV_SENO - 1;
    signal fase_tri : natural range 0 to 509;
    signal idx : natural range 0 to 35;
    signal portadora : natural range 0 to 255;
    signal tick_tri, tick_seno : std_logic;
begin
    tick_tri <= '1' when cont_tri = DIV_TRI - 1 else '0';
    tick_seno <= '1' when cont_seno = DIV_SENO - 1 else '0';

    -- Dobra a rampa em 255: 0, ..., 255, 254, ..., 1.
    portadora <= fase_tri when fase_tri <= 255 else 510 - fase_tri;

    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                cont_tri <= 0;
                cont_seno <= 0;
                fase_tri <= 0;
                idx <= 0;
                fases <= "000";
            else
                if tick_tri = '1' then
                    cont_tri <= 0;
                    if fase_tri = 509 then fase_tri <= 0;
                    else fase_tri <= fase_tri + 1;
                    end if;
                else
                    cont_tri <= cont_tri + 1;
                end if;

                if tick_seno = '1' then
                    cont_seno <= 0;
                    if idx = 35 then idx <= 0;
                    else idx <= idx + 1;
                    end if;
                else
                    cont_seno <= cont_seno + 1;
                end if;

                -- A, B (-120 graus) e C (+120 graus) usam a mesma portadora.
                if SENO(idx) > portadora then fases(0) <= '1';
                else fases(0) <= '0';
                end if;
                if SENO((idx + 24) mod 36) > portadora then fases(1) <= '1';
                else fases(1) <= '0';
                end if;
                if SENO((idx + 12) mod 36) > portadora then fases(2) <= '1';
                else fases(2) <= '0';
                end if;
            end if;
        end if;
    end process;
end architecture;
