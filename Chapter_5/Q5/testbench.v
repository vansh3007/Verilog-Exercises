module stimulus;
reg in1,in2,sel;
wire out;

mux m1(in1,in2,sel,out);

initial begin
    in1=0;in2=1;
    $monitor("time=%0t in1=%b  in2=%b  select=%b  and out=%b",$time,in1,in2,sel,out);
    #10 sel=0;
    #10 sel=1;
end
    
endmodule