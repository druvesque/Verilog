module number_system_sh;
    integer a;
    integer b;
    initial begin
        a = 12'shc7;
        b = -4'shd;
    end

    initial begin
        $monitor("a (binary): %b, a (decimal): %0d\nb (binary): %b, b (decimal): %0d", a, a, b, b);
    end
endmodule
