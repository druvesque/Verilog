// NOTE: This code is compiled on questa
module orgate(y, a, b);
    input a, b;
    output y;
    wire w1;
    module andgate;
        // input m, n;
        // output z;
        and a1(w1, a, b);
    endmodule
    or r1(y, w1, b);
endmodule
