module half_adder(sum, carry, a, b);
    input a, b;
    output sum, carry;
    xor x1(sum, a, b);
    and a1(carry, a, b);
endmodule

module half_adder_tb;
    reg a, b;
    wire sum, carry;
    half_adder ha1(
                   .sum(sum),
                   .carry(carry),
                   .a(a),
                   .b(b)
                  );

    initial begin
        #10 a = 1'b0; b = 1'b0;
        #10 a = 1'b0; b = 1'b1;
        #10 a = 1'b1; b = 1'b0;
        #10 a = 1'b1; b = 1'b1;
    end

    initial
        $monitor("Time: %g, a: %b, b: %b, sum: %b, carry: %b", $time, a, b, sum, carry);
endmodule
