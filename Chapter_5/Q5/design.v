/* 5. Design a 2-to-1 multiplexer using bufifo and bufif1 gates as shown below. 
The delay specification for gates b1 and b2 are as follows.
Min Typ Max
Rise 1 2 3
Fall 3 4 5
Turnoff 5 6 7
Apply stimulus and test the output values.
*/

module mux (
    input wire in1,
    input wire in2,
    input wire sel,
    output wire out
);

bufif0 #(1:2:3,3:4:5,5:6:7) b1 (out,in1,sel);
bufif1 #(1:2:3,3:4:5,5:6:7) b2 (out,in2,sel);
    
endmodule