/*
1. What are the basic components of a module? Which components are mandatory?

Basic components of a module:
1. Module declaration
. Uses the keyword module
· Contains the module name

2. Port list
· Specifies inputs, outputs, and inouts

3. Port declarations
. Defines direction and data types of ports

4. Internal declarations
· Wires, registers, parameters, memories, integers

5. Module body
· Behavioral blocks (initial, always)
· Dataflow statements ( assign )
. Gate-level or structural descriptions

6. Module termination
. Ends with endmodule

Mandatory components
. module keyword
. Module name
. endmodule

Port list, I/O ports, and internal logic are optional.



2. Does a module that does not interact with its environment have any I/O ports? Does it have a port list in the module definition?

A module that does not interact with its environment:
. Does not have any I/O ports
. Does not require a port list in the module definition

Such a module is still valid in Verilog and is commonly used for testbenches, stimulus generation, and internal logic.

*/



/* 3. A 4-bit parallel shift register has I/O pins as shown in the figure below.
Write the module definition for this module shift_reg. Include the list of
ports and port declarations. You do not need to show the internals. */

module shift_reg(
    input wire [3:0] reg_in;
    input wire clock;
    output reg [3:0] reg_out;
);
endmodule

/*4. Declare a top-level module stimulus. Define REG_IN (4 bit) and CLK (1 bit)
as reg register variables and REG_OUT (4 bit) as wire. Instantiate the
module shift_reg and call it sr1. Connect the ports by ordered list.

5. Connect the ports in Step 4 by name.
*/

module stimulus;

reg [3:0] REG_IN;
reg CLK;
wire [3:0] REG_OUT;

shift_reg sr1(REG_IN,CLK,REG_OUT);
shift_reg sr2(.reg_in(REG_IN),.clk(CLK),.reg_out(REG_OUT));


endmodule

/*
6. Write the hierarchical names for variables REG_IN, CLK, and REG_OUT.
7. Write the hierarchical name for the instance sr1. Write the hierarchical names
for its ports clock and reg_in.
*/

REG_IN:stimulus.REG_IN
CLK:stimulus.CLK
REG_OUT:stimulus.REG_OUT

REG_IN:stimulus.sr1.reg_in
CLK:stimulus.sr1.clk

