module full_adder(
    input wire a,
    input wire b,
    input wire c_in,
    output wire s,
    output wire c_out
);

    wire p, g;

    assign p = a ^ b;
    assign g = a & b;

    assign s = p ^ c_in;
    assign c_out = g | (p & c_in);

endmodule