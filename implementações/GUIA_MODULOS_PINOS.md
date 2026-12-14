# Guia dos módulos e dos pinos

[Projetos das duas questões](README-PROVA.md) · [Índice das listas](README-LISTAS.md) · [Integrador](projetos/README.md)

Este guia cobre o integrador original, os projetos separados por lista e os dois projetos de prova. Ele mostra **o que entra, o que sai, o funcionamento breve e onde editar**. Os números de pino foram extraídos dos arquivos QSF compilados para as placas DE1 e DE2 originais.

## Primeiro, três tipos de ligação

1. **Pino físico** é o contato da FPGA conectado a um componente da placa, por exemplo `CLOCK_50` no `PIN_L1` da DE1. O QSF define essa ligação. Uma entidade interna não recebe automaticamente um pino físico.
2. **Porta de entidade** é a entrada ou saída declarada em VHDL, por exemplo `codigo : out std_logic_vector(7 downto 0)` no receptor. O `port map` liga a porta a um sinal do bloco superior.
3. **Sinal interno** liga módulos dentro da FPGA, por exemplo `codigo` do PS/2 à entrada `codigo` do contador. Ele não aparece no conector da placa.

A cadeia da questão 1 é `PS2_CLK/PS2_DAT → ps2 → codigo/valido → contador → valor → hex → HEX0/HEX1`. Outra cadeia é `CLOCK_50 → base_tempo → passo_up/passo_down → contador`. O PWM e o SPWM recebem CLOCK_50 em paralelo e saem nos LEDs verdes. Na questão 2, `SW4 → passo_chave → passo → moore → estado_hex → hex → HEX0`.

## Pinos físicos da DE1 e da DE2

As tabelas abaixo incluem o integrador inteiro. Os dois projetos de prova usam apenas o subconjunto presente em seus QSFs. Q1 usa clock, KEY, SW, PS/2, HEX e LEDs. Q2 usa clock, KEY, SW, HEX e LEDs. VGA pertence à lista 06 e ao integrador. Para conferir cada bit individual, abra o `topo.qsf` da placa ou o `integrador.qsf`.

| Sinal lógico | DE1 | DE2 | Uso |
|---|---|---|---|
| CLOCK_50 | PIN_L1 | PIN_N2 | Relógio da placa, 50 MHz |
| KEY | 0=R22, 1=R21, 2=T22, 3=T21 | 0=G26, 1=N23, 2=P23, 3=W26 | Botões, nível baixo ao pressionar |
| SW | 0=L22, 1=L21, 2=M22, 3=V12, 4=W12, 5=U12, 6=U11, 7=M2 | 0=N25, 1=N26, 2=P25, 3=AE14, 4=AF14, 5=AD13, 6=AC13, 7=C13 | Chaves de entrada |
| PS2_CLK | PIN_H15 | PIN_D26 | Clock enviado pelo teclado |
| PS2_DAT | PIN_J14 | PIN_C24 | Dados enviados pelo teclado |
| HEX0 | 0=J2, 1=J1, 2=H2, 3=H1, 4=F2, 5=F1, 6=E2 | 0=AF10, 1=AB12, 2=AC12, 3=AD11, 4=AE11, 5=V14, 6=V13 | Dígito da direita, segmentos 0 a 6 |
| HEX1 | 0=E1, 1=H6, 2=H5, 3=H4, 4=G3, 5=D2, 6=D1 | 0=V20, 1=V21, 2=W21, 3=Y22, 4=AA24, 5=AA23, 6=AB24 | Segundo dígito |
| HEX2 | 0=G5, 1=G6, 2=C2, 3=C1, 4=E3, 5=E4, 6=D3 | 0=AB23, 1=V22, 2=AC25, 3=AC26, 4=AB26, 5=AB25, 6=Y24 | Terceiro dígito |
| HEX3 | 0=F4, 1=D5, 2=D6, 3=J4, 4=L8, 5=F3, 6=D4 | 0=Y23, 1=AA25, 2=AA26, 3=Y26, 4=Y25, 5=U22, 6=W24 | Quarto dígito |
| LEDG | 0=U22, 1=U21, 2=V22, 3=V21, 4=W22, 5=W21, 6=Y22, 7=Y21 | 0=AE22, 1=AF22, 2=W19, 3=V18, 4=U18, 5=U17, 6=AA20, 7=Y18 | LEDs verdes |
| LEDR | 0=R20, 1=R19, 2=U19, 3=Y19, 4=T18, 5=V19, 6=Y18, 7=U18, 8=R18, 9=R17 | 0=AE23, 1=AF23, 2=AB21, 3=AC22, 4=AD22, 5=AD23, 6=AD21, 7=AC21, 8=AA14, 9=Y13 | LEDs vermelhos |
| VGA_HS | PIN_A11 | PIN_A7 | Sincronismo horizontal |
| VGA_VS | PIN_B11 | PIN_D8 | Sincronismo vertical |
| VGA_R | 0=D9, 1=C9, 2=A7, 3=B7 | 0=C8, 1=F10, 2=G10, 3=D9, 4=C9, 5=A8, 6=H11, 7=H12, 8=F11, 9=E10 | Canal vermelho |
| VGA_G | 0=B8, 1=C10, 2=B9, 3=A8 | 0=B9, 1=A9, 2=C10, 3=D10, 4=B10, 5=A10, 6=G11, 7=D11, 8=E12, 9=D12 | Canal verde |
| VGA_B | 0=A9, 1=D11, 2=A10, 3=B10 | 0=J13, 1=J14, 2=F12, 3=G12, 4=J10, 5=J11, 6=C11, 7=B11, 8=C12, 9=B12 | Canal azul |
| VGA_CLK | — | PIN_B8 | Clock do DAC, só DE2 |
| VGA_BLANK | — | PIN_D6 | Janela visível do DAC, só DE2 |
| VGA_SYNC | — | PIN_B7 | Sincronismo composto, só DE2 |

