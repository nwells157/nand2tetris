tb_name="inv1_tb"
iverilog -o ../sim/${tb_name}.out ../rtl/inv1.sv ../tb/inv1_tb.sv

cd ../sim
vvp ${tb_name}.out

gtkwave ${tb_name}.vcd

cd ../scripts
