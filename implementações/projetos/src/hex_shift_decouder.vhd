library ieee;
use ieee.std_logic_1164.all;
use work.config_prova.all;

entity hex_shift_decouder is
  port (
    shift : in std_logic_vector(3 downto 0);
    hex_shifter : out std_logic_vector(27 downto 0)
  );
end entity;

architecture rtl of hex_shift_decouder is
  subtype glifo is std_logic_vector(6 downto 0);
  -- gfedcba, zero acende. Para outra letra, desenhe os segmentos aqui.
  function letra(c:character) return glifo is
  begin
    case c is
      when '0' | 'O' => return "1000000";
      when '1' | 'I' => return "1111001";
      when '2' | 'Z' => return "0100100";
      when '3' => return "0110000";
      when '4' => return "0011001";
      when '5' | 'S' => return "0010010";
      when '6' => return "0000010";
      when '7' => return "1111000";
      when '8' => return "0000000";
      when '9' | 'Q' => return "0010000";
      when 'A' => return "0001000";
      when 'B' => return "0000011";
      when 'C' => return "1000110";
      when 'D' => return "0100001";
      when 'E' => return "0000110";
      when 'F' => return "0001110";
      when 'G' => return "1000010";
      when 'H' | 'X' => return "0001001";
      when 'J' => return "1100001";
      when 'L' => return "1000111";
      when 'N' => return "0101011";
      when 'P' => return "0001100";
      when 'R' => return "0101111";
      when 'T' => return "0000111";
      when 'U' => return "1000001";
      when 'V' => return "1100011";
      when 'Y' => return "0010001";
      when '-' => return "0111111";
      when ' ' => return "1111111";
      when others => return "0111111"; -- K, M e W nao cabem em sete segmentos
    end case;
  end;
  constant texto : string := PALAVRA_PROVA & "   ";
  constant base : std_logic_vector(27 downto 0) :=
    letra(texto(1)) & letra(texto(2)) & letra(texto(3)) & letra(texto(4));
begin
  assert PALAVRA_PROVA'length>=1 and PALAVRA_PROVA'length<=4
    report "Use de 1 a 4 caracteres" severity failure;
  -- Cada posicao circular equivale a sete fios do barramento.
  with shift select hex_shifter <=
    base(6 downto 0) & base(27 downto 7) when "0100",
    base(13 downto 0) & base(27 downto 14) when "0010",
    base(20 downto 0) & base(27 downto 21) when "0001",
    base when others;
end architecture;