Em uma linha de vetor como `KEY`, `0=R22` significa `KEY[0] → PIN_R22`. Os bits não listados de VGA_CLK, VGA_BLANK e VGA_SYNC não existem na DE1. A DE1 fornece quatro bits de cor por canal e a DE2 fornece dez.

## Questão 1, módulo por módulo

| Fonte e entidade | Entradas | Saídas | Funcionamento e ponto de edição |
|---|---|---|---|
| [config.vhd](PROVA_Q1/src/config.vhd), pacote `config` | Nenhuma porta | Constantes usadas na compilação | Troque códigos A/B, velocidades, limite e PWM/SPWM aqui. Salve e compile o kit de novo. |
| [ps2.vhd](PROVA_Q1/src/ps2.vhd), `ps2` | `clk`, `reset`, `ps2_clk`, `ps2_dat` | `codigo[7..0]`, `valido` | Sincroniza os dois fios, lê o quadro na descida de PS2_CLK, verifica paridade e produz `valido` por um ciclo. |
| [base_tempo.vhd](PROVA_Q1/src/base_tempo.vhd), `base_tempo` | `clk`, `reset` | `passo_up`, `passo_down` | Dois contadores de CLOCK_50 geram pulsos com períodos `MS_CRESCE` e `MS_DECRESCE`. |
| [contador.vhd](PROVA_Q1/src/contador.vhd), `contador` | `clk`, `reset`, `novo`, `passo_up`, `passo_down`, `codigo[7..0]` | `valor[7..0]`, `sentido[1..0]` | A e B escolhem o sentido. F0 e o byte seguinte são ignorados como soltura. O valor atualiza só no pulso da direção ativa. |
| [hex.vhd](PROVA_Q1/src/hex.vhd), `hex` | `nibble[3..0]` | `segmentos[6..0]` | Tabela combinacional de 0 a F. Cada grupo de quatro bits alimenta um display. Segmento em zero acende. |
| [modulacao.vhd](PROVA_Q1/src/modulacao.vhd), `modulacao` | `clk`, `reset` | `pwm`, `spwm[2..0]` | Contador e comparação fazem o PWM. Uma tabela de 36 valores e uma portadora fazem três SPWMs defasados. |
| `DE1/topo.vhd` ou `DE2/topo.vhd`, `topo` | Pinos da placa | HEX e LEDs | Liga as entidades e escolhe quais sinais aparecem nos pinos. A mesma lógica é compilada para os dois pinouts. |

