module or1_tb ();

  reg  a = 0;
  reg  b = 0;
  wire c;

  or1 dut (
      .a(a),
      .b(b),
      .c(c)
  );

  reg clk = 0;
  always #5 clk = ~clk;
  always #5 a = !a;
  always #10 b = !b;

  initial begin
    $dumpfile("or1_tb.vcd");
    $dumpvars(0, or1_tb);

    #100 $finish;
  end

endmodule
