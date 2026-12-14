# Laboratório TAED em VHDL • DE1 e DE2

**[Guia de prova por módulo](GUIA_PROVA.md)** · [Constantes para editar antes da compilação](src/config_prova.vhd)

Para começar, deixe SW7..0 em zero, pressione KEY0 e veja os segundos em HEX1..0. Aperte KEY3 duas vezes e ligue SW1. Os LEDs verdes giram a cada meio segundo. Mude SW0 e observe a palavra FPGA trocar de sentido e velocidade.

## Abrir no Quartus II 13.0 SP1

Este Quartus recusou o caminho com acentos. Em PowerShell, dentro de `implementações/projetos`, execute os comandos abaixo conforme a tarefa. O primeiro cria um caminho curto com subst e mostra a unidade escolhida. A letra pode mudar se Q estiver ocupada.

~~~powershell
.\projeto.ps1
.\projeto.ps1 -Kit DE1 -Acao Compilar
.\projeto.ps1 -Kit DE2 -Acao Compilar
.\projeto.ps1 -Acao Simular
~~~

1. Abra Q:\DE1\integrador.qpf ou Q:\DE2\integrador.qpf por File → Open Project. Use a letra exibida pelo script. Mantenha a pasta src ao lado das duas pastas dos kits.
2. Na hierarquia, abra **integrador.bdf**. Os dez símbolos têm arquivos .bsf. Fios com o mesmo nome são a mesma rede elétrica. Por exemplo, siga segundo de divisor até contadores e movimento. Os pinos físicos estão à direita. Use Zoom Fit.
3. Para alterar um bloco, edite o VHDL. Se mudar portas, regenere o símbolo em File → Create/Update → Create Symbol Files for Current File e atualize o bloco no BDF. Compile em Processing → Start Compilation.
4. Em Tools → Programmer, selecione USB-Blaster e JTAG. Confira o modelo da FPGA, escolha o arquivo da placa em prontos ou o novo output_files/integrador.sof, marque Program/Configure e clique Start. O SOF é volátil. As cópias em prontos correspondem à compilação entregue e não são atualizadas pelo script.
5. Após fechar as ferramentas, subst Q: /D desfaz o mapeamento criado nesta sessão. Repita o primeiro comando após reiniciar. A instalação padrão usada é C:\altera\13.0sp1. O parâmetro -Altera permite outra raiz.

| Kit | FPGA Cyclone II | CLOCK_50 | PS2_CLK / DAT | VGA | Pinos atribuídos |
|---|---|---|---|---|---|
| DE1 | EP2C20F484C7 | L1 | H15 / J14 | 4 bits por canal | [75](DE1/pinagem.csv) |
| DE2 original | EP2C35F672C6 | N2 | D26 / C24 | 10 bits por canal e DAC | [96](DE2/pinagem.csv) |

Pinagem baseada nos PDFs de work. Na DE2 as descrições de clock e dados PS/2 aparecem invertidas. Segui os nomes dos sinais na tabela. Confira isso primeiro se o teclado não responder. A versão DE2 usa HEX3..0, SW7..0 e os mesmos LEDs da DE1. Não use o SOF em DE2-115.

## Operação

- **KEY0** reinicia e volta à página 0 em execução. O raster VGA continua sincronizado.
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

Fora de 101 e 110, LEDR6 indica execução, LEDR5 pisca a 0,5 Hz, LEDR4 acende em 15 e LEDR3..0 contam a 2 Hz. A página só seleciona o que aparece. As chaves afetam também os outros blocos em paralelo.

### VGA independente da página

| SW7..6 | Resultado |
|---|---|
| 00 | Imagem 120×90 centralizada. SW1..0 seleciona 1×, 2×, 4× ou 8×. Em 8× há recorte central. |
| 01 | Retângulo 512×352 muda de cor a cada segundo, percorrendo sete cores. |
| 10 | Quadrado 32×32 percorre o contorno interno em sentido horário, dois pixels por quadro. |
| 11 | W sobe, S desce, A vai à esquerda e D à direita. Cada make move oito pixels, limitado à tela. |

Use teclado PS/2 com códigos do conjunto 2. Repetição depende do teclado. O receptor trata teclas convencionais, ignora E0 como comando e não implementa sequências especiais completas. Fora do modo manual a posição manual continua recebendo comandos.

## Revisão para a prova

### Prática 02 e prática 03

Em src/divisor.vhd, 50 milhões de ciclos por segundo divididos por 25 milhões geram dois pulsos por segundo. A contagem começa em zero e termina em 24.999.999. A fase alterna em cada pulso. A cada segunda ocorrência sai segundo. Inverter uma luz uma vez por segundo dá período de dois segundos. O pulso dura 20 ns e habilita registradores que usam o mesmo CLOCK_50. Para unificar as placas, o anel usa essa base de 50 MHz. A questão isolada pede 24 MHz, onde o limite equivalente seria 12 milhões.

