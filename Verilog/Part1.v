module cla_adder(
    input clk,
    input rst,
    input [3:0] a,
    input [3:0] b,
    input cin,          
    output reg [3:0] sum,
    output reg cout
);

    reg [3:0] a_out, b_out;
    reg cin_out;        
    reg [3:0] p, g, c;

    always @(posedge clk) begin
        if (rst) begin
            a_out <= 4'b0;
            b_out <= 4'b0;
            cin_out <= 1'b0;
            sum <= 4'b0;
            cout <= 1'b0;
        end else begin
            a_out <= a;
            b_out <= b;
            cin_out <= cin;
            sum <= p ^ {c[2:0], cin_out}; 
            cout <= c[3];                 
        end
    end

    always @(*) begin
        p = a_out ^ b_out;
        g = a_out & b_out;

        c[0] = g[0] | (p[0] & cin_out);
        c[1] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & cin_out); 
        c[2] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & cin_out); 
        c[3] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0]) | (p[3] & p[2] & p[1] & p[0] & cin_out); 
    end
endmodule
