/*
1. Create your own 2-input Verilog gates called my-or, my-and and my-not from
2-input nand gates. Check the functionality of these gates with a stimulus
module.
*/

module my_or (
    output wire OUT,
    input wire IN1,
    input wire IN2
);

or o1(OUT,IN1,IN2);
    
endmodule

module my_and (
    output wire OUT,
    input wire IN1,
    input wire IN2
    
);

and a1(OUT,IN1,IN2);
    
endmodule

module my_not (
    output wire OUT,
    input wire IN
);

not n1(OUT,IN);
    
endmodule