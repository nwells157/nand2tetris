module and1_tb ();

  reg a, b;
  wire c;

  and1 dut (
      .a(a),
      .b(b),
      .c(c)
  );

  initial begin
    $dumpfile("and1_tb.vcd");
    $dumpvars(0, and1_tb);

    a = 0;
    b = 0;

    #5 a = 1;
    b = 0;

    #5 a = 0;
    b = 1;

    #5 a = 1;
    b = 1;

    #10;

    $finish;

  end

endmodule
