module stimulus;

reg A,B,C_IN;
wire SUM,C_OUT;

full_adder f1(.a(A),.b(B),.c_in(C_IN),.sum(SUM),.c_out(C_OUT));

initial begin
    A=0;B=0;C_IN=0;
        $monitor("time=%0t   A=%b  B=%b  C_IN=%b  and SUM=%b  CARRY=%b",$time,A,B,C_IN,SUM,C_OUT);

    #5 C_IN=1;
    #5 B=1; C_IN=0;
    #5 C_IN=1;
    #5 A=1;B=0;C_IN=0;
    #5 C_IN=1;
    #5 B=1; C_IN=0;
    #5 C_IN=1;

end
    
endmodule