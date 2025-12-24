module stimulus;

reg Enable, CLK, CLR;
wire [3:0] Q;

counter dut (Enable, CLK, CLR, Q);

initial CLK = 0;
always #5 CLK = ~CLK;

/* Stimulus */
initial begin
    Enable = 0;
    CLR    = 0;       
    #10 CLR = 1;       
    #10 Enable = 1;    
    #40 Enable = 0;    
    #20 Enable = 1;   
    #40 $finish;
end

initial begin
    $monitor("Time=%0t CLK=%b Enable=%b Q=%b",
              $time, CLK, Enable, Q);
end

endmodule
