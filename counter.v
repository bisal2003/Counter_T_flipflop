`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/25/2025 03:26:59 PM
// Design Name: 
// Module Name: T_flipflop_asyn_ripple_counter
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module tff (
  input  wire clk,
  input  wire rst_n,   // async or sync reset; here use async for simplicity
  input  wire t,       // toggle enable
  output reg  q
);
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
      q <= 1'b0;
    else if (t)
      q <= ~q;
  end
endmodule

module T_flipflop_asyn_ripple_counter (
  input  wire clk,      // base clock
  input  wire rst_n,    // active-low reset
  output wire [3:0] q
);
  // q0 toggles on base clk
  tff tff0(.clk(clk),  .rst_n(rst_n), .t(1'b1), .q(q[0]));
  // q1 toggles on q0
  tff tff1(.clk(q[0]), .rst_n(rst_n), .t(1'b1), .q(q[1]));
  // q2 toggles on q1
  tff tff2(.clk(q[1]), .rst_n(rst_n), .t(1'b1), .q(q[2]));
  // q3 toggles on q2
  tff tff3(.clk(q[2]), .rst_n(rst_n), .t(1'b1), .q(q[3]));
endmodule
