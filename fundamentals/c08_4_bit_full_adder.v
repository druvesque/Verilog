module full_adder(sum, c_out, a, b, c_in);
    input a, b, c_in;
    output sum, c_out;
    wire w1, w2, w3;
    xor x1(w1, a, b);
    xor x2(sum, w1, c_in);
    and a1(w2, a, b);
    and a2(w3, w1, c_in);
    or r1(c_out, w2, w3);
endmodule

module four_bit_full_adder(sum, c_out, a, b, c_in);
    input [3:0] a, b;
    input c_in;
    output [3:0] sum;
    output c_out;
    wire w1, w2, w3;
    full_adder fa1(sum[0], w1, a[0], b[0], c_in);
    full_adder fa2(sum[1], w2, a[1], b[1], w1);
    full_adder fa3(sum[2], w3, a[2], b[2], w2);
    full_adder fa4(sum[3], c_out, a[3], b[3], w3);
endmodule

module four_bit_adder_tb;
    reg [3:0] a, b;
    reg c_in;
    wire [3:0] sum;
    wire c_out;

    four_bit_full_adder a1(
                           .sum(sum),
                           .c_out(c_out),
                           .a(a),
                           .b(b),
                           .c_in(c_in)
                          );

    initial begin
        #10 a = 4'b0000; b = 4'b0101; c_in = 1'b0;
        #10 a = 4'b0010; b = 4'b1101; c_in = 1'b1;
        #10 a = 4'b0100; b = 4'b1011; c_in = 1'b0;
        #10 a = 4'b1100; b = 4'b1111; c_in = 1'b0;
        #10 a = 4'b1110; b = 4'b0111; c_in = 1'b1;
        #10 a = 4'b1111; b = 4'b1101; c_in = 1'b0;
    end

    initial
        $monitor("Time: %g, a: %b, b: %b, c_in: %b, sum: %b, c_out: %b", $time, a, b, c_in, sum, c_out);
endmodule
