# Do projeto à FPGA no Quartus II 13.0 SP1

[Início](README.md) · [Arquitetura](ARQUITETURA.md) · [Guia de prova](GUIA_PROVA.md)

**O caminho completo é abrir o .qpf → editar o VHDL → compilar → selecionar o .sof → programar via JTAG.** É possível compilar sem a placa. Conecte o kit para a etapa 4.

## 1. Escolha a placa que está na bancada

Confira o nome impresso na placa e o código no chip Cyclone II. Os dois projetos têm o mesmo nome. **A pasta identifica o kit.**

| Placa | FPGA | Abra no Quartus | Grave depois de compilar |
|---|---|---|---|
| DE1 | EP2C20F484C7 | `Q:\DE1\integrador.qpf` | `Q:\DE1\output_files\integrador.sof` |
| DE2 original | EP2C35F672C6 | `Q:\DE2\integrador.qpf` | `Q:\DE2\output_files\integrador.sof` |

Se estiver escrito DE2-115, DE1-SoC ou outro modelo, estes dois projetos não correspondem à placa. O chip e os pinos mudam. Se o kit é o correto e você só quer testar a versão entregue, pode usar `prontos\DE1.sof` ou `prontos\DE2.sof` na etapa 4. Esses arquivos mantêm as configurações originais.

## 2. Abra o projeto certo

1. No Explorador do Windows, entre na pasta `FPGA-STUDY\implementações\projetos`. Confira se aparecem `src`, `DE1`, `DE2` e `projeto.ps1`.
2. Clique na barra de endereço, digite `powershell` e pressione Enter. Na janela que abrir, execute o comando abaixo.

~~~powershell
.\projeto.ps1
~~~

3. Leia a mensagem **Projetos em Q:\**. Se aparecer outra letra, use essa letra em todos os caminhos abaixo. O Quartus 13 recusou o caminho com acentos. O script cria um atalho de unidade para a mesma pasta. Repita após reiniciar o Windows.
4. Abra o **Quartus II 13.0 SP1**. Se houver outro projeto aberto, use **File → Close Project**. Em **File → Open Project**, escolha o `integrador.qpf` da etapa 1.
5. Em **Assignments → Device**, confira a família Cyclone II e o modelo da tabela. Se estiver errado, feche e abra a outra pasta. Mudar só o dispositivo deixaria a pinagem do kit anterior.
6. Em **Project Navigator → Hierarchy**, procure `integrador`. Abra `integrador.bdf` para ver os blocos. Use Zoom Fit. Em **Files**, procure `../src/config_prova.vhd` para alterar os parâmetros. Se preferir, use **File → Open** no arquivo `Q:\src\config_prova.vhd` com o projeto já aberto.

**Para trocar de exercício**, continue no mesmo projeto e use KEY3 na placa. **Para trocar de placa**, repita a escolha do QPF e compile o outro kit.

## 3. Edite e compile

1. Para um teste visível, altere apenas `PALAVRA_PROVA` de `"FPGA"` para `"UFC"` em [config_prova.vhd](src/config_prova.vhd). Salve o arquivo. Para testar a versão original, pode pular a edição.
2. Verifique que o topo continua `integrador`. Se um bloco tiver sido marcado como topo por engano, clique com o botão direito em `integrador.bdf` e use **Set as Top-Level Entity**.
3. Clique em **Processing → Start Compilation**. Aguarde a compilação completa. A análise isolada do VHDL não gera o arquivo de programação.
4. Procure **Full Compilation was successful** e **0 errors**. Abra o relatório de compilação e confira o dispositivo. Se houver erro, leia a primeira mensagem vermelha antes de tentar programar.
5. Confira a data e a hora de `output_files\integrador.sof` dentro da pasta do kit. Um arquivo antigo pode continuar lá após uma compilação que falhou.

Se alterou apenas constantes, as portas continuam iguais. Se adicionou ou removeu uma porta VHDL, atualize o símbolo com **File → Create/Update → Create Symbol Files for Current File**, confira as conexões no BDF e compile novamente.

## 4. Programe a FPGA pelo USB-Blaster

1. Com a placa desligada, conecte a alimentação apropriada e o cabo USB de dados à porta marcada **USB-Blaster** da placa. Se existir a chave **RUN/PROG**, deixe em **RUN** para carregar o SOF via JTAG. Ligue a placa.
2. No Quartus, abra **Tools → Programmer**. Clique em **Hardware Setup…** e escolha **USB-Blaster [USB-0]** ou a entrada correspondente ao cabo conectado. Feche a janela de seleção.
3. Em **Mode**, selecione **JTAG**. Veja a lista de dispositivos. Se estiver vazia, clique em **Auto Detect** e confira se o chip detectado é o da etapa 1.
4. Se a linha da FPGA já existir, selecione-a e use **Change File…** para apontar para o SOF da etapa 1. Se o Programmer estiver sem linhas e você já souber o dispositivo, **Add File…** também permite carregar o SOF. Evite criar duas linhas para a mesma FPGA. Confira novamente a pasta do arquivo.
5. Marque **Program/Configure** na linha da FPGA, clique em **Start** e espere **100% (Successful)**. A compilação prepara o arquivo no PC. É este clique em Start que o envia à placa.
6. Deixe SW7..0 em zero e pressione KEY0. Com a configuração padrão, os segundos avançam em HEX1..0. Pressione KEY3 duas vezes. LEDR9..7 devem mostrar 010 e os displays devem girar FPGA ou UFC, conforme o texto compilado.

