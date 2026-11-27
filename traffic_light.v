module traffic_light #(
  parameter T_GREEN = 5, T_YELLOW = 2, T_RED = 5, N = 10
)(
  input clk, rst,
  output red, yellow, green
);
  localparam G = 2'd0, Y = 2'd1, R = 2'd2;
  reg [1:0] state;
  reg [3:0] limit;
  wire [3:0] t;

  always @* case (state)
    G: limit = T_GREEN  - 1;
    Y: limit = T_YELLOW - 1;
    default: limit = T_RED - 1;
  endcase

  wire done = (t == limit);

  modn_counter #(.N(N)) u_cnt (
    .clk(clk), .rst(rst | done), .en(1'b1), .count(t), .wrap()
  );

  always @(posedge clk)
    if (rst)       state <= G;
    else if (done) state <= (state == G) ? Y : (state == Y) ? R : G;

  assign green  = (state == G);
  assign yellow = (state == Y);
  assign red    = (state == R);
endmodule
