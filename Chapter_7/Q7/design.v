/* 7. Design a negative edge-triggered D-flipflop (D_FF) with synchronous clear,
active high (D_FF clears only at a negative edge of clock when clear is high).
Use behavioral statements only. (Hint: Output q of D_FF must be declared as
reg). Design a clock with a period of 10 units and test the D_FF. */


module D_FF (
    input wire D,
    input wire CLK,
    input wire CLR,
    output reg Q
);

always @(negedge CLK) begin
    if(CLR==1'b1)
        Q=1'b0;
    else
        Q=D;
end
    
endmodule