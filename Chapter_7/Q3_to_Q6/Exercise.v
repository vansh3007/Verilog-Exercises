/* 3. Given below is an initial block with blocking procedural assignments. At
what simulation time is each statement executed? What are the intermediate
and final values of a, b, c, d? 
initial
    begin
    a = 1'b0;
    b = #10 1'bl;
    c = #5 1'b0;
    d = #20 {a, b, c};
    end
*/

// a  at t=0;
// b  at t=10;
// c  at t=15;
// d  at t=35;


/* 4. Repeat exercise 3 if nonblocking procedural assignments were used.
initial
    begin
    a <= 1'b0;
    b <= #10 1'bl;
    c <= #5 1'b0;
    d <= #20 {a, b, c};
    end
*/

// a  at t=0;
// b  at t=10;
// c  at t=5;
// d  at t=20;


/* 5. What is the order of execution of statements in the following Verilog code?
Is there any ambiguity in the order of execution? What are the final values of
a, b, c, d?
    initial
        begin
        a = 1'b0;
        #0 c = b;
        end
    initial
        begin
        b = 1'bl;
        #0 d = a;
        end
*/

// first a and b execute and after there execution c and d execute

/* 6. What is the final value of d in the following example. (Hint: See intraassignment delays).
    initial
        begin
         b = 1'bl; c = 1'b0;
         #10 b = 1'b0;
        end
    initial
        begin
         d = #25 (b| с);
        end 
*/  

//d=1'bl finally



