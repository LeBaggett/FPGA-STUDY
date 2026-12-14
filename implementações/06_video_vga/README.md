# Lista 06 • vídeo VGA

SW7..6 = 00 exibe imagem, 01 retângulo de cor, 10 movimento automático, 11 movimento por W A S D. SW1..0 escolhe zoom no modo imagem. O projeto usa imagem.mif dentro do kit.

## Arquivos

- `src/` contém uma cópia independente dos fontes VHDL desta prática. Edite `src/config_prova.vhd` para mudar parâmetros de prova.
- `DE1/topo.qpf` e `DE2/topo.qpf` abrem o projeto da respectiva placa. Cada `topo.vhd` é o topo da hierarquia desta lista.
- `topo.qsf` escolhe dispositivo, fontes e pinos. `output_files/topo.sof` é gerado pela compilação.

Consulte [o índice das listas](../README-LISTAS.md) para abrir, compilar e gravar.
