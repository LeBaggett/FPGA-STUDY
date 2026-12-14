library ieee;
use ieee.std_logic_1164.all;

-- EDITE AQUI, salve, recompile o kit e grave o NOVO output_files/integrador.sof.
-- Os dois projetos usam este pacote. Cada constante vira hardware na sintese.
package config_prova is
  -- PAGINA INICIAL depois de KEY0. Ex.: use 7 para cair direto no PWM.
  constant PAGINA_INICIAL : natural range 0 to 7 := 0;
  constant DEBOUNCE_MS : positive := 10;

  -- 0 e 1 | Base de tempo, relogio e contadores (limites inclusivos).
  -- 500 ms gera passo de 2 Hz e um segundo a cada dois passos.
  -- Usar 250 acelera tambem o relogio, a palavra e as cores VGA em 2x.
  constant PASSO_MS : positive := 500;
  constant MAX_SEG : natural range 0 to 99 := 59;
  constant MAX_MIN : natural range 0 to 99 := 59;
  constant MAX_DEC : natural range 0 to 99 := 20;
  constant MAX_BIN : natural range 0 to 15 := 15;
  constant DECRESCENTE : boolean := false; -- contadores decimal e binario

  -- 2 | Troque apenas o texto. Ex.: "UFC", "FPGA", "CAFE", "2026".
  -- Use de 1 a 4 caracteres MAIUSCULOS. Espacos finais sao automaticos.
  constant PALAVRA_PROVA : string := "FPGA";
  constant ANEL_INICIAL : std_logic_vector(3 downto 0) := "1000";
  constant ANEL_DIREITA : boolean := true;
  constant DIREITA_RAPIDA : boolean := false; -- SW0=1, true usa um passo
  constant ESQUERDA_RAPIDA : boolean := true; -- SW0=0, false usa dois passos

  -- 3 | true compara em complemento de dois (-8 a 7).
  constant COM_SINAL : boolean := false;

  -- 4 | Detector de 3 bits (esquerda primeiro), senha em hexadecimal.
  constant SEQUENCIA : std_logic_vector(2 downto 0) := "010"; -- ex. "101"
  constant LIGAR : std_logic_vector(3 downto 0) := x"F";
  constant DESLIGAR : std_logic_vector(11 downto 0) := x"A42";
  -- Grafo Mealy arbitrario: edite as linhas ARCOS em fsm_mealy.vhd.

  -- 5 e 6 | Teclado PS/2, conjunto 2. Para IJKL use 43,3B,42,4B.
  subtype byte_ps2 is std_logic_vector(7 downto 0);
  constant CIMA     : byte_ps2 := x"1D"; -- W
  constant ESQUERDA : byte_ps2 := x"1C"; -- A
  constant BAIXO    : byte_ps2 := x"1B"; -- S
  constant DIREITA  : byte_ps2 := x"23"; -- D
  constant TIMEOUT_US : positive := 2000;
  -- VGA | Tamanho em pixels, deslocamento por make e cor RGB de 3 bits.
  constant LADO : positive range 1 to 128 := 32;
  constant SALTO : positive range 1 to 128 := 8;
  constant COR_INICIAL : positive range 1 to 7 := 1; -- 1 azul, 2 verde, 4 vermelho
  constant TROCAR_COR : boolean := true;

  -- 7 | PWM. Ex.: 25% a 2 kHz -> DUTY_PCT=25, SERRA_HZ=2000.
  -- Use frequencias que dividam 50 MHz (serra) ou 25 MHz (triangular).
  constant DUTY_PCT : natural range 0 to 100 := 50;
  constant SERRA_HZ : positive range 100 to 1000000 := 10000;
  constant TRI_HZ : positive range 100 to 1000000 := 5000;
  constant LIMIAR_PAR : natural range 0 to 256 := 100; -- A alto se rampa >= limiar
  constant DIV_PAR : positive := 50; -- f = 50 MHz / (256 * DIV_PAR)
  constant SENO_HZ : positive range 1 to 999 := 60;
  constant DIV_PORTADORA : positive := 98; -- f = 50 MHz / (510 * divisor)
end package;
