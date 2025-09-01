
`timescale 1ns / 1ps

module controlled_buck(
    input clk,
    input signed [31:0] V_ref,
    output signed [31:0] i_l,  // Q6.10
    output signed [31:0] v_o   // Q6.10
);
    wire q;
    reg [31:0] V_in = 32'sh000a_0000;  //Q6.10   //5
    // Main control block
    main_block m1 (
        .clk(clk),
        .Q(q),
        .data_in(v_o),
        .V_ref(V_ref)
    );

    // Correct instantiation of Buck (matches Buck module port names)
    Buck m2 (
        .V_in(V_in),      // input voltage
        .f_comp(clk), // switching frequency clock
        .Q(q),             // PWM control signal
        .i_L(i_l),        // output current
        .V_o(v_o)         // output voltage
    );

endmodule