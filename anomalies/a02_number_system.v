module number_system_sh;
    reg [11:0] a;
    reg [3:0] b;
    initial begin
        a = 12'shc7;
        b = -4'shd;
    end

    initial begin
        $monitor("a (binary): %b, a (decimal): %0d\nb (binary): %b, b (decimal): %0d", a, a, b, b);
    end
endmodule
