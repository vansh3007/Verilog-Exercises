/*
1. Practice writing the following numbers
a. Decimal number 123 as a sized 8-bit number in binary. Use_for
readability.
b. A 16-bit hexadecimal unknown number with all x'S.
c. A 4-bit negative 2 in decimal. Write the 2's complement form for this
number.
d. An unsized hex number 1234.
*/

reg a1=8'b0111_1011;
reg b1=16'bxxxx_xxxx_xxxx_xxxx;
reg c1=-4'd2; // 2's complement form=1100
reg d1='h1234;

/*
2. Are the following legal strings? If not, write the correct strings.
a. "This is a string displaying the % sign"
b. "out = in1 + in2"
c. "Please ring a bell \007"
d. "This is a backslash \ character\n"
*/

a="This is a string displaying the % sign";
b="out = in1 + in2";
c="Please ring a bell %a";
d="This is a backslash \\ character\n";


/*
3. Are these legal identifiers?
a. system1
b. 1reg
c. $latch
d. exec$
*/
legal identifiers:system1, exec$;

/*
4. Declare the following variables in Verilog.
a. An 8-bit vector net called a in.
b. A 32-bit storage register called address. Bit 31 must be the most
significant bit. Set the value of the register to a 32-bit decimal number
equal to 3.
c. An integer called count.
d. A time variable called snap_shot.
e. An array called delays. Array contains 20 elements of the type integer.
f. A memory MEM containing 256 words of 64 bits each.
g. A parameter cache_size equal to 512.
*/

reg [7:0] in;
reg [31:0] address;
integer count;
time snap_shot;
integer delays [0:19];
reg [63:0] MEM [255:0];
parameter cache_size =512;

/*
5. What would be the output/effect of the following statements?
a. latch = 4'd12;
$display("The current value of latch = %b\n", latch);
b. in_reg = 3'd2;
$monitor($time, "In register value = %b\n", in_reg[2:0]);
C. `define MEM_SIZE 1024
$display("The maximum memory size is %h", 'MEM_SIZE);
*/

a=The current value of latch =1100;
b=0 In register value =010;
c=The maximum memory size is 400;