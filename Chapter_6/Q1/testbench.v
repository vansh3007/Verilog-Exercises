module stimulus;

reg A,B,C;
wire D,Borrow;

full_subtractor f1(.x(A),.y(B),.z(C),.D(D),.B(Borrow));

initial begin
    A=0;B=0;C=0;
        $monitor("time=%0t   A=%b  B=%b  C=%b  and Diff=%b  Borrow=%b",$time,A,B,C,D,Borrow);

    #5 C=1;
    #5 B=1; C=0;
    #5 C=1;
    #5 A=1;B=0;C=0;
    #5 C=1;
    #5 B=1; C=0;
    #5 C=1;

end
    
endmodule