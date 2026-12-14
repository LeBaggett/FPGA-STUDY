# Guia de prova • o que editar e como demonstrar

[Início](README.md) · [Arquitetura e motivos](ARQUITETURA.md) · [Compilar e simular](BANCADA.md)

**Comece em [src/config_prova.vhd](src/config_prova.vhd).** Procure a constante com Ctrl+F e altere só o valor após `:=`. Preserve o ponto e vírgula. O arquivo é comum a DE1 e DE2. Se o Quartus já estava aberto durante a atualização, reabra o QPF para carregar os novos arquivos.

1. Defina PAGINA_INICIAL entre 0 e 7 para abrir direto no exercício. Os passos abaixo consideram o padrão 0.
2. Salve. Para testar rapidamente no PowerShell em projetos, rode `./projeto.ps1 -Acao Testar`. O script usa ModelSim e compila o pacote antes das entidades. A ação Simular roda a bancada longa com expectativas dos valores originais.
3. Compile o kit pelo Quartus ou com `./projeto.ps1 -Kit DE1 -Acao Compilar` (troque DE1 por DE2 conforme a placa).
4. Grave **output_files/integrador.sof do kit recompilado**. Os arquivos em prontos continuam com os valores de fábrica.
5. Pressione KEY0. Use KEY3 para avançar até LEDR9..7 indicarem a página. KEY1 pausa ou retoma as contagens e o movimento, além de apagar as saídas PWM do painel. KEY2 avança as três FSM simultaneamente. As chaves são compartilhadas e o VGA permanece ativo.

## Botões e páginas com a configuração original


- **KEY0** reinicia e volta à página configurada (0 por padrão) em execução. O raster VGA continua sincronizado.
- **KEY1** pausa ou retoma contadores, anéis, cor e movimento. O divisor, o teclado e as FSM continuam funcionando. A retomada usa o próximo pulso global.
- **KEY2** amostra SW0 e SW3..0 nas três máquinas simultaneamente. Ajuste as chaves antes de apertar.
- **KEY3** avança uma página módulo 8. LEDR9..7 mostram a página em binário. O filtro exige estabilidade de 10 ms ao pressionar e soltar.

| Página | HEX3 até HEX0 | LEDG e exercício |
|---|---|---|
| 000 | MMSS | Espelha SW. Veja 0059 virar 0100 e 5959 virar 0000. |
| 001 | Contagem decimal 00 a 20, zero e contador hexadecimal | Espelha SW. Compare o último dígito com LEDR3..0. |
| 010 | FPGA em rotação | SW1 habilita o anel em LEDG3..0. SW0 em 1 gira a palavra à direita a cada segundo, em 0 à esquerda a cada meio segundo. |
| 011 | 0A0B, com A e B em hexadecimal | A = SW7..4, B = SW3..0. LEDG2 indica menor, LEDG1 igual, LEDG0 maior. Teste 34, 44 e 54 em hexadecimal. |
| 100 | Estado Mealy, saída Mealy, ativo da senha, progresso 010 | LEDG2..0 mostram progresso, 3 mostra senha, 4 mostra saída Mealy e 7..5 os três bits baixos do estado. HEX3 traz o estado completo. |
| 101 | Prefixo F0 após soltar e make nos dois dígitos baixos | LEDG mostra make. LEDR6..0 mostra os sete bits baixos do último byte de soltura. Pressione A para 001C e solte para F01C. |
| 110 | Histórico bruto, bits 15..0 | LEDR6..0 traz 32..26. SW0 em 0 mostra 25..18 em LEDG. Em 1 mostra 17..16 em LEDG1..0. |
| 111 | Tipo e percentual ou frequência do SPWM | SW7..6 seleciona serra, triangular, complementar ou SPWM. LEDG7 destaca a saída. |

Fora de 101 e 110, LEDR6 indica execução, LEDR5 pisca a 0,5 Hz, LEDR4 acende em MAX_BIN (15 por padrão) e LEDR3..0 contam a 2 Hz. A página só seleciona o que aparece. As chaves afetam também os outros blocos em paralelo.

### VGA independente da página

