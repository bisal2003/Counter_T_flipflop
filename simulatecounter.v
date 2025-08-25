`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/25/2025 03:30:25 PM
// Design Name: 
// Module Name: counter_simulate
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



module counter_simulate;
  reg clk=0, rst_n=0;
  wire [3:0] q;
  

  T_flipflop_asyn_ripple_counter dut(.clk(clk), .rst_n(rst_n), .q(q));

  // 10 ns clock
  always #5 clk = ~clk;

  initial begin
    rst_n = 0;
    #20; rst_n = 1;
    #300;
    rst_n = 0; #20; rst_n = 1;
    #100;
    $finish;
  end

  initial begin
    $display(" time  q");
    $monitor("%4t  %b", $time, q);
  end
endmodule