**O SOF é volátil.** Ao desligar a placa, essa configuração se perde. Para repetir com o mesmo código, basta programar novamente com o mesmo SOF.

## 5. Se algo der errado

| Sintoma | O que conferir primeiro |
|---|---|
| O Quartus recusa o caminho | Rode o script novamente e abra o QPF pela letra exibida. Se o PowerShell bloquear o script, copie a pasta projetos inteira para um caminho sem acentos, como `C:\FPGA\projetos`, e trabalhe nessa cópia. |
| O Quartus não encontra entidades | Confira se `src` está ao lado de DE1 e DE2. Abra o QPF, mantenha o BDF no topo e confira a lista de fontes em **Assignments → Settings → Files**. |
| Hardware Setup mostra No Hardware | Confira alimentação, cabo de dados e porta USB-Blaster. No Gerenciador de Dispositivos do Windows, confira o driver. Nesta instalação ele fica em `C:\altera\13.0sp1\quartus\drivers\usb-blaster`. |
| Auto Detect não encontra o chip | Confira se a placa está ligada, o cabo correto está selecionado e a chave está em RUN. Feche outras sessões do Programmer que estejam usando o cabo. |
| O chip detectado difere do esperado | Pare e confira a placa, o QPF e a pasta do SOF. |
| Gravou, mas a palavra antiga continua | Confira se salvou o VHDL, se a compilação terminou com sucesso e se Change File aponta para o SOF atualizado. Veja também PAGINA_INICIAL. |

## Alternativa pelo PowerShell

Escolha uma linha conforme a tarefa. A programação física continua sendo feita na etapa 4.

~~~powershell
.\projeto.ps1 -Kit DE1 -Acao Compilar
.\projeto.ps1 -Kit DE2 -Acao Compilar
.\projeto.ps1 -Acao Testar
.\projeto.ps1 -Acao Simular
~~~

O script procura o Quartus e o ModelSim em `C:\altera\13.0sp1`. O parâmetro `-Altera` aceita outra raiz. Com as ferramentas fechadas, `subst Q: /D` desfaz o mapeamento se Q foi a letra criada.

## Diferenças físicas e resultados da compilação

A compilação e a simulação foram verificadas no PC. A programação por USB-Blaster e o funcionamento nos kits ainda precisam de teste físico.


| Kit | FPGA Cyclone II | CLOCK_50 | PS2_CLK / DAT | VGA | Pinos atribuídos |
|---|---|---|---|---|---|
| DE1 | EP2C20F484C7 | L1 | H15 / J14 | 4 bits por canal | [75](DE1/pinagem.csv) |
| DE2 original | EP2C35F672C6 | N2 | D26 / C24 | 10 bits por canal e DAC | [96](DE2/pinagem.csv) |

Pinagem baseada nos PDFs de work. Na DE2 as descrições de clock e dados PS/2 aparecem invertidas. Segui os nomes dos sinais na tabela. Confira isso primeiro se o teclado não responder. A versão DE2 usa HEX3..0, SW7..0 e os mesmos LEDs da DE1. Não use o SOF em DE2-115.

## Reaproveitamento e validação

- De work/AP2 vieram botoes, fsm_mealy, fsm_moore, pwm e spwm. O bloco modulacao conecta as portadoras à página 7. O detector 010 passou a zerar no erro conforme a lista. De work/prat3/DE1 veio hex_shift_decouder com o glifo P corrigido. painel adapta a tabela hexadecimal da AP1.
- De work/prat6 vieram plot_imagem e imagem.mif. A temporização e a centralização de praticaVGA foram adaptadas para um domínio de clock. O receptor amplia a lógica da AP1 com sincronização, paridade, histórico e tratamento de soltura. Os divisores e contadores foram reescritos para usar habilitações.
- Quartus II 13.0 SP1 compilou os dois BDFs com zero erros. A DE1 usa 1.620 elementos lógicos e a DE2 usa 1.619. Cada uma usa 129.600 bits de memória. Margem de setup no modelo lento de 4,650 ns na DE1 e 6,975 ns na DE2. As 171 atribuições coincidiram com os relatórios .pin.
- Houve 12 avisos na DE1 e 14 na DE2. Quatro correspondem às condições constantes que escolhem o sentido dos contadores e do anel. Incluem licença, jitter, cargas de saída sem especificação e a ROM inicializada pelo atributo ram_init_file. Na DE2 VGA_SYNC fica intencionalmente em zero. O SDC restringe o clock interno a 20 ns. A temporização externa dos periféricos e a imagem física ainda precisam de teste em bancada.
- Use Testar para validar a configuração editada. Execute o comando Simular com os padrões de fábrica e procure PASSOU. O ModelSim testa os blocos em sim/bancada.vhd, acelera a hora com pulsos injetados, cobre os 256 pares do comparador e verifica as FSM, anel, paridade, soltura, movimento e um quadro de vídeo. A ROM depende do MIF no Quartus. O teste de vídeo usa o retângulo e não valida o conteúdo da foto, o DAC físico ou os botões.
- Abra sim/vsim.wlf no ModelSim após rodar. Observe estado e sw nos primeiros 200 ns. Entre 0,07 e 3,16 ms, compare ck, d, novo e hist. O primeiro quadro tem paridade inválida e deve ser descartado. Entre 16,8 e 33,6 ms, confira hs, vs, ativo e rgb. Em um quadro são 307.200 pixels ativos, 50.400 posições com HS baixo, 1.600 com VS baixo e 180.224 pixels azuis.
