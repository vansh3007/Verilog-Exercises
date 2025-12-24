/*
2. A 2-input xor gate can be built from my_and, my_or and my_not gates.
Construct an xor module in Verilog that realizes the logic function, z = xу'+x'y. 
Inputs are x and y, and z is the output. Write a stimulus module that
exercises all four combinations of x and y inputs.
*/

`include "../Q1/design.v"

module my_xor (
    output wire OUT,
    input wire IN1,
    input wire IN2
);

wire and1,and2,notx,noty;

my_not n1(notx,IN1);
my_not n2(noty,IN2);
my_and a1(and1,IN1,noty);
my_and a2(and2,notx,IN2);
my_or o1(OUT,and1,and2);


    
endmodule

