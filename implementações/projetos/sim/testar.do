onerror {quit -code 1}
if {![file isdirectory work]} {vlib work}
foreach bloco {config_prova pwm spwm modulacao botoes fsm_moore fsm_mealy plot_imagem hex_shift_decouder controle divisor contadores maquinas teclado painel movimento video} {
  vcom -93 ../src/$bloco.vhd
}
vcom -93 bancada.vhd
vsim work.bancada
onbreak {quit -code 1}
log sim:/bancada/estado sim:/bancada/sw sim:/bancada/passo sim:/bancada/rst sim:/bancada/hs sim:/bancada/vs sim:/bancada/ativo sim:/bancada/rgb sim:/bancada/ck sim:/bancada/d sim:/bancada/novo sim:/bancada/makecode sim:/bancada/hist
set NumericStdNoWarnings 1
run 35 ms
quit -code 0