| SW7..6 | Resultado |
|---|---|
| 00 | Imagem 120×90 centralizada. SW1..0 seleciona 1×, 2×, 4× ou 8×. Em 8× há recorte central. |
| 01 | Retângulo 512×352 muda de cor a cada segundo, percorrendo sete cores. |
| 10 | Quadrado 32×32 percorre o contorno interno em sentido horário, dois pixels por quadro. |
| 11 | W sobe, S desce, A vai à esquerda e D à direita. Cada make move oito pixels, limitado à tela. |

Use teclado PS/2 com códigos do conjunto 2. Repetição depende do teclado. O receptor trata teclas convencionais, ignora E0 como comando e não implementa sequências especiais completas. Fora do modo manual a posição manual continua recebendo comandos.

## Receitas rápidas

| Pedido | Valores para editar em config_prova | Como conferir na placa |
|---|---|---|
| Começar no relógio | PAGINA_INICIAL = 0, MAX_SEG = 59, MAX_MIN = 59 | KEY0, veja MMSS. KEY1 congela e retoma. |
| Relógio de dez minutos | MAX_MIN = 9 | Depois de 09:59 vem 00:00. Use PASSO_MS = 5 para acelerar 100 vezes durante o teste. |
| LED a 1 Hz | PASSO_MS = 250 | LEDR5 alterna a cada 500 ms. O período completo leva 1 s. |
| Contar de 30 a 0 e binário de 9 a 0 | MAX_DEC = 30, MAX_BIN = 9, DECRESCENTE = true | Página 1. HEX3..2 mostram o decimal. HEX0 e LEDR3..0 mostram o binário. LEDR4 indica máximo. |
| Girar UFC | PALAVRA_PROVA = "UFC" | Página 2. SW0 em 1 gira à direita, em 0 à esquerda. Um espaço completa os quatro displays. |
| Duas luzes em anel para a esquerda | ANEL_INICIAL = "1100", ANEL_DIREITA = false | Página 2, ligue SW1. LEDG3..0 passam de 1100 a 1001. |
| Comparar com sinal | COM_SINAL = true | Página 3, SW7..0 em 11110001. A = −1 e B = 1. LEDG2 acende. Sem sinal acende LEDG0. LEDG1 indica igualdade. |
| Detectar 101 | SEQUENCIA = "101" | Página 4. Coloque SW0 em 1, 0 e 1, apertando KEY2 depois de cada ajuste. HEX0 mostra 1, 3 e 7. |
| Ativar em 12 e desligar com 9, 5, 3 | LIGAR = x"C", DESLIGAR = x"953" | Página 4. Em SW3..0 faça 1100 → 1001 → 0101 → 0011 com KEY2 a cada valor. Observe HEX1. |
| Ler outra tecla | Use a página 5 para descobrir o código | Aperte e solte. HEX1..0 mostram o make, HEX3..2 mostram F0 ao soltar. LEDR6..0 mostram os bits baixos do último byte. |
| Analisar três quadros | TIMEOUT_US = 2000 por padrão | Página 6. LEDR6..0 = bits 32..26. LEDG com SW0 desligado = 25..18, ligado = 17..16. HEX3..0 = 15..0. |
| Mover com IJKL | CIMA = x"43", ESQUERDA = x"3B", BAIXO = x"42", DIREITA = x"4B" | SW7..6 = 11 em qualquer página. Use quatro códigos distintos. |
| Quadrado vermelho fixo de 48 pixels | LADO = 48, COR_INICIAL = 4, TROCAR_COR = false, SALTO = 4 | SW7..6 = 10 para movimento automático ou 11 para teclado. A cor fica fixa. |

### PWM de 25% a 2 kHz

No pacote, substitua as declarações correspondentes. Não duplique os nomes.

~~~vhdl
constant PAGINA_INICIAL : natural range 0 to 7 := 7;
constant DUTY_PCT : natural range 0 to 100 := 25;
constant SERRA_HZ : positive range 100 to 1000000 := 2000;
~~~

Compile, grave e aperte KEY0. Com SW7 e SW6 desligadas o visor mostra 1025. LEDG0 e LEDG7 recebem o PWM. Em 50 MHz, 50.000.000 / 2.000 = 25.000 ciclos por período. 25% disso são 6.250 ciclos em nível alto. Para testar triangular na mesma frequência, altere também TRI_HZ para 2000 e ligue somente SW6.

