module behavioural;
    reg a;
    initial
        a = 0;
    always
        #50 a = ~a;
endmodule
