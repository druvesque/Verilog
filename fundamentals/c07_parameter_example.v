module subtractor #(parameter size = 8, cnt = 100) (
    input [size - 1 : 0] a, b,
    input b_in,
    output [size - 1 : 0] diff,
    output b_out
);
    assign {b_out, diff} = a - b - b_in;
endmodule

module subtractor_tb;
    parameter size1 = 9, cnt1 = 10;
    parameter size2 = 10, cnt2 = 11;
    reg [size1 - 1 : 0] a1, b1;
    reg [size2 - 1 : 0] a2, b2;
    reg c1, c2;
    wire [size1 - 1 : 0] diff1;
    wire [size2 - 1 : 0] diff2;
    wire borrow1, borrow2;

    subtractor #(size1,cnt1) s1(a1, b1, c1, diff1, borrow1);               // Positional - Mapping
    subtractor #(.size(size2), .cnt(cnt2)) s2(a2, b2, c2, diff2, borrow2); // Named Mapping
endmodule
