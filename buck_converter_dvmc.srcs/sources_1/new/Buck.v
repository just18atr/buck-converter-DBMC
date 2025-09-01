`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.05.2025
// Design Name: Buck
// Module Name: Buck
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Buck converter model with switch, inductor, and capacitor dynamics.
//              All voltages/currents are Q16.16 (signed 32-bit).
//
// Dependencies: switch_dynamics, inductor_dynamics, capacitor_dynamics
// 
// Revision:
// Revision 0.02 - Switched all paths to Q16.16
//////////////////////////////////////////////////////////////////////////////////

module Buck(
    input               f_comp,    // sampling clock
    input       signed [31:0] V_in, // Input voltage (Q16.16)
    input               Q,         // Switch control
    output      signed [31:0] V_o,   // Output voltage (Q16.16)
    output      signed [31:0] i_L  
);

    // Internal Q16.16 signals
    wire signed [31:0] V_x;  // post?switch voltage ? inductor
//    wire signed [31:0] i_L;  // inductor current

    // Switch dynamics (assumed to now handle Q16.16)
    switch_dynamics sw1 (
        .V_in   (V_in), 
        .Q      (Q), 
        .f_comp (f_comp), 
        .V_x    (V_x)
    );

    // Inductor dynamics (expects Q16.16 ports)
    inductor_dynamics ind1 (
        .f_comp (f_comp),
        .Vx     (V_x),
        .Vo     (V_o),
        .iL     (i_L)
    );

    // Capacitor dynamics (expects Q16.16 ports)
    capacitor_dynamics cap1 (
        .f_comp (f_comp),
        .iL     (i_L),
        .Vo     (V_o)
    );

endmodule
