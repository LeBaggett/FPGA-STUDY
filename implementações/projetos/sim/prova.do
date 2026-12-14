onerror {quit -code 1}
if {![file isdirectory work]} {vlib work}
if {![info exists pacote]} {set pacote ../src/config_prova.vhd}
vcom -93 $pacote
foreach bloco {pwm spwm modulacao botoes fsm_moore fsm_mealy plot_imagem hex_shift_decouder controle divisor contadores maquinas teclado painel movimento video} {
  vcom -93 ../src/$bloco.vhd
}
vcom -93 prova_tb.vhd
vsim work.prova_tb
onbreak {quit -code 1}
run -all
quit -code 0
