module half_adder(sum, carry, a, b);
    input a, b;
    output sum, carry;
    xor x1(sum, a, b);
    and a1(carry, a, b);
endmodule

module full_adder_using_half_adder(sum, c_out, a, b, c_in);
    input a, b, c_in;
    output sum, c_out;
    wire w1, w2, w3;
    half_adder ha1(w1, w2, a, b);
    half_adder ha2(sum, w3, w1, c_in);
    or r1(c_out, w2, w3);
endmodule
