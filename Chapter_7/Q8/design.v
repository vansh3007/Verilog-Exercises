/* 8. Design the D-flipflop in exercise 7 with asynchronous clear (D_FF clears
whenever clear goes high. It does not wait for next negative edge). Test the
D_FF.
*/

module D_FF (
    input wire D,
    input wire CLK,
    input wire CLR,
    output reg Q
);

always @(negedge CLK or posedge CLR) begin
    if(CLR==1'b1)
        Q=1'b0;
    else
        Q=D;
end
    
endmodule