module NumberTest;
    reg [11:0] a;

    initial begin
        a = 8'shA6;
        #10 a = 8'sh6A;
        #10 a = 'shA6;
        #10 a = 'sh6A;
        #10 a = 9'shA6;
        #10 a = 4692;
        #10 $display("Testing negative Values");
        #10 a = -8'shA6;
        #10 a = -'shA6;
        #10 a = -9'shA6;
        #10 a = -9'sh6A;
    end

    initial 
        $monitor("Time: %g, a: %b", $time, a);
endmodule
