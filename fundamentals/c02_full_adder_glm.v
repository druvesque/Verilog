module full_adder(
    input a,
    input b,
    input c_in,
    output sum,
    output c_out
);

    wire w1, w2, w3;
    
    xor x1(w1, a, b);
    xor x2(sum, w1, c_in);
    and a1(w2, w1, c_in);
    and a2(w3, a, b);
    or  r1(c_out, w2, w3);

endmodule

module full_adder_tb;
    reg a, b, c_in;
    wire sum, c_out;
    full_adder fa1(
        .a(a),
        .b(b),
        .c_in(c_in),
        .sum(sum),
        .c_out(c_out)
    );

    initial begin
        $display("Truth Table");
        #10 a = 1'b0; b = 1'b0; c_in = 1'b0;
        #10 a = 1'b0; b = 1'b0; c_in = 1'b1;
        #10 a = 1'b0; b = 1'b1; c_in = 1'b0;
        #10 a = 1'b0; b = 1'b1; c_in = 1'b1;
        #10 a = 1'b1; b = 1'b0; c_in = 1'b0;
        #10 a = 1'b1; b = 1'b0; c_in = 1'b1;
        #10 a = 1'b1; b = 1'b1; c_in = 1'b0;
        #10 a = 1'b1; b = 1'b1; c_in = 1'b1;
        #10 $display("Corner cases");
        #10 a = 1'bz; b = 1'b0; c_in = 1'b1;
        #10 a = 1'bx; b = 1'b0; c_in = 1'b0;
        #10 $display("Tying C_in to z/x");
        #10 a = 1'b0; b = 1'b1; c_in = 1'bz;
        #10 a = 1'b1; b = 1'b1; c_in = 1'bz;
        #10 a = 1'b0; b = 1'b0; c_in = 1'bx;
    end

    initial
        $monitor("Time: %g, a: %b, b: %b, c_in: %b, sum: %b, c_out: %b", $time, a, b, c_in, sum, c_out);
endmodule
