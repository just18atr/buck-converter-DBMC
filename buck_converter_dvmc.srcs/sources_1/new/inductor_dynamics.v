`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.04.2025 16:23:02
// Design Name: 
// Module Name: inductor_dynamics
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Models the discrete-time behavior of an inductor using Euler method:
//              iL[n+1] = iL[n] + (T/L) * (Vx[n] - Vo[n] - r*iL[n])
// 
// Dependencies: None
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module inductor_dynamics(
    input f_comp,                         // Sampling clock (1/T)
    input signed [31:0] Vx,              // Input voltage across inductor (Q16.16)
    input signed [31:0] Vo,              // Output voltage across resistor (Q16.16)
    output reg signed [31:0] iL          // Inductor current (Q16.16)
);

    // Parameters in Q16.16 fixed-point format
    parameter signed [31:0] r = 32'sd328;          // Resistance value r = 0.005 (Q16.16)
    parameter signed [31:0] T_div_L = 32'sd2621; // T/L =  (Q16.16)

    // Internal signals
    reg signed [31:0] Vdiff;           // Difference voltage = Vx - Vo (Q16.16)
    reg signed [63:0] r_iL;            // r * iL (Q32.32)
    reg signed [31:0] temp;            // Vx - Vo - r*iL (Q16.16)
    reg signed [63:0] mult_out;        // (T/L) * temp (Q32.32)
    reg signed [31:0] diL;             // Increment in iL (Q16.16)
    reg signed [63:0] iL_next;         // Next iL value before truncation (Q32.32)

    initial  iL=0;
    always @(posedge f_comp) begin
    // Calculate voltage difference
    Vdiff = Vx - Vo;             // Q16.16

    // Calculate r * iL: Q16.16 * Q16.16 = Q32.32
     r_iL = r * iL;

    // Subtract r*iL from Vdiff ? temp = Vx - Vo - r*iL (Q16.16)
     temp = Vdiff - (r_iL >>> 16); // Right shift to convert from Q32.32 to Q16.16

    // Multiply temp with T_div_L: Q16.16 * Q16.16 = Q32.32
     mult_out = T_div_L * temp;

    // Truncate result to Q16.16 by shifting right 16 bits
     diL = mult_out >>> 16;

    // Add the increment diL to current iL (Q16.16)
     iL_next = iL + diL;

    // Update output iL on positive edge of clock

        iL <= iL_next[31:0];            //  lower 32 bits (Q16.16)
    end

endmodule
