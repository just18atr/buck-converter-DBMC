module saturate(
    input  signed [31:0] N_con_temp, // Q9.7 input
    output reg    signed [31:0] N_con_sat // Q9.7 output
);

    // Define saturation limits in Q9.7
    parameter signed [31:0] MAX = 32'sh0003_0000; // +3.0
    parameter signed [31:0] MIN = 32'sh0000_0000; //  0.0

    always @(*) begin
        if (N_con_temp > MAX)
            N_con_sat = MAX; // Clamp to 3.0
        else if (N_con_temp < MIN)
            N_con_sat = MIN; // Clamp to 0.0
        else
            N_con_sat = N_con_temp; // Within range
    end

endmodule