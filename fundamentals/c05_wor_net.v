module wor_tb;
    reg a, b;
    wor y;

    assign y = a;
    assign y = b;

    initial begin
        a = 1'b0; b = 1'b0;
        #10 a = 1'b0; b = 1'b1;
        #10 a = 1'b0; b = 1'bx;
        #10 a = 1'b0; b = 1'bz;        
        #10 a = 1'b1; b = 1'b0;
        #10 a = 1'b1; b = 1'b1;
        #10 a = 1'b1; b = 1'bx;
        #10 a = 1'b1; b = 1'bz;        
        #10 a = 1'bx; b = 1'b0;
        #10 a = 1'bx; b = 1'b1;
        #10 a = 1'bx; b = 1'bx;
        #10 a = 1'bx; b = 1'bz;        
        #10 a = 1'bz; b = 1'b0;
        #10 a = 1'bz; b = 1'b1;
        #10 a = 1'bz; b = 1'bx;
        #10 a = 1'bz; b = 1'bz;        
    end

    initial 
        $monitor("Time: %g, a: %b, b: %b, y: %b", $time, a, b, y);
endmodule
