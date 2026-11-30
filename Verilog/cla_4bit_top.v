`timescale 1ns / 1ps

module cla_4bit_top (
    input            clk,
    input            rst,
    input      [3:0] a,
    input      [3:0] b,
    input            cin,
    output reg [3:0] sum,
    output reg       cout
);
    // Input Pipeline Registers
    reg  [3:0] a_reg;
    reg  [3:0] b_reg;
    reg        cin_reg;

    // Combinational Outputs from Core
    wire [3:0] sum_comb;
    wire       cout_comb;

    // Instantiate 4-bit CLA Core
    cla_4bit_core u_cla4 (
        .a    (a_reg),
        .b    (b_reg),
        .cin  (cin_reg),
        .sum  (sum_comb),
        .cout (cout_comb)
    );

    // Synchronous Input & Output Registers
    always @(posedge clk) begin
        if (rst) begin
            a_reg   <= 4'b0000;
            b_reg   <= 4'b0000;
            cin_reg <= 1'b0;
            sum     <= 4'b0000;
            cout    <= 1'b0;
        end else begin
            // Capture inputs at rising edge
            a_reg   <= a;
            b_reg   <= b;
            cin_reg <= cin;

            // Register computed outputs at next rising edge
            sum     <= sum_comb;
            cout    <= cout_comb;
        end
    end

endmodule