`timescale 1ns / 1ps

module main_block (
    input clk,
    input signed [31:0] data_in,      // Q16.16 format
    input signed [31:0] V_ref,
    output Q

);

// Clock and control
wire f_sw;
wire clk_adc;
reg signed [31:0] V_in;     // Captured ADC data
wire signed [31:0] N_e;                // Error input to PID
wire signed [31:0] N_con;             // PID output 
//parameter signed [31:0] V_ref = 32'sh0006_0000;  // 5.0 in Q16.16

initial V_in = 0;

always @(posedge clk_adc)
begin
    V_in<=data_in;
end

assign N_e = V_ref-V_in;


// Module instantiations
clock_generator u1 (
    .clk_in(clk),
    .fsw(f_sw),
    .clk_adc(clk_adc)
);

digital_PID_controller u2 (
    .f_sw(f_sw),
    .N_er(N_e),
    .N_con(N_con)
);

PWM_generator u3 (
    .clk(clk),
    .N_con(N_con),
    .f_sw(f_sw),
    .Q(Q)
);

endmodule
