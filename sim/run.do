transcript file ./outputs/simulation.log
if {[file exists work]} {
    vdel -lib work -all
}
vlib work
vmap work work
vlog -sv ./rtl/pc.sv
vlog -sv ./testbench/pc_interface.sv
vlog -sv ./testbench/pc_pkg.sv
vlog -sv ./testbench/testbench.sv
vsim work.testbench
add wave -r sim:/testbench/*
run -all
transcript off