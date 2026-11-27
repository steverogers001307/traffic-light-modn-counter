`timescale 1ns/1ps
module tb;
  reg clk = 0, rst = 1;
  wire r, y, g;
  integer i, errors = 0;
  traffic_light dut(.clk(clk), .rst(rst), .red(r), .yellow(y), .green(g));
  always #5 clk = ~clk;

  initial begin
    $dumpfile("tb.vcd"); $dumpvars(0, tb);
    repeat (2) @(posedge clk);
    rst = 0;
    repeat (2) begin
      for (i = 0; i < 5; i = i + 1) begin #1; if (!g) errors = errors + 1; @(posedge clk); end
      for (i = 0; i < 2; i = i + 1) begin #1; if (!y) errors = errors + 1; @(posedge clk); end
      for (i = 0; i < 5; i = i + 1) begin #1; if (!r) errors = errors + 1; @(posedge clk); end
    end
    $display(errors == 0 ? "PASS" : "FAIL: %0d errors", errors);
    $finish;
  end
endmodule
