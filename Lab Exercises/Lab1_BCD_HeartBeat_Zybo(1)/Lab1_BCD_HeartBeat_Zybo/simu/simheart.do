# Simulation script for ModelSim

vlib work
vcom -93 ../src/heartbeat.vhd
vcom -93 heartbeat_tb.vhd
vsim -novopt heartbeat_tb
add wave *
run -a
