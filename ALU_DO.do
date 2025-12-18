vlib work
vlog TOP_ALU.v Logic.v Arithmetic.v ALU_TB.v
vsim -voptargs=+acc work.ALU_TB
add wave *
run -all
#quit -sim