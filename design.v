module alu(A,B,CIN,Borrow_in,S,Y,Z, C, N, V,BF);
    input [3:0]A,B;
    input CIN,Borrow_in;
    input [2:0] S;
    wire [3:0] adder_ripple_output,ripple_sub_output,AND,OR,XOR,NOT,RESERVED;
    wire  G;
    assign RESERVED=4'b0000;
    wire [3:0] borrow_chain,carry_chain;
    output wire [3:0] Y;
    output Z, C, N, V,BF;



adder_ripple aadder(
    .A(A),
    .B(B),
    .CIN(CIN),
    .Y(adder_ripple_output),
    .C_out(carry_chain)
    );
ripple_sub sub(
    .A(A),
    .B(B),
    .CIN(Borrow_in),
    .C_out(borrow_chain),
    .Y(ripple_sub_output)
    );
bit_xor_gate OPERATOR(
    .A(A),
    .B(B),
    .AND(AND),
    .OR(OR),
    .XOR(XOR),
    .NOT(NOT));

comp cp(
    .A(A),
    .B(B),
    .G(G),
    .E(),
    .L()
    );
mux_8 allu(
    .I0(adder_ripple_output),
    .I1(ripple_sub_output),
    .I2(AND),
    .I3(OR),
    .I4(XOR),
    .I5(NOT),
    .I6({3'b000,G}),
    .I7(RESERVED),
    .S(S),
    .Y(Y)
    );
flags real_f(
    .A(A),
    .B(B),
    .Y(Y), 
    .S(S), 
    .Carry(carry_chain[3]), 
    .Borrow(borrow_chain[3]), 
    .Z(Z), 
    .C(C),
    .N(N), 
    .V(V),
    .BF(BF));


endmodule