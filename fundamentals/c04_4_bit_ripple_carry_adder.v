module ripple_carry_adder_4_bit(
    input [3:0] a, b,
    input c_in,
    output [3:0] sum,
    output c_out
);
    wire w1, w2, w3;
    full_adder fa1(a[0],b[0],c_in,sum[0],w1);
    full_adder fa2(a[1],b[1],w1,sum[1],w2);
    full_adder fa3(a[2],b[2],w2,sum[2],w3);
    full_adder fa4(a[3],b[3],w3,sum[3],c_out);
endmodule

module full_adder(
    input a, b, c_in,
    output sum, c_out
);
    wire w1, w2, w3;
    xor x1(w1, a, b);
    xor x2(sum, w1, c_in);
    and a1(w2, w1, c_in);
    and a2(w3, a, b);
    or  r1(c_out, w2, w3);
endmodule

module ripple_carry_adder_tb;
    reg [3:0] a, b;
    reg c_in;
    wire [3:0] sum;
    wire c_out;

    ripple_carry_adder_4_bit rc1(
        .a(a),
        .b(b),
        .c_in(c_in),
        .sum(sum),
        .c_out(c_out)
    );

    initial begin
        #10 a = 4'b0010; b = 4'b0011; c_in = 1'b0;
        #10 a = 4'b1000; b = 4'b0111; c_in = 1'b0;
        #10 a = 4'b1000; b = 4'b1000; c_in = 1'b0;
    end

    initial
        $monitor("Time: %g, a: %0d, b: %0d, c_in: %b, sum: %0d, c_out: %b", $time, a, b, c_in, sum, c_out);
endmodule
