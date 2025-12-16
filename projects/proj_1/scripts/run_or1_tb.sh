tb_name="or1_tb"
iverilog -o ../sim/${tb_name}.out ../rtl/or1.sv ../tb/or1_tb.sv

cd ../sim
vvp ${tb_name}.out

gtkwave ${tb_name}.vcd 

cd ../scripts
