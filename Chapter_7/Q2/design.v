/* 2. Design a clock with time period = 40 and a duty cycle of 25% by using the
always and initial statements. The value of clock at time = 0 should be
initialized to 0. */

module clock;
reg clk;
initial begin
    clk=0;
    $monitor("time=%0t  clk=%b",$time,clk);
    #1000 $finish;
end

always begin
    #30 clk=1;
    #10 clk=0;
end
    
endmodule