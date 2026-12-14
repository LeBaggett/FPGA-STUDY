# Projetos por lista

[Guia de todos os módulos e pinos](GUIA_MODULOS_PINOS.md)

**Simulado em duas questões:** [teclado, contador e PWM/SPWM + máquina de Moore](README-PROVA.md).

Cada pasta abaixo é um projeto independente. Escolha a lista e depois o kit. O Quartus usa `topo.vhd` como topo da hierarquia, e os fontes de cada lista ficam em sua própria pasta `src`. A pasta [`projetos`](projetos) mantém o integrador anterior.

| Lista | Pasta | Exercício principal | Controles |
|---|---|---|---|
| 00 | [`00_maquinas`](00_maquinas) | Moore 010, senha e grafo Mealy | SW0 ou SW3..0 define a entrada. KEY2 dá um passo. KEY0 reinicia. |
| 02 | [`02_divisores_relogio`](02_divisores_relogio) | Divisor, pisca, contador binário, até 20 e relógio | KEY3 alterna relógio e contadores. KEY1 pausa. |
| 03 | [`03_anel_palavra_comparador`](03_anel_palavra_comparador) | Anel, palavra giratória, comparador | KEY3 alterna palavra e comparador. SW1 habilita o anel, SW0 escolhe sentido e velocidade. |
| 04 | [`04_teclado_ps2`](04_teclado_ps2) | Make, break e histórico de 33 bits | KEY3 alterna código decodificado e bits brutos. |
| 06 | [`06_video_vga`](06_video_vga) | Imagem, retângulo, movimento automático e teclado | SW7..6 seleciona 00 imagem, 01 cor, 10 automático, 11 WASD. |
| AP2 extra | [`AP2_pwm_spwm`](AP2_pwm_spwm) | PWM serra, triangular, complementar e SPWM | SW7..6 seleciona 00, 01, 10, 11. |

Todos usam KEY0 para reset, KEY1 para pausa e KEY3 para avançar o seletor interno quando há mais de uma visualização. O bloco `controle` também recebe todas as chaves, sem mudar os pinos. Cada pasta contém `DE1/topo.qpf` e `DE2/topo.qpf`, além do respectivo QSF com dispositivo e pinos. O projeto da lista 06 inclui seu próprio `imagem.mif` em cada kit.

## Abrir e compilar

O Quartus II 13.0 SP1 recusa os acentos do caminho original. Abra PowerShell nesta pasta e rode:

```powershell
.\abrir-lista.ps1 -Lista 03_anel_palavra_comparador -Kit DE1
```

O comando mostra a letra temporária e o QPF exato. No Quartus, use **File → Open Project** com esse QPF, confira **Assignments → Device** e abra `topo.vhd`. Para compilar, use **Processing → Start Compilation** ou o mesmo comando com `-Acao Compilar`. Espere `Full Compilation was successful`.

Em **Tools → Programmer**, selecione USB-Blaster e JTAG. Carregue o `output_files\topo.sof` dentro da pasta indicada pelo script, marque **Program/Configure** e clique **Start**. O [guia de bancada](projetos/BANCADA.md) mostra os cliques e as verificações.

## Onde modificar para a prova

As constantes de cada prática estão em `NOME_DA_LISTA/src/config_prova.vhd`. Edite, por exemplo, `PALAVRA_PROVA := "UFC"`, salve e recompile a lista 03. Cada lista tem sua própria cópia. A edição afeta DE1 e DE2 daquela lista após recompilar. A lógica fica nos demais arquivos da mesma pasta `src`. A [arquitetura](projetos/ARQUITETURA.md) explica o papel de cada entidade e o [guia de prova](projetos/GUIA_PROVA.md) mapeia constantes e chaves.

## Escopo da separação

Cada projeto compila apenas os blocos exigidos por sua lista e os blocos comuns de entrada e exibição. As cópias VHDL foram feitas do integrador existente. O integrador continua disponível em `projetos`. Um projeto pode ter mais de um exercício da mesma lista, escolhido pelo botão KEY3. A lista 06 produz VGA e deixa os displays apagados. O PWM/SPWM veio do trabalho AP2 e foi separado como complemento porque não há uma lista de PWM entre os PDFs em `listas`.
