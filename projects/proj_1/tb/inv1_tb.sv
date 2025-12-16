`timescale 1ns / 1ps

module inv1_tb;

  reg  clk = 0;
  reg  in = 0;
  wire out;

  inv1 dut (
      .in (in),
      .out(out)
  );

  always #5 clk = ~clk;
  always #10 in = ~in;

  initial begin
    $dumpfile("inv1_tb.vcd");
    $dumpvars(0, inv1_tb);

    #100;
    $finish;

  end

endmodule
