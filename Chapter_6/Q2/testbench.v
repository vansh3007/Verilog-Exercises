module stimulus;

reg [3:0] a,b;
wire A_gt_B,A_eq_B,A_lt_B;

comparator c1(a,b,A_gt_B,A_lt_B,A_eq_B);

initial begin
    a=4'b1001;
    b=4'b1101;
    $monitor("a=%b  b=%b  a>b=%b  a=b=%b  a<b=%b",a,b,A_gt_B,A_eq_B,A_lt_B);

    #10 a=4'b1001;
    b=4'b0101;

    #10 a=4'b1001;
    b=4'b1001;
end
    
endmodule