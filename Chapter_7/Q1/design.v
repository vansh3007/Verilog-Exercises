/* 1. Declare a register called oscillate. Initialize it to 0 and make it toggle every 30
time units. Do not use always statement (Hint: Use the forever loop).*/

module clock ;
reg oscillate;

initial begin
    oscillate=0;
    $monitor("time=%0t  and oscillate=%b",$time,oscillate);
    forever #30 oscillate=~oscillate;
end

initial #1000 $finish();

    
endmodule