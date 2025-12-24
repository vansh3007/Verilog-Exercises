/* 
3.A synchronous counter can be designed by using master-slave JK flip-flops.
Design a 4-bit synchronous counter. Circuit diagrams for the synchronous
counter and the JK flip-flop are given below. Clear signal is active low. Data
gets latched on the positive edge of clock, and the output of the flip-flop
appears on the negative edge of clock. Counting is disabled when
count_enable signal is low. Write the dataflow description for the
synchronous counter. Write a stimulus file that exercises clear and
count_enable. Display the output count Q[3:0].
*/

module JK_FF (
    input  wire J,
    input  wire K,
    input  wire CLK,
    input  wire CLEAR,
    output wire Q,
    output wire Qbar
);

wire a, b, y, ybar, c, d;
wire cbar = ~CLK;

assign a    = ~(Qbar & J & CLK & CLEAR);
assign b    = ~(Q & K & CLK);
assign y    = ~(a & ybar);
assign ybar = ~(y & b & CLEAR);

assign c    = ~(y & cbar);
assign d    = ~(ybar & cbar);
assign Q    = ~(c & Qbar);
assign Qbar = ~(d & Q & CLEAR);

endmodule



module counter (
    input  wire Enable,
    input  wire CLK,
    input  wire CLR,      
    output wire [3:0] Q
);

wire [3:0] J, K, Qbar;

assign J[0] = Enable;
assign K[0] = Enable;

assign J[1] = Enable & Q[0];
assign K[1] = Enable & Q[0];

assign J[2] = Enable & Q[0] & Q[1];
assign K[2] = Enable & Q[0] & Q[1];

assign J[3] = Enable & Q[0] & Q[1] & Q[2];
assign K[3] = Enable & Q[0] & Q[1] & Q[2];

JK_FF jk0 (J[0], K[0], CLK, CLR, Q[0], Qbar[0]);
JK_FF jk1 (J[1], K[1], CLK, CLR, Q[1], Qbar[1]);
JK_FF jk2 (J[2], K[2], CLK, CLR, Q[2], Qbar[2]);
JK_FF jk3 (J[3], K[3], CLK, CLR, Q[3], Qbar[3]);

endmodule
