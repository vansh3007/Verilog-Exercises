/* 3. The 1-bit full adder described in the chapter can be expressed in a sum of
products form.
sum = a.b.c_in + a'.b.c_in' + a'.b'.c_in + a.b'.c_in'
c_out = a.b + b.c_in + a.c_in
+
Assuming a, b, c_in are the inputs and sum and c_out are the outputs, design
a logic circuit to implement the 1-bit full adder, using only and, not, and or
gates. Write the Verilog description for the circuit. You may use up to 4-input
Verilog primitive and and or gates. Write the stimulus for the full adder and
check the functionality for all input combinations. */

module full_adder (
    input  wire a,
    input  wire b,
    input  wire c_in,
    output wire sum,
    output wire c_out
);

  wire a_not, b_not, c_not, and1, and2, and3, and4, and5, and6, and7;

  not n1 (a_not, a);
  not n2 (b_not, b);
  not n3 (c_not, c_in);

  and a1 (and1, a, b, c_in);
  and a2 (and2, a_not, b, c_not);
  and a3 (and3, a, b_not, c_not);
  and a4 (and4, a_not, b_not, c_in);

  or o1 (sum, and1, and2, and3, and4);

  and a5 (and5, a, b);
  and a6 (and6, b, c_in);
  and a7 (and7, a, c_in);

  or o2 (c_out, and5, and6, and7);
endmodule
