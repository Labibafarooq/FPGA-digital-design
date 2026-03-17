puts "Simulation script for ModelSim "

vlib work
vcom -93 ../src/bcd_counter.vhd
vcom -93 bcd_counter_tb.vhd

vsim bcd_counter_tb

add wave tick1ms
add wave -divider " Counter outputs (hex) "
add wave -radix hexadecimal tens
add wave -radix hexadecimal unities

run -a
