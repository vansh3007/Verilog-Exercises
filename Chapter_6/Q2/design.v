 /* 2. A magnitude comparator checks if one number is greater than or equal to or
less than another number. A 4-bit magnitude comparator takes two 4-bit
numbers, A and B, as input. We write the bits in A and B as follows.
Leftmost bit is the most significant bit.
A = A(3) A(2) A(1) A(0)
B = B(3) B(2) B(1) B(0)
The magnitude can be compared by comparing the numbers bit by bit,
starting with the most significant bit. If any bit mismatches, the number
with bit 0 is the lower number. To realize this functionality in logic
equations, let us define an intermediate variable. Notice that the function
below is an xnor function.
x(i) = A(i).B(i) + A(i)'.B(i)'
The three outputs of the magnitude comparator are A_gt_B, A_lt_B, A_eq_B.
They are defined with the following logic equations.
A_gt_B = A(3).B(3)' + x(3).A(2).B(2)' + x(3).x(2).A(1).B(1)′
x(3).x(2).x(1).A(0).B(0)'
A_lt_B = A(3)'.B(3) + x(3).A(2)'.B(2) + x(3).x(2).A(1)'.B(1) +
x(3).x(2).x(1).A(0)'.B(0)
A_eq_B = x(3).x(2).x(1).x(0)  

Write the Verilog description of the module magnitude_comparator. Instantiate
the magnitude comparator inside the stimulus module and try out a few
combinations of A and B.
*/

module comparator (
    input wire [3:0] A,
    input wire [3:0] B,
    output wire A_gt_B,
    output wire A_lt_B,
    output wire A_eq_B
);

assign A_gt_B=(A[3] && ~B[3]) || ((A[3] ~^ B[3]) && A[2] && ~B[2] ) || ((A[3] ~^ B[3]) && (A[2] ~^ B[2]) && A[1] && ~B[1] ) || ((A[3] ~^ B[3]) && (A[2] ~^ B[2]) && (A[1] ~^ B[1]) && A[0] && ~B[0] );
assign A_eq_B=(A[3] ~^ B[3]) && (A[2] ~^ B[2]) && (A[1] ~^ B[1]) && (A[0] ~^ B[0]) ;
assign A_lt_B=(~A[3] && B[3]) || ((A[3] ~^ B[3]) && ~A[2] && B[2] ) || ((A[3] ~^ B[3]) && (A[2] ~^ B[2]) && ~A[1] && B[1] ) || ((A[3] ~^ B[3]) && (A[2] ~^ B[2]) && (A[1] ~^ B[1]) && ~A[0] && B[0] );

endmodule