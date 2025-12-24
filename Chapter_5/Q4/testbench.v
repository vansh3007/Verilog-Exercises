module stimulus ;

reg SET,RESET;
wire Q,Qbar;

RS_latch RS1(SET,RESET,Q,Qbar);

initial begin
    SET=0;RESET=0;
    $monitor("time=%0t SET=%b  RESET=%b  Q=%b  Qbar=%b",$time,SET,RESET,Q,Qbar);
    #10  RESET=1;
    #10 RESET=0;
    #10 SET=1;
    #10 RESET=1;
    #10  $finish;
end
    
endmodule