O `clk` de cada módulo recebe CLOCK_50 pelo `port map`. `reset` recebe `not KEY(0)` porque o botão físico está em nível baixo ao pressionar. `novo` no contador recebe `valido` do PS/2. `HEX0` e `HEX1` mostram o contador, `HEX2` e `HEX3` mostram o byte recebido. LEDG1 mostra PWM, LEDG2..4 mostram as três fases de SPWM.

### Como implementar o PS/2 em outra questão

Um quadro convencional tem **11 bits** na ordem `start=0`, oito dados do menos significativo para o mais significativo, paridade ímpar e `stop=1`. O teclado fornece seu próprio clock e seu próprio dado. Primeiro passe ambos por registradores no clock da FPGA. Depois detecte a transição 1→0 do clock PS/2 e amostre o dado. Use um índice de 0 a 10 para saber qual bit chegou. Faça XOR dos oito dados e da paridade. O resultado precisa ser 1. Exija também stop igual a 1. Só então atualize `codigo` e emita `valido` por um ciclo de CLOCK_50.

Para testar o sentido, pressione A. O código de make é `1C` e o contador passa a subir. Soltar A envia `F0` seguido de `1C`, que o contador ignora. Pressione B. O make `32` passa a descer. No simulador há um teste desse fluxo em [sim/teste.vhd](PROVA_Q1/sim/teste.vhd). Teclas especiais precedidas de `E0`, teclado de conjunto diferente e repetição automática precisam de tratamento adicional se o enunciado pedir. Para mostrar todos os 33 bits de três quadros, use como referência [teclado.vhd](04_teclado_ps2/src/teclado.vhd).

### Como implementar o divisor e o contador

Com clock de 50 MHz, `N = 50.000 × tempo_em_ms`. Para 250 ms, N vale 12.500.000 ciclos. Conte de 0 a N−1, emita um pulso de um ciclo e volte a zero. Dois divisores permitem velocidades diferentes sem gerar novos clocks físicos. O contador guarda `dir` como 00 parado, 01 crescente ou 10 decrescente. Em 01, some apenas quando `passo_up=1`. Em 10, subtraia apenas quando `passo_down=1`. Em `MAX_CONTAGEM`, volte a zero. Ao subtrair de zero, volte ao máximo.

### Como implementar PWM e SPWM

Para PWM, o contador `cp` percorre 0 a `NP−1`, onde `NP=50.000.000/PWM_HZ`. A saída fica em 1 enquanto `cp < NP×PWM_PERCENTUAL/100`. Com 10 kHz e 50%, NP=5.000 e metade das amostras ficam altas. Para 2 kHz e 25%, use `PWM_HZ=2000` e `PWM_PERCENTUAL=25`, resultando em 6.250 ciclos altos em 25.000.

Para SPWM, a tabela `seno` tem 36 amostras de 0 a 255. O índice avança na frequência aproximada `50.000.000/(36×SPWM_HZ)`. Uma portadora de 0 a 255 é comparada com a amostra. As fases B e C usam índices deslocados em 24 e 12 posições, equivalentes a 120° de defasagem. `SPWM_HZ` controla a frequência da referência senoidal. O código é uma demonstração digital nos LEDs. Para comandar potência, o circuito externo precisaria de estágio de acionamento e proteções definidos pelo exercício.

## Questão 2, módulo por módulo

