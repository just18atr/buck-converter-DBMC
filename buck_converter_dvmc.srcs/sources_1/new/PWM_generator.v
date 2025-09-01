`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.04.2025 10:15:38
// Design Name: 
// Module Name: switch_dynamics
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


module switch_dynamics(
    input f_comp,
    input signed [31:0] V_in,//Q16.16
    input Q,
    output reg signed [31:0] V_x //Q16.16
    );

   initial begin
    V_x = 32'sd0;
   end 
   always @(posedge f_comp)begin
    V_x <= (Q)?(V_in):(0);
   end
   
endmodule