| SW7..6 | Destaque LEDG7 | Visor padrão | Onde observar | Parâmetros |
|---|---|---|---|---|
| 00 | Serra | 1050 | LEDG0 | DUTY_PCT e SERRA_HZ |
| 01 | Triangular | 2050 | LEDG1 | DUTY_PCT e TRI_HZ |
| 10 | Complementar A | 3061 | LEDG2 A e LEDG3 B | LIMIAR_PAR e DIV_PAR |
| 11 | SPWM fase A | 4060 | LEDG4 A, LEDG5 B, LEDG6 C | SENO_HZ e DIV_PORTADORA |

O primeiro dígito indica o tipo. Os três restantes mostram o percentual solicitado para serra e triangular, o percentual arredondado de A para o par ou a frequência da senoide em Hz para SPWM. A frequência da portadora não aparece no visor. KEY1 apaga os LEDs de modulação enquanto os contadores internos continuam. O brilho não mede frequência. Para medir, abra ondas no ModelSim. As saídas são de demonstração nos LEDs, sem tempo morto no par complementar.

- Serra usa N = 50.000.000 / SERRA_HZ. O contador percorre 0 até N−1. Triangular usa pico N = 25.000.000 / TRI_HZ, com período de 2N. A comparação estrita pode mudar o tempo alto em uma amostra. Em 100% a referência supera o pico.
- Par complementar usa A alto se rampa ≥ LIMIAR_PAR. Para metade do período use 128. Com 100, A fica alto 156/256 do período. A frequência é 50.000.000 / (256 × DIV_PAR).
- SPWM usa 36 amostras, com 12 posições de defasagem entre fases. Para 50 Hz altere SENO_HZ para 50. A portadora é aproximadamente 50.000.000 / (510 × DIV_PORTADORA).

## Quando o professor pedir mudança de lógica

| Arquivo dentro de src | Ponto de edição |
|---|---|
| controle.vhd e botoes.vhd | Troque as associações btn(0..3) para mudar os comandos. O filtro gera um pulso por pressão. |
| divisor.vhd | LIMITE conta ciclos. Para um pulso de frequência f use 50.000.000/f ciclos. Para uma onda quadrada inverta o nível a cada 50.000.000/(2f). |
| contadores.vhd | Edite o ramo de segundo para transporte e limites. No ramo de meio, r é o anel dos LEDs e p é o da palavra. |
| hex_shift_decouder.vhd | A função letra desenha em gfedcba, zero acende. Use 1 a 4 caracteres maiúsculos. K, M e W aparecem como traço. Para mais de quatro posições será preciso uma janela de rolagem. |
| maquinas.vhd | A recebe SW7..4, B recebe SW3..0. A ordem das saídas é menor, igual, maior. |
| fsm_moore.vhd | Para sequência maior que três bits acrescente estados, ajuste SEQUENCIA e a indicação de progresso. O código atual zera após erro e não reaproveita o último bit. |
| fsm_mealy.vhd | Procure ARCOS em mealy_grafo. Em A => ((A, '0'), (B, '1')), a primeira dupla vale para entrada 0 e a segunda para 1. Cada dupla contém destino e saída. HEX3 indica estado e HEX2 a saída. A entidade antiga mealy_010 não está ligada ao painel. |
| teclado.vhd | Procure codigo e soltando. novo dura um ciclo por make. O histórico conserva 33 bits, incluindo início, paridade e parada. |
| movimento.vhd | O case de makecode trata as teclas. O case de borda trata o percurso automático. |
| video.vhd e plot_imagem.vhd | O teste com x, y, a, b e LADO desenha o objeto. SW7..6 em 00 seleciona imagem com zoom por SW1..0, 01 retângulo, 10 percurso e 11 teclado. Para outra foto substitua imagem.mif no kit, mantendo 120×90 RGB de 12 bits. |
| modulacao.vhd, pwm.vhd e spwm.vhd | O primeiro calcula as referências, o segundo compara com contadores, o terceiro implementa a senoide por tabela. |
| painel.vhd | Edite with modo select para trocar o que cada página apresenta. HEX0 corresponde ao grupo de bits menos significativo. |

Se o exercício exigir um projeto independente, inclua config_prova.vhd antes das entidades que usam o pacote e copie as dependências instanciadas com entity work. Para mudar só constantes, mantenha o BDF e a pinagem.
