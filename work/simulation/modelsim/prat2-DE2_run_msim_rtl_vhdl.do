transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {C:/altera/13.0sp1/work/decouder_1bit.vhd}
vcom -93 -work work {C:/altera/13.0sp1/work/freq_div.vhd}
vcom -93 -work work {C:/altera/13.0sp1/work/count_4bits.vhd}

