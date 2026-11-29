module simd_8bit_adder(
    input clk,
    input rst,
    input [7:0] a,
    input [7:0] b,
    input cin,
    input simd_mode, // 0: 8-bit , 1: Dual 
    output reg [7:0] sum,
    output reg [1:0] cout
);

    reg [7:0] a_reg, b_reg;
    reg cin_reg, simd_mode_reg;

    wire [7:0] sum_combo;
    wire cout0_combo, cout1_combo;
    wire cin1_combo;

    assign cin1_combo = simd_mode_reg ? 1'b0 : cout0_combo;
    cla_4bit cla0 (
        .a(a_reg[3:0]),
        .b(b_reg[3:0]),
        .cin(cin_reg),
        .sum(sum_combo[3:0]),
        .cout(cout0_combo)
    );

    cla_4bit cla1 (
        .a(a_reg[7:4]),
        .b(b_reg[7:4]),
        .cin(cin1_combo),
        .sum(sum_combo[7:4]),
        .cout(cout1_combo)
    );

    always @(posedge clk) begin
        if (rst) begin
            a_reg <= 8'b0;
            b_reg <= 8'b0;
            cin_reg <= 1'b0;
            simd_mode_reg <= 1'b0;
            sum <= 8'b0;
            cout <= 2'b0;
        end else begin
            a_reg <= a;
            b_reg <= b;
            cin_reg <= cin;
            simd_mode_reg <= simd_mode;

            sum <= sum_combo;
            cout[0] <= cout0_combo;
            cout[1] <= cout1_combo;
        end
    end
endmodule

module cla_4bit(
    input [3:0] a,
    input [3:0] b,
    input cin,          
    output [3:0] sum,
    output cout
);
    wire [3:0] p = a ^ b;
    wire [3:0] g = a & b;
    wire [3:0] c;

    assign c[0] = g[0] | (p[0] & cin);
    assign c[1] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & cin); 
    assign c[2] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & cin); 
    assign c[3] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0]) | (p[3] & p[2] & p[1] & p[0] & cin); 
    
    assign sum = p ^ {c[2:0], cin};
    assign cout = c[3];
endmodule