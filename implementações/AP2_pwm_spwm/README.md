# AP2 extra • PWM e SPWM

SW7..6 = 00 mostra serra, 01 triangular, 10 complementar e 11 SPWM. LEDG0..6 mostram as saídas e LEDG7 repete a selecionada. Duty e frequências ficam em src/config_prova.vhd.

## Arquivos

- `src/` contém uma cópia independente dos fontes VHDL desta prática. Edite `src/config_prova.vhd` para mudar parâmetros de prova.
- `DE1/topo.qpf` e `DE2/topo.qpf` abrem o projeto da respectiva placa. Cada `topo.vhd` é o topo da hierarquia desta lista.
- `topo.qsf` escolhe dispositivo, fontes e pinos. `output_files/topo.sof` é gerado pela compilação.

Consulte [o índice das listas](../README-LISTAS.md) para abrir, compilar e gravar.
