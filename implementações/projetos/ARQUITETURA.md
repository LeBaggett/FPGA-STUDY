# Como o integrador funciona e por que foi dividido em blocos

[Início](README.md) · [Abrir, compilar e gravar](BANCADA.md) · [Chaves e alterações de prova](GUIA_PROVA.md)

**O circuito tem dez blocos no desenho e oito páginas no painel.** Os blocos são partes físicas do circuito. As páginas são oito maneiras de usar os mesmos quatro displays e LEDs. Por isso, trocar de página preserva a contagem e o estado das máquinas.

## 1. Leia o desenho do geral para o particular

Abra [DE1/integrador.bdf](DE1/integrador.bdf) ou [DE2/integrador.bdf](DE2/integrador.bdf) no Quartus. Os nomes u0 a u9 identificam instâncias, ou seja, cópias concretas dos blocos. Em dois fios separados, o mesmo nome de rede indica conexão. O desenho abaixo resume os caminhos principais e omite as ligações repetidas de clock e reset.

~~~text
KEY e SW ──► u0 controle ──► ch, passo, rodando, rst, modo
                               │
CLOCK_50 ──► u1 divisor ──► u2 contadores ───────┐
                         ch ► u3 maquinas ──────┤
PS2_CLK e PS2_DAT ─────────► u4 teclado ────────┼─► u5 painel ─► HEX, LEDG, LEDR
                               │    u9 modulacao ┘      ▲
                               │                       modo
                               ▼
                        u6 movimento ──► u7 video ──► u8 dac ──► RGB
                              ▲             │   └─────────────► HS e VS
                              └── quadro ───┘
~~~

O caminho do teclado se divide. O painel mostra o código recebido e o movimento usa o mesmo código para atualizar a posição do quadrado. Isso permite depurar o teclado observando os displays enquanto o monitor mostra o resultado.

## 2. Escopo de cada bloco

| Bloco no BDF e fonte | O que recebe e entrega | Por que existe separado |
|---|---|---|
| u0 [controle](src/controle.vhd) | KEY e SW viram comandos e chaves sincronizadas | Centraliza a leitura das entradas. Cada botão ganha uma cópia de [botao_pulso](src/botoes.vhd) para evitar vários passos por pressão. |
| u1 [divisor](src/divisor.vhd) | CLOCK_50 gera meio, segundo e pisca | Um contador de tempo atende vários consumidores. Alterar PASSO_MS muda a velocidade de todos eles. |
| u2 [contadores](src/contadores.vhd) | Pulsos atualizam relógio, números, anel e palavra | O estado fica nos registradores. [hex_shift_decouder](src/hex_shift_decouder.vhd) cuida do desenho e da ordem das letras. |
| u3 [maquinas](src/maquinas.vhd) | ch e passo produzem estado e compara | Reúne o comparador, duas [Moore](src/fsm_moore.vhd) e o [grafo Mealy](src/fsm_mealy.vhd). Você consegue comparar três respostas à mesma entrada. |
| u4 [teclado](src/teclado.vhd) | Dois fios PS/2 viram bytes, histórico e pulso novo | Valida o quadro uma única vez. Os demais blocos trabalham com bytes prontos. |
| u5 [painel](src/painel.vhd) | modo escolhe quais resultados vão a HEX, LEDG e LEDR | Um multiplexador compartilha as saídas físicas. Trocar o conteúdo de uma página só exige mexer aqui. |
| u6 [movimento](src/movimento.vhd) | novo, makecode, quadro e segundo atualizam posição e cor | Separa a regra de movimento da varredura do monitor. |
| u7 [video](src/video.vhd) | Posição, cor, chaves e [ROM](src/plot_imagem.vhd) geram pixels, HS, VS e quadro | A varredura continua mesmo durante pausa. O monitor precisa receber sincronismo contínuo. |
| u8 [dac DE1](DE1/dac.vhd) ou [dac DE2](DE2/dac.vhd) | RGB interno de 12 bits vira a interface física | A DE1 usa quatro bits por canal. A DE2 expande cada canal para dez bits e envia clock e controles ao DAC. |
| u9 [modulacao](src/modulacao.vhd) | Constantes e chaves produzem ondas e leitura | Reutiliza [pwm](src/pwm.vhd) para serra, triangular e par complementar e [spwm](src/spwm.vhd) para as três fases. |

## 3. O que significa escopo em VHDL?

Veja uma linha real de [contadores.vhd](src/contadores.vhd).

~~~vhdl
letras: entity work.hex_shift_decouder port map(p,palavra);
~~~

- **letras** é o nome local dessa instância dentro de contadores. No topo, o bloco que contém essa linha é u2.
- **work** é a biblioteca lógica em que o compilador encontra a entidade. A pasta física `FPGA-STUDY\work` guarda os exercícios antigos. O QSF inclui os arquivos de `../src`.
- **entity** define o contrato do bloco. Nesse caso, há uma entrada shift de quatro bits e uma saída hex_shifter de 28 bits.
- **architecture rtl** descreve o circuito que implementa o contrato. O registrador p pertence a contadores. Outro bloco só enxerga sinais que sejam expostos pelas portas.
- **port map** liga os fios. A primeira posição conecta p a shift. A segunda conecta hex_shifter a palavra. A forma equivalente com nomes seria `port map(shift => p, hex_shifter => palavra)`.

O [pacote config_prova](src/config_prova.vhd) fornece constantes compartilhadas por meio de `use work.config_prova.all;`. Uma constante como DUTY_PCT é definida na compilação. Uma entrada como SW0 pode mudar durante a execução. Um `generic map` especializa uma instância ao montar o circuito. Em modulacao, a mesma entidade pwm_portadora é instanciada duas vezes, cada uma com sua própria forma de contagem.

