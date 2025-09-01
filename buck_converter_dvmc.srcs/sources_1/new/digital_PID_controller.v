//u2:
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.03.2025 17:12:31
// Design Name: 
// Module Name: Digital_VMC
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
/////////////////////////////////////////////////////////////////////////////////

module digital_PID_controller (
    input f_sw,
    input signed [31:0] N_er, // Q1.9
    output signed [31:0] N_con  // Q9.7
);

wire signed [63:0] N_prop_temp, N_int_temp1;
reg signed [63:0] N_der_temp; 
wire signed [31:0] N_prop, N_int_temp2, N_int_inst, N_der;
reg signed [31:0] N_int, N_int_temp3, N_int_temp4;
reg signed [31:0] N_er_prev;

//parameter u_int_max = 16'sb0_111111111111110;
initial begin
  N_int_temp3=0;
  N_int_temp4=0;
end
parameter signed [31:0] K_d=32'sh000a_c5b2; // Q16.16
parameter signed [31:0] K_p=32'sh0003_fefd; // Q16.16
parameter signed [31:0] K_i=32'sh0000_54e0; // Q16.16

assign N_prop_temp = K_p * N_er;  // Q32.32
assign N_prop = N_prop_temp>>>16 ; // Q16.16 

assign N_int_temp1 = K_i * N_er;  // Q32.32
assign N_int_temp2 = N_int_temp1>>>16; // Q16.16 signed extension


always @(posedge f_sw) begin
    N_int_temp4 = N_int_temp2 + N_int_temp3;
    N_int_temp3 = N_int_temp4;
end

always @(posedge f_sw) begin
    N_der_temp = K_d * (N_er - N_er_prev);  // Q32.32
    N_er_prev = N_er;
end

assign N_der = N_der_temp>>>16;  // Q16.16
assign N_int_inst = N_int_temp4;
parameter signed [31:0] u_int_max = 32'sh00111111;
always @(posedge f_sw) begin
    if (N_int_inst > u_int_max)
        N_int <= u_int_max;
    else
        N_int <= N_int_inst;
end
wire signed [31:0] N_con_temp;
assign N_con_temp = N_prop + N_int + N_der;

saturate sat( .N_con_temp(N_con_temp), .N_con_sat(N_con) );
endmodule