`timescale 1ns / 1ps

module cla_4bit_core (
    input  [3:0] a,
    input  [3:0] b,
    input        cin,
    output [3:0] sum,
    output       cout
);
    wire [3:0] p;
    wire [3:0] g;
    wire [3:0] c; // c[0]=C1, c[1]=C2, c[2]=C3, c[3]=C4 (cout)

    // Stage 1: Propagate & Generate
    assign p = a ^ b;
    assign g = a & b;

    // Stage 2: Expanded Carry Look-Ahead Equations
    assign c[0] = g[0] | (p[0] & cin);
    assign c[1] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & cin);
    assign c[2] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & cin);
    assign c[3] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0]) | (p[3] & p[2] & p[1] & p[0] & cin);

    // Stage 3: Sum & Carry-Out
    assign sum  = p ^ {c[2:0], cin};
    assign cout = c[3];

endmodule