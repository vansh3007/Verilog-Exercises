/* 4. The logic diagram for an RS latch with delay is shown below.
Write the Verilog description for the RS latch. Include delays of 1 unit when
instantiating the nor gates. Write the stimulus module for the RS latch,
using the following table, and verify the outputs.*/

module RS_latch (
    input wire set,
    input wire reset,
    output wire q,
    output wire qbar
);

 nor #1 n1(q,reset,qbar);
 nor #1 n2(qbar,set,q);

    
endmodule