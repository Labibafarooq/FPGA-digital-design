puts "Simulation script for ModelSim "

vlib work
vcom -93 ../src/FDIV.vhd
vcom -93 ../src/SEVEN_SEG.vhd
vcom -93 ../src/BCD_TOP.vhd

vcom -93 bcd_top_tb.vhd

vsim bcd_top_tb

add wave *
add wave  sim:/bcd_top_tb/UUT/tick
add wave  \
sim:/bcd_top_tb/UUT/C \
sim:/bcd_top_tb/UUT/HEX \
sim:/bcd_top_tb/UUT/HEX1 \
sim:/bcd_top_tb/UUT/HEX2

add wave -position insertpoint  \
sim:/bcd_top_tb/UUT/unit \
sim:/bcd_top_tb/UUT/ten

run -all
