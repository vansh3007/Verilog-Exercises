module stimulus;
reg in1,in2;
wire o1,o2,o3;

my_or or1(o1,in1,in2);
my_and and1(o2,in1,in2);
my_not not1(o3,in1);

initial begin
    in1=0;
    in2=1;
    #0 $display("in1=%b in2=%b ||  or=%b  and=%b  not of in1=%b",in1,in2,o1,o2,o3);
end

endmodule