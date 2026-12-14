# Simulado da prova em dois projetos independentes

[Guia de todos os módulos, portas, pinos e implementação](GUIA_MODULOS_PINOS.md)

Os projetos ficam em `implementações/PROVA_Q1` e `implementações/PROVA_Q2`. Cada um contém fontes próprios em `src` e versões DE1 e DE2. O topo de cada versão é `topo.vhd`.

## Questão 1 — teclado, divisores, contador HEX e PWM/SPWM

Abra `PROVA_Q1/DE1/topo.qpf` ou `PROVA_Q1/DE2/topo.qpf`.

| Ação | Resultado |
|---|---|
| Pressione KEY0 | Zera a contagem e para o sentido. |
| Pressione A no teclado PS/2 | Escolhe contagem crescente. |
| Pressione B no teclado PS/2 | Escolhe contagem decrescente. |
| HEX1..0 | Mostram o valor do contador de 00 a FF. |
| HEX3..2 | Mostram o último byte recebido do teclado. |
| LEDR7..0 | Repetem o contador em binário. |
| LEDR9..8 | 01 crescente, 10 decrescente, 00 parado. |
| LEDG1 | PWM. |
| LEDG4..2 | Três fases SPWM. |

A tecla A tem make code `1C`, e B tem `32` no conjunto PS/2 2. O byte `F0` anuncia soltura. O contador ignora esse byte e o próximo byte, para que soltar a tecla não mude o sentido. Cada tecla seleciona uma direção persistente. O contador começa a mudar no próximo pulso do divisor daquela direção.

Edite `PROVA_Q1/src/config.vhd` para trocar `TECLA_CRESCE`, `TECLA_DECRESCE`, `MS_CRESCE`, `MS_DECRESCE`, `MAX_CONTAGEM`, `PWM_PERCENTUAL`, `PWM_HZ` e `SPWM_HZ`. `MS_CRESCE=250` gera quatro passos por segundo e `MS_DECRESCE=750` gera um passo a cada 750 ms. O divisor gera pulsos de habilitação de um ciclo, mantendo os registradores no clock de 50 MHz.

Os blocos em `src` são `ps2.vhd` para capturar o quadro e verificar paridade, `base_tempo.vhd` para os dois intervalos, `contador.vhd` para direção e valor, `hex.vhd` para os displays e `modulacao.vhd` para PWM/SPWM. `topo.vhd` os conecta. A LUT de seno tem 36 amostras, com defasagem de 120 graus entre as três fases.

## Questão 2 — máquina de Moore apresentada separadamente

Abra `PROVA_Q2/DE1/topo.qpf` ou `PROVA_Q2/DE2/topo.qpf`.

1. Pressione KEY0 para voltar a S0.
2. Ajuste SW3..0 para o valor de entrada. No exemplo, S0 espera 0, S1 espera 1 e S2 espera 0.
3. Suba SW4 para 1 e aguarde ao menos 10 ms. Esse gesto representa um pulso de clock da máquina. Baixe SW4 antes do passo seguinte.
4. Observe HEX0 ou LEDR3..0. Eles mostram os estados S0=0, S1=1, S2=2 e S3=3. LEDG0 acende em S3.

A máquina usa uma tabela `TRANSICAO` em `PROVA_Q2/src/moore.vhd`. Quando o professor apresentar outro grafo, troque os nomes dos estados e cada linha da tabela. Em `S0=>(0=>S1,others=>S0)`, entrada 0 leva a S1 e qualquer outro valor mantém S0. Depois ajuste a condição da saída `saida` e a codificação `estado_hex`. A saída Moore depende do estado registrado. O filtro em `passo_chave.vhd` transforma a subida de SW4 em um único pulso de 20 ns. Isso evita usar a chave mecânica como clock direto da FPGA. `ANTIRRUIDO_MS` está em `src/config.vhd`.

## Abrir, compilar e gravar

O Quartus II 13.0 SP1 recusa acentos no caminho original. Abra PowerShell na pasta `implementações` e execute `subst T: "$PWD"` se T estiver livre. Então abra, por exemplo, `T:\PROVA_Q1\DE1\topo.qpf` por **File → Open Project**. Confira o dispositivo em **Assignments → Device**, compile em **Processing → Start Compilation** e espere `Full Compilation was successful`. Em **Tools → Programmer**, escolha USB-Blaster, modo JTAG e o novo `T:\PROVA_Q1\DE1\output_files\topo.sof`. Marque **Program/Configure** e clique **Start**. Repita com Q2 quando for apresentar a segunda questão. O [guia detalhado de bancada](projetos/BANCADA.md) cobre o procedimento completo.

Os quatro projetos compilaram com zero erros no Quartus. O ModelSim validou PS/2, make/break, duas direções, passos e saída Moore. Os arquivos compilados também estão em cada pasta `prontos`. Para repetir a simulação, abra `sim` e execute `vsim -c -do testar.do`. O teste físico ainda depende da placa. O exemplo de Moore foi escolhido porque o grafo exato da prova não foi fornecido.
