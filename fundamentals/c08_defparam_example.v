module hello_vlsi;
    localparam count1 = 0;
    parameter count2 = 0;
    initial
        $display("Count1: %0d, Count2: %0d", count1, count2);
endmodule

module top;
    hello_vlsi w1();
    // defparam w1.count1 = 1; Note: Commented because it gives an Error 
    defparam w1.count2 = 1;
endmodule
