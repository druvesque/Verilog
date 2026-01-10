// NOTE: This code is compiled on questa
module orgate(y, a, b);
    input a, b;
    output y;
    module andgate(z, m, n);
        input m, n;
        output z;
        and a1(z, m, n);
    endmodule
    or r1(y, a, b);
endmodule
