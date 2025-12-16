tb_name="xor1_tb"
iverilog -o ../sim/${tb_name}.out ../rtl/xor1.sv ../tb/xor1_tb.sv

cd ../sim
vvp ${tb_name}.out

gtkwave ${tb_name}.vcd 

cd ../scripts