Em src/contadores.vhd o contador de quatro bits transborda naturalmente. Para contar até 20, o teste de igualdade precede a soma. O relógio propaga o transporte de 59 segundos aos minutos. A função bcd separa dezenas e unidades antes de painel converter cada grupo de quatro bits em segmentos ativos em zero. Em 1000 → 0100 → 0010 → 0001 → 1000 o bit que sai retorna à outra ponta por concatenação. A palavra usa um segundo anel. O comparador em maquinas interpreta os dois vetores como unsigned.

### Máquinas de estados

Após reset, entre na página 100 e forneça um passo por valor. O detector 010 percorre INICIO → UM → DOIS → COMPLETO. Acompanhe 0 → 1 → 3 → 7 no dígito direito. Dois zeros iniciais dão 1 → 0. Um passo após a detecção também reinicia. Na senha, F ativa HEX1, A e 4 mantêm a saída e 2 a desativa. A saída Moore depende do estado registrado.

Na Mealy, A até N, sem K, recebem códigos 1 a D. A tabela ARCOS em fsm_mealy.vhd contém destino e saída por entrada. Em A, altere SW0 de 0 para 1 sem apertar KEY2. HEX2 muda para 1 e HEX3 permanece 1. No passo, HEX3 passa a 2, estado B. A saída é combinacional e o estado só avança no passo.

### Prática 04 e prática 06

teclado sincroniza clock e dados, detecta a descida e lê início 0, oito bits do menos significativo para o mais significativo, paridade ímpar e parada 1. Os últimos três quadros válidos ocupam 33 bits. Um byte F0 sinaliza soltura. A sequência 23 F0 23 deve mover o quadrado para a direita apenas uma vez. A montagem do histórico conserva também os bits de enquadramento.

video usa 800×525 posições por quadro e 25 MHz de pixel, cerca de 59,52 Hz. HS fica baixo por 96 pixels e VS por duas linhas. A janela visível começa em (144,35). A ROM síncrona lê na primeira fase e a cor sai na segunda. Fora da janela o RGB é zero. A DE2 replica os bits de cor para ocupar dez bits e entrega o clock ao DAC. Para trocar a imagem, conserve a geometria, 10.800 endereços e 12 bits RGB por pixel nos dois imagem.mif. O conversor original fica em work/prat6/conversor.

## Reaproveitamento e validação

- De work/AP2 vieram botoes, fsm_mealy, fsm_moore, pwm e spwm. O bloco modulacao conecta as portadoras à página 7. O detector 010 passou a zerar no erro conforme a lista. De work/prat3/DE1 veio hex_shift_decouder com o glifo P corrigido. painel adapta a tabela hexadecimal da AP1.
- De work/prat6 vieram plot_imagem e imagem.mif. A temporização e a centralização de praticaVGA foram adaptadas para um domínio de clock. O receptor amplia a lógica da AP1 com sincronização, paridade, histórico e tratamento de soltura. Os divisores e contadores foram reescritos para usar habilitações.
- Quartus II 13.0 SP1 compilou os dois BDFs com zero erros. A DE1 usa 1.620 elementos lógicos e a DE2 usa 1.619. Cada uma usa 129.600 bits de memória. Margem de setup no modelo lento de 4,650 ns na DE1 e 6,975 ns na DE2. As 171 atribuições coincidiram com os relatórios .pin.
- Houve 12 avisos na DE1 e 14 na DE2. Quatro correspondem às condições constantes que escolhem o sentido dos contadores e do anel. Incluem licença, jitter, cargas de saída sem especificação e a ROM inicializada pelo atributo ram_init_file. Na DE2 VGA_SYNC fica intencionalmente em zero. O SDC restringe o clock interno a 20 ns. A temporização externa dos periféricos e a imagem física ainda precisam de teste em bancada.
- Use Testar para validar a configuração editada. Execute o comando Simular com os padrões de fábrica e procure PASSOU. O ModelSim testa os blocos em sim/bancada.vhd, acelera a hora com pulsos injetados, cobre os 256 pares do comparador e verifica as FSM, anel, paridade, soltura, movimento e um quadro de vídeo. A ROM depende do MIF no Quartus. O teste de vídeo usa o retângulo e não valida o conteúdo da foto, o DAC físico ou os botões.
- Abra sim/vsim.wlf no ModelSim após rodar. Observe estado e sw nos primeiros 200 ns. Entre 0,07 e 3,16 ms, compare ck, d, novo e hist. O primeiro quadro tem paridade inválida e deve ser descartado. Entre 16,8 e 33,6 ms, confira hs, vs, ativo e rgb. Em um quadro são 307.200 pixels ativos, 50.400 posições com HS baixo, 1.600 com VS baixo e 180.224 pixels azuis.
