module full_adder(
    input a, b, c_in,
    output sum, c_out
);
    wire w1, w2, w3;
    half_adder ha1(a, b, w1, w2);
    half_adder ha2(w1, c_in, sum, w3);
    or r1(c_out, w2, w3);
endmodule

module half_adder(
    input a,b,
    output sum,c_out
);
    xor x1(sum, a, b);
    and a1(c_out, a, b);
endmodule

module full_adder_using_ha_tb;
    reg a, b, c_in;
    wire sum, c_out;

    full_adder fa1(a, b, c_in, sum, c_out);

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

