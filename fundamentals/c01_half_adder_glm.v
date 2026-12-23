module half_adder(
    input a,
    input b,
    output sum,
    output c_out
);

    xor x1(sum, a, b);
    and a1(c_out, a, b);

endmodule

module half_adder_tb;

    reg a, b;
    wire sum, c_out;

    half_adder ha1(.a(a),
                   .b(b),
                   .sum(sum),
                   .c_out(c_out)
                  );

    initial begin
        #10 a = 1'b0; b = 1'b0;
        #10 a = 1'b0; b = 1'b1;
        #10 a = 1'b1; b = 1'b0;
        #10 a = 1'b1; b = 1'b1;
    end

    initial
        $monitor("Time: %g, a: %b, b: %b, sum: %b, c_out: %b", $time, a, b, sum, c_out);

endmodule
