module wire_tb;
    wire a;
    reg b, c;
    assign a = b;
    assign a = c;
    initial begin
        b = 1'b0; c = 1'b0;
        #10 c = 1'b1;
        #10 c = 1'bx;
        #10 c = 1'bz;
        #10 b = 1'b1; c = 1'b0;
        #10 c = 1'b1;
        #10 c = 1'bx;
        #10 c = 1'bz;
        #10 b = 1'bx; c = 1'b0;
        #10 c = 1'b1;
        #10 c = 1'bx;
        #10 c = 1'bz;
        #10 b = 1'bz; c = 1'b0;
        #10 c = 1'b1;
        #10 c = 1'bx;
        #10 c = 1'bz;
        #10 $finish;
    end

    initial
        $monitor("Time: %g, b: %b, c: %b, a: %b", $time, b, c, a);
endmodule
