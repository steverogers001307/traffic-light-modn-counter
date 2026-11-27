module modn_counter #(parameter N = 10, parameter W = $clog2(N)) (
  input  clk, rst, en,
  output reg [W-1:0] count,
  output wrap
);
  assign wrap = en && (count == N-1);
  always @(posedge clk)
    if (rst)     count <= 0;
    else if (en) count <= (count == N-1) ? 0 : count + 1;
endmodule
