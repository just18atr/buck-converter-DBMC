`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.05.2025
// Design Name: Capacitor Dynamics
// Module Name: capacitor_dynamics
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Models Vo[n+1] = Vo[n] + (T/C)*(iL[n] - (1/R)*Vo[n])
//////////////////////////////////////////////////////////////////////////////////

module capacitor_dynamics(
    input f_comp,
    input signed [31:0] iL,  // Q16.16
    output reg signed [31:0] Vo  // Q16.16
);

    // Fixed-point parameters
    parameter signed [31:0] T_div_C = 32'sd7;     // ~e-3 in Q16.16
    parameter signed [31:0] inv_R   = 32'sd65536;   // 1.0 in Q16.16

    initial Vo=0;
    // Internal regs/regs
    reg signed [63:0] Rterm;        // (1/R) * Vo = Q32.32
    reg signed [31:0] diff;         // iL - Vo/R = Q16.16
    reg signed [63:0] mult_out;     // T/C * diff = Q32.32
    reg signed [63:0] Vo_updated;   // Vo + result = Q32.32
    always @(posedge f_comp) begin
     Rterm     = inv_R * Vo;           // Q32.32
     diff      = iL - (Rterm >>> 16);  // Q16.16
     mult_out  = T_div_C * diff;       // Q32.32
     Vo_updated = Vo + (mult_out >>> 16); // Q16.16 result


     Vo <= Vo_updated[31:0];
    end

endmodule