**Como decidir onde editar?** Para mudar um valor, procure a constante. Para mudar o comportamento mantendo as mesmas portas, edite a arquitetura. Para transportar um sinal novo entre blocos, altere as portas, o símbolo e a ligação no BDF. Para mudar o pino físico, confira o QSF do kit.

## 4. Siga três exemplos de ponta a ponta

### Uma pressão em KEY2

O filtro espera 10 ms estáveis e produz um pulso de um ciclo. Controle coloca esse pulso em passo. Na borda de CLOCK_50 habilitada por passo, as três FSM de maquinas amostram a entrada. A página 4 exibe os resultados. Ajuste SW antes de apertar KEY2, pois as chaves passam por dois registradores e não há captura simultânea garantida se você mover várias durante a amostragem.

### De UFC ao display

Ao compilar, letra converte U, F, C e espaço em quatro grupos de sete bits ativos em zero. O anel p começa em 1000. Em uma rotação à direita ele vira 0100 e o espaço passa para a esquerda. O painel recebe palavra[27..0]. Na página 2 ele envia os grupos diretamente aos displays porque já representam segmentos. Para o relógio, recebe dígitos BCD e precisa decodificá-los primeiro. Essa diferença explica por que alterar a tabela numérica do painel não muda a letra U.

### De 25% a uma forma de onda

Em modulacao, SERRA_HZ = 2000 resulta em 25.000 ciclos por período. DUTY_PCT = 25 produz referência 6.250. A instância rampa compara o contador com a referência e mantém a saída alta de 0 a 6.249. Na página 7, LEDG0 mostra esse sinal e LEDG7 o repete quando SW7..6 = 00. O visor 1025 informa tipo 1 e 25%. A frequência precisa ser verificada pelo período da onda.

**Por que o VGA também muda se eu trocar o PWM?** Os dois blocos recebem ch(7 downto 6). A escolha economiza chaves, mas cria esse efeito simultâneo. KEY1 também tem escopo limitado. Congela os contadores e o movimento e apaga as saídas de modulação. O divisor, a recepção PS/2, a varredura VGA e os contadores internos do PWM continuam ativos.

## 5. Por que um único clock?

Todos os registradores principais usam CLOCK_50. Os sinais meio, segundo, passo e quadro habilitam atualizações por um ciclo de 20 ns. Assim o circuito não precisa usar uma tecla mecânica ou a saída de um contador como clock de outro bloco. O teclado externo é amostrado e sua borda é detectada internamente. O sinal pixel fornece a cadência de vídeo e o clock externo do DAC na DE2.

## 6. Detalhes para revisar antes da prova



### Prática 02 e prática 03

Em src/divisor.vhd, 50 milhões de ciclos por segundo divididos por 25 milhões geram dois pulsos por segundo. A contagem começa em zero e termina em 24.999.999. A fase alterna em cada pulso. A cada segunda ocorrência sai segundo. Inverter uma luz uma vez por segundo dá período de dois segundos. O pulso dura 20 ns e habilita registradores que usam o mesmo CLOCK_50. Para unificar as placas, o anel usa essa base de 50 MHz. A questão isolada pede 24 MHz, onde o limite equivalente seria 12 milhões.

Em src/contadores.vhd o contador de quatro bits volta a zero ao atingir MAX_BIN no modo crescente. Para contar até 20, o teste de igualdade precede a soma. O relógio propaga o transporte de 59 segundos aos minutos. A função bcd separa dezenas e unidades antes de painel converter cada grupo de quatro bits em segmentos ativos em zero. Em 1000 → 0100 → 0010 → 0001 → 1000 o bit que sai retorna à outra ponta por concatenação. A palavra usa um segundo anel. O comparador em maquinas usa unsigned por padrão e signed se COM_SINAL for true.

### Máquinas de estados

Após reset, entre na página 100 e forneça um passo por valor. O detector 010 percorre INICIO → UM → DOIS → COMPLETO. Acompanhe 0 → 1 → 3 → 7 no dígito direito. Dois zeros iniciais dão 1 → 0. Um passo após a detecção também reinicia. Na senha, F ativa HEX1, A e 4 mantêm a saída e 2 a desativa. A saída Moore depende do estado registrado.

Na Mealy, A até N, sem K, recebem códigos 1 a D. A tabela ARCOS em fsm_mealy.vhd contém destino e saída por entrada. Em A, altere SW0 de 0 para 1 sem apertar KEY2. HEX2 muda para 1 e HEX3 permanece 1. No passo, HEX3 passa a 2, estado B. A saída é combinacional e o estado só avança no passo.

### Prática 04 e prática 06

teclado sincroniza clock e dados, detecta a descida e lê início 0, oito bits do menos significativo para o mais significativo, paridade ímpar e parada 1. Os últimos três quadros válidos ocupam 33 bits. Um byte F0 sinaliza soltura. A sequência 23 F0 23 deve mover o quadrado para a direita apenas uma vez. A montagem do histórico conserva também os bits de enquadramento.

video usa 800×525 posições por quadro e 25 MHz de pixel, cerca de 59,52 Hz. HS fica baixo por 96 pixels e VS por duas linhas. A janela visível começa em (144,35). A ROM síncrona lê na primeira fase e a cor sai na segunda. Fora da janela o RGB é zero. A DE2 replica os bits de cor para ocupar dez bits e entrega o clock ao DAC. Para trocar a imagem, conserve a geometria, 10.800 endereços e 12 bits RGB por pixel nos dois imagem.mif. O conversor original fica em work/prat6/conversor.
