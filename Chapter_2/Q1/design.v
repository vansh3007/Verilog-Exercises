/* 1.An interconnect switch (IS) contains the following components, a shared
memory (MEM), a system controller (SC) and a data crossbar (Xbar).
a. Define the modules MEM, SC, and Xbar, using the module/endmodule
keywords. You do not need to define the internals. Assume that the
modules have no terminal lists.
b. Define the module IS, using the module/endmodule keywords.
Instantiate the modules MEM, SC, Xbar and call the instances mem1, sc1,
and xbar1, respectively. You do not need to define the internals. Assume
that the module IS has no terminals.
c. Define a stimulus block (Top), using the module/endmodule keywords.
Instantiate the design block IS and call the instance is1. This is the final
step in building the simulation environment. 
*/

module MEM ;
    
endmodule

module SC ;
    
endmodule

module Xbar ;
    
endmodule

module IS;
MEM mem1();
SC sc1();
Xbar xbar1();
    
endmodule
