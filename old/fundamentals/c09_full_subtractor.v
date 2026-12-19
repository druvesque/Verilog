module half_subtractor(diff, borrow, a, b);
    input a, b;
    output diff, borrow;
    wire w;
    xor x1(diff, a, b);
    not n1(w, a);
    and a1(borrow, w, b);
endmodule

module full_subtractor(diff, b_out, a, b, b_in);
    input a, b, b_in;
    output diff, b_out;
    wire w1, w2, w3;
    half_subtractor hs1(w1, w2, a, b);
    half_subtractor hs2(diff, w3, w1, b_in);
    or r1(b_out, w2, w3);
endmodule

module full_subtractor_tb;
    reg a, b, b_in;
    wire diff, b_out;
    full_subtractor fs1(diff, b_out, a, b, b_in);

    initial begin
        $dumpfile("wv.vcd");
        $dumpvars(0, full_subtractor_tb);
    end

    initial begin
        $dumpon;
        a = 1'b0; b = 1'b0; b_in = 1'b0;
        #10 a = 1'b0; b = 1'b1; b_in = 1'b1;
        #10 $dumpoff;
        #10 a = 1'b0; b = 1'b0; b_in = 1'b1;
        #10 a = 1'b1; b = 1'b1; b_in = 1'b1;
    end

    initial
        $monitor("Time: %g, a: %b, b: %b, b_in: %b, diff: %b, b_out: %b", $time, a, b, b_in, diff, b_out);
endmodule
