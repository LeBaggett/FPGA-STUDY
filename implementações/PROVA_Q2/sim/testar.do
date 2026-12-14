onerror {quit -code 1}
if {![file isdirectory work]} {vlib work}
vcom -93 ../src/config.vhd
vcom -93 ../src/moore.vhd
vcom -93 teste.vhd
vsim work.teste
run 1 us
quit -code 0