| Fonte e entidade | Entradas | Saídas | Funcionamento e ponto de edição |
|---|---|---|---|
| [config.vhd](PROVA_Q2/src/config.vhd), pacote `config` | Nenhuma porta | `ANTIRRUIDO_MS` | Define quanto SW4 precisa ficar estável antes de gerar um passo. |
| [passo_chave.vhd](PROVA_Q2/src/passo_chave.vhd), `passo_chave` | `clk`, `reset`, `chave` | `pulso` | Sincroniza SW4, filtra ruído e emite um pulso na subida. O pulso habilita a máquina. |
| [moore.vhd](PROVA_Q2/src/moore.vhd), `moore` | `clk`, `reset`, `passo`, `entrada[3..0]` | `estado_hex[3..0]`, `saida` | Registrador `atual` guarda o estado. A tabela escolhe o próximo. A saída depende do estado atual. |
| [hex.vhd](PROVA_Q2/src/hex.vhd), `hex` | `nibble[3..0]` | `segmentos[6..0]` | Converte o número do estado em segmentos do HEX0. |
| `DE1/topo.vhd` ou `DE2/topo.vhd`, `topo` | CLOCK_50, KEY0, SW4, SW3..0 | HEX0, LEDG0, LEDR3..0 | Liga o passo, a entrada, o estado, a saída e os pinos físicos. |

### Como adaptar a máquina de Moore ao grafo do professor

1. Desenhe uma tabela com uma linha por estado e uma coluna por entrada. Para quatro bits de entrada há 16 valores possíveis. Preencha todas as células. Um valor sem seta explícita precisa seguir a regra indicada no enunciado. No exemplo, volta a S0.
2. Em `moore.vhd`, altere `type estado_t is (...)` para os nomes necessários. Se houver cinco estados, acrescente S4. `estado_hex` tem quatro bits e representa até 16 estados.
3. Na constante `TRANSICAO`, faça uma linha por estado. `S1=>(1=>S2,others=>S0)` significa que entrada 1 sai de S1 para S2 e as demais vão para S0. Se dois valores levam ao mesmo estado, use `1|2=>S2`.
4. Ajuste `saida <= ...` para os estados em que a saída Moore deve valer 1. Se o enunciado tiver mais de uma saída, aumente a porta `saida` e ligue os novos bits no topo.
5. Compile e simule. Para cada passo, ajuste SW3..0, suba SW4, espere mais de `ANTIRRUIDO_MS`, observe HEX0 e baixe SW4 antes do próximo passo. KEY0 reinicia em S0.

Exemplo já implementado: reset leva a S0. As entradas 0, 1 e 0, com um passo para cada, levam a S1, S2 e S3. Em S3, LEDG0 acende. Alterar SW3..0 sem subir SW4 não muda o estado. Essa é a diferença importante entre uma entrada e o clock da máquina. O registrador muda na borda de CLOCK_50 somente quando `passo=1`. O [teste](PROVA_Q2/sim/teste.vhd) verifica a sequência, a pausa e o retorno a S0.

## Integrador e projetos por lista, portas internas

Os projetos por lista em `00_maquinas`, `02_divisores_relogio`, `03_anel_palavra_comparador`, `04_teclado_ps2`, `06_video_vga` e `AP2_pwm_spwm` têm suas próprias cópias em `src`. O integrador original usa [projetos/src](projetos/src). Cada `topo.qsf` ou `integrador.qsf` lista exatamente quais entidades entram naquela compilação. Os pinouts de DE1 e DE2 são os mesmos grupos da tabela física acima, com a seleção de sinais exigida por cada prática.

