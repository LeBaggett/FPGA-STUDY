onerror {quit -code 1}
if {![file isdirectory work]} {vlib work}
foreach f {config ps2 contador} {vcom -93 ../src/$f.vhd}
vcom -93 teste.vhd
vsim work.teste
run 4 ms
quit -code 0
