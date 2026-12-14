# FPGA • Onde está cada parte do projeto?

**O código VHDL fica em [src/](src/).** Abra o projeto da sua placa no Quartus e veja o circuito inteiro em `integrador.bdf`. Esse desenho é o topo da hierarquia. Cada bloco representa hardware e tem sua implementação em VHDL.

Este README fica na pasta abaixo.

~~~text
C:\Users\enilton.alves\Documents\kaue\ufc\FPGA-STUDY\implementações\projetos
~~~

| Quero… | Abra |
|---|---|
| Entender como os blocos se conectam e por que foram separados | [Arquitetura explicada](ARQUITETURA.md) |
| Trocar a palavra, sequência, tempo ou duty cycle | [src/config_prova.vhd](src/config_prova.vhd) |
| Saber quais chaves apertar e o que deve aparecer | [Guia de prova por exercício](GUIA_PROVA.md) |
| Abrir no Quartus, simular, compilar ou gravar | [Passo a passo de bancada](BANCADA.md) |

## Qual arquivo eu abro?

| Placa | Projeto para abrir | Desenho do circuito | Fontes e pinos usados pelo Quartus |
|---|---|---|---|
| DE1 | [integrador.qpf](DE1/integrador.qpf) | [integrador.bdf](DE1/integrador.bdf) | [integrador.qsf](DE1/integrador.qsf) |
| DE2 | [integrador.qpf](DE2/integrador.qpf) | [integrador.bdf](DE2/integrador.bdf) | [integrador.qsf](DE2/integrador.qsf) |

O Quartus 13 recusou os acentos de `implementações`. Abra o PowerShell nesta pasta e rode `.\projeto.ps1`. Se aparecer `Q:\`, use **File → Open Project → Q:\DE1\integrador.qpf** ou a versão DE2. Em Project Navigator, use **Hierarchy** para ver os blocos e **Files** para encontrar os fontes.

## Da edição à placa

1. Salve as mudanças e clique em **Processing → Start Compilation**. Aguarde a compilação completa com zero erros.
2. Ligue a placa conectada pela porta USB-Blaster. Em **Tools → Programmer → Hardware Setup**, selecione USB-Blaster. Use **JTAG**.
3. Confira a FPGA e selecione `output_files/integrador.sof` dentro da pasta do kit compilado. Marque **Program/Configure** e clique em **Start**. Aguarde **100% (Successful)**.

[Veja cada clique, como reconhecer o chip, trocar de kit e resolver erros de conexão](BANCADA.md).

## Mapa de pastas

~~~text
FPGA-STUDY/
├── work/                   práticas originais usadas como referência
└── implementações/
    ├── listas/             enunciados em PDF
    └── projetos/           você está aqui
        ├── src/            lógica VHDL compartilhada entre as placas
        ├── DE1/            topo, pinagem, dac.vhd e imagem.mif da DE1
        ├── DE2/            topo, pinagem, dac.vhd e imagem.mif da DE2
        ├── sim/            testes VHDL e scripts do ModelSim
        ├── prontos/        arquivos SOF compilados com os valores originais
        └── projeto.ps1     comandos de compilação e teste no Windows
~~~

**Uma edição em src vale para os dois kits.** Cada kit precisa ser recompilado separadamente. O Quartus lê os arquivos indicados no QSF. Por isso, editar uma prática antiga de `work/` não altera o integrador. Depois de compilar, grave o novo `output_files/integrador.sof` da placa.

## Primeiro exercício de leitura

Para entender como aparece **FPGA** nos displays, abra estes quatro arquivos em ordem.

1. [config_prova.vhd](src/config_prova.vhd) define o texto em `PALAVRA_PROVA`. Troque por `"UFC"` se quiser três letras.
2. [contadores.vhd](src/contadores.vhd) decide **quando e para onde** girar. Procure o registrador `p`.
3. [hex_shift_decouder.vhd](src/hex_shift_decouder.vhd) transforma cada letra em sete segmentos e ordena os quatro grupos segundo `p`.
4. [painel.vhd](src/painel.vhd) coloca os 28 bits nos displays quando `modo="010"`.

Na placa com os valores originais, pressione KEY0, depois KEY3 duas vezes. Mude SW0 e observe o sentido. SW1 habilita o anel dos LEDs, que tem seu próprio registrador.

**Por que o relógio continua contando enquanto você olha a palavra?** Ambos os circuitos existem ao mesmo tempo. KEY3 troca o resultado que chega aos displays. [Veja os caminhos dos sinais e os motivos dessa arquitetura](ARQUITETURA.md).
