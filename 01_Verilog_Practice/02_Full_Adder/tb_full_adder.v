`timescale 1ns/1ps

module tb_full_adder;

    reg a, b, c_in;
    wire s, c_out;

    full_adder dut(
        .a(a),
        .b(b),
        .c_in(c_in),
        .s(s),
        .c_out(c_out)
    );

    initial begin

        $dumpfile("full_adder.vcd");
        $dumpvars(0, tb_full_adder);

        $monitor("time=%0t a=%b b=%b cin=%b sum=%b cout=%b",
                 $time, a, b, c_in, s, c_out);

        a = 0; b = 0; c_in = 0; #10;
        a = 0; b = 0; c_in = 1; #10;
        a = 0; b = 1; c_in = 0; #10;
        a = 0; b = 1; c_in = 1; #10;
        a = 1; b = 0; c_in = 0; #10;
        a = 1; b = 0; c_in = 1; #10;
        a = 1; b = 1; c_in = 0; #10;
        a = 1; b = 1; c_in = 1; #10;

        $finish;

    end

endmodule