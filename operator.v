module bit_xor_gate(A,B,AND,OR,XOR,NOT);
    input [3:0] A,B;
    output [3:0] AND,OR,XOR,NOT;
    assign XOR = (A ^ B);
    assign AND = (A & B);
    assign OR = (A | B);
    assign NOT = ~(A);

endmodule