| Bloco do integrador | Entradas principais | Saídas principais | Funcionamento breve |
|---|---|---|---|
| [controle](projetos/src/controle.vhd) | CLOCK_50, KEY[3..0], SW[7..0] | `rst`, `passo`, `modo`, `rodando`, `ch` | Filtra botões, sincroniza chaves e escolhe a página de visualização. |
| [botoes](projetos/src/botoes.vhd) | `clk`, `botao_n` | `pulso` | Exige estabilidade e emite um pulso por pressão. Instanciado quatro vezes em controle. |
| [divisor](projetos/src/divisor.vhd) | CLOCK_50, `rst` | `meio`, `segundo`, `pisca` | Conta ciclos e gera habilitações periódicas. |
| [contadores](projetos/src/contadores.vhd) | CLOCK_50, `rst`, `meio`, `segundo`, `rodando`, `ch` | `tempo`, `vinte`, `binario`, `anel`, `palavra` | Mantém relógio, contagens, anel e posição do texto. |
| [hex_shift_decouder](projetos/src/hex_shift_decouder.vhd) | `shift` | `hex_shifter[27..0]` | Converte a palavra configurada em segmentos e gira os quatro caracteres. |
| [maquinas](projetos/src/maquinas.vhd) | CLOCK_50, `rst`, `passo`, `ch` | `estado`, `compara` | Instancia Moore 010, senha, grafo Mealy e comparador. |
| [fsm_moore](projetos/src/fsm_moore.vhd) | `clk`, `reset`, `passo`, `bit_in` ou `entrada` | `progresso` ou `ativo` | São duas entidades, detector de sequência e senha. A saída depende do estado. |
| [fsm_mealy](projetos/src/fsm_mealy.vhd) | `clk`, `reset`, `passo`, `bit_in` | `saida`, `codigo_estado` | A tabela `ARCOS` associa entrada e estado ao próximo estado e à saída. |
| [teclado](projetos/src/teclado.vhd) | CLOCK_50, `rst`, PS2_CLK, PS2_DAT | `makecode`, `prefixo`, `ultimo`, `novo`, `quadros` | Receptor com paridade, soltura e histórico de 33 bits. |
| [painel](projetos/src/painel.vhd) | `modo` e resultados dos módulos | HEX0..3, LEDG, LEDR | Multiplexa oito páginas nos mesmos displays e LEDs. |
| [movimento](projetos/src/movimento.vhd) | CLOCK_50, `rst`, `segundo`, `novo`, `makecode`, `ch`, `rodando`, `quadro` | `posx`, `posy`, `cor` | Move o objeto por WASD ou pelo quadro de vídeo. |
| [video](projetos/src/video.vhd) | CLOCK_50, `ch`, posição e cor | `quadro`, `pixel`, `ativo`, VGA_HS, VGA_VS, `rgb` | Varre 800×525 posições e escolhe imagem, retângulo e objeto. |
| [plot_imagem](projetos/src/plot_imagem.vhd) | `clock`, `endereco` | `dado` | ROM síncrona inicializada por `imagem.mif`. |
| [modulacao](projetos/src/modulacao.vhd) | CLOCK_50, `rst`, `ch`, `rodando` | `ondas`, `leitura` | Agrupa as portadoras PWM e as fases SPWM. |
| [pwm](projetos/src/pwm.vhd) | `clk`, `reset`, `referencia` ou configuração complementar | PWM | Compara referência com rampa dente de serra, triangular ou par complementar. |
| [spwm](projetos/src/spwm.vhd) | `clk`, `reset` | `fases[2..0]` | Tabela de seno e portadora geram três saídas defasadas. |
| [dac DE1](projetos/DE1/dac.vhd) e [dac DE2](projetos/DE2/dac.vhd) | `rgb` e, na DE2, `pixel` e `ativo` | Pinos VGA | Ajusta a largura da cor e os sinais de controle ao kit. |

No integrador, `integrador.bdf` é o topo da hierarquia e mostra os dez blocos principais. A [arquitetura detalhada](projetos/ARQUITETURA.md) explica as conexões e os motivos da separação. Os dois projetos novos de prova usam `topo.vhd` como topo, para facilitar a edição durante a apresentação.

## Como passar de fonte a pino

1. Confira a porta no `entity` do módulo.
2. Localize a instância em `topo.vhd` ou no esquemático `integrador.bdf` e siga o `port map` até o sinal do topo.
3. Localize o sinal no QSF da placa. Exemplo na DE1: `set_location_assignment PIN_L1 -to CLOCK_50` liga o contato L1 à porta CLOCK_50.
4. Se alterar somente constantes ou lógica interna, salve e compile. Se alterar o nome ou a largura de uma porta, atualize o `port map`, o QSF quando houver pino físico novo e o símbolo `.bsf` nos projetos com BDF.
5. Espere `Full Compilation was successful`, selecione o novo `output_files/topo.sof` ou `integrador.sof` no Programmer, marque Program/Configure e clique Start.
