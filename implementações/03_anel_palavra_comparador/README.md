# Lista 03 • anel, palavra e comparador

KEY3 alterna página 010, anel e palavra, e 011, comparação. SW1 habilita anel e SW0 define o sentido da palavra. Para comparar, SW7..4 é A, SW3..0 é B. LEDG2 indica menor, LEDG1 igual, LEDG0 maior.

## Arquivos

- `src/` contém uma cópia independente dos fontes VHDL desta prática. Edite `src/config_prova.vhd` para mudar parâmetros de prova.
- `DE1/topo.qpf` e `DE2/topo.qpf` abrem o projeto da respectiva placa. Cada `topo.vhd` é o topo da hierarquia desta lista.
- `topo.qsf` escolhe dispositivo, fontes e pinos. `output_files/topo.sof` é gerado pela compilação.

Consulte [o índice das listas](../README-LISTAS.md) para abrir, compilar e gravar.
