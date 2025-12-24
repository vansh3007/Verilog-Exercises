module stimulus;

reg d,clk,clr;
wire q;

D_FF dff1(d,clk,clr,q);

initial begin
    d=1;
    clk=0;
    clr=0;

    $monitor("time=%0t   d=%b clk=%b clr=%b  and q=%b",$time,d,clk,clr,q);

    #10 d=0;
    #10 clr=1;
    #20 clr=0;
    #10 d=1;
    #20 $finish;
end

always  begin
    #5 clk=~clk;
end
    
endmodule