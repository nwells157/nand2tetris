iverilog -o outputs/and1_tb.out ../rtl/and1.sv ../tb/and1_tb.sv

cd outputs
vvp and1_tb.out

cd ../
gtkwave outputs/and1_tb.vcd 
