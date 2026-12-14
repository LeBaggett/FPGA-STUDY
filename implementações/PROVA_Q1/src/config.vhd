library ieee;
use ieee.std_logic_1164.all;
package config is
  -- Edite apenas aqui se o enunciado mudar.
  constant TECLA_CRESCE : std_logic_vector(7 downto 0) := x"1C"; -- A
  constant TECLA_DECRESCE : std_logic_vector(7 downto 0) := x"32"; -- B
  constant MS_CRESCE : positive := 250;
  constant MS_DECRESCE : positive := 750;
  constant MAX_CONTAGEM : natural range 1 to 255 := 255;
  constant PWM_PERCENTUAL : natural range 0 to 100 := 50;
  constant PWM_HZ : positive := 10000;
  constant SPWM_HZ : positive := 60;
  constant ANTIRRUIDO_MS : positive := 10;
  -- A tabela de transicoes da segunda questao fica em moore.vhd.
end package;
