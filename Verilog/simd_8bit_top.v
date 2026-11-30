`timescale 1ns / 1ps

module simd_8bit_top (
    input            clk,
    input            rst,
    input      [7:0] a,
    input      [7:0] b,
    input            cin,
    input            simd_mode, // 0: 8-bit Mode, 1: Dual 4-bit Mode
    output reg [7:0] sum,
    output reg [1:0] cout       // cout[0]: lower CLA0 carry, cout[1]: upper CLA1 carry
);
    // Input Pipeline Registers
    reg  [7:0] a_reg;
    reg  [7:0] b_reg;
    reg        cin_reg;
    reg        simd_mode_reg;

    // Internal Combinational Wires
    wire [7:0] sum_comb;
    wire       cout0_comb;
    wire       cout1_comb;
    wire       cin1_gated;

    // Carry-Gating Cell:
    // SIMD_MODE = 0 -> Passes cout0_comb into CLA1 (8-bit mode)
    // SIMD_MODE = 1 -> Forces cin1_gated to 0 (Dual 4-bit mode)
    assign cin1_gated = simd_mode_reg ? 1'b0 : cout0_comb;

    // Lower 4-bit CLA Instance (CLA0)
    cla_4bit_core cla0 (
        .a    (a_reg[3:0]),
        .b    (b_reg[3:0]),
        .cin  (cin_reg),
        .sum  (sum_comb[3:0]),
        .cout (cout0_comb)
    );

    // Upper 4-bit CLA Instance (CLA1)
    cla_4bit_core cla1 (
        .a    (a_reg[7:4]),
        .b    (b_reg[7:4]),
        .cin  (cin1_gated),
        .sum  (sum_comb[7:4]),
        .cout (cout1_comb)
    );

    // Synchronous Input & Output Registers
    always @(posedge clk) begin
        if (rst) begin
            a_reg         <= 8'h00;
            b_reg         <= 8'h00;
            cin_reg       <= 1'b0;
            simd_mode_reg <= 1'b0;
            sum           <= 8'h00;
            cout          <= 2'b00;
        end else begin
            // Capture inputs at rising edge
            a_reg         <= a;
            b_reg         <= b;
            cin_reg       <= cin;
            simd_mode_reg <= simd_mode;

            // Register computed outputs at next rising edge
            sum           <= sum_comb;
            cout[0]       <= cout0_comb;
            cout[1]       <= cout1_comb;
        end
    end

endmodule