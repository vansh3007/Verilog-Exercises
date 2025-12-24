module stimulus;

reg x,y;
wire out;

my_xor x1(out,x,y);

initial begin
    x=0;
    y=0;

    $monitor("time=%0t  x=%b  y=%b   then x xor y = %b",$time,x,y,out);

    #5 y=1;
    #5 y=0;x=1;
    #5 y=1;
    #5 $finish;

end
    
endmodule