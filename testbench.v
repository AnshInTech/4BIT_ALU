module tb();
    reg [3:0]A,B;
    reg CIN,Borrow_in;
    reg [2:0] S;
    wire [3:0] Y;
    wire Z, C, N, V,BF;
alu tsb(
    .A(A),
    .B(B),
    .CIN(CIN),
    .Borrow_in(Borrow_in),
    .S(S),
    .Y(Y),
    .Z(Z), 
    .C(C), 
    .N(N), 
    .V(V),
    .BF(BF)
    );

initial begin
    $dumpfile("alu.vcd");
    $dumpvars(0,tb);

    $display("A B S Y Z C N V BF");
    $monitor("%b %b %b %b %b %b %b %b %b",
         A,B,S,Y,Z,C,N,V,BF);
    // ADD
        A=4'b0101; B=4'b0011;
        CIN=0; Borrow_in=0; S=3'b000;
        #10;

        // SUB
        A=4'b1000; B=4'b0011;
        CIN=0; Borrow_in=0; S=3'b001;
        #10;

        // AND
        A=4'b1010; B=4'b1100;
        S=3'b010;
        #10;

        // OR
        A=4'b1010; B=4'b1100;
        S=3'b011;
        #10;

        // XOR
        A=4'b1010; B=4'b0110;
        S=3'b100;
        #10;

        // NOT A
        A=4'b1010; B=4'b0000;
        S=3'b101;
        #10;

        // Compare: A > B
        A=4'b1010; B=4'b0110;
        S=3'b110;
        #10;

        // Compare: A < B
        A=4'b0010; B=4'b1000;
        S=3'b110;
        #10;

        // Reserved
        A=4'b1010; B=4'b0101;
        S=3'b111;
        #10;

        // ADD: Carry generated
        A=4'b1111; B=4'b0001;
        CIN=0; Borrow_in=0; S=3'b000;
        #10;

        // ADD: Carry generated using CIN
        A=4'b1111; B=4'b0000;
        CIN=1; Borrow_in=0; S=3'b000;
        #10;

        // SUB: Borrow generated
        A=4'b0011; B=4'b0101;
        CIN=0; Borrow_in=0; S=3'b001;
        #10;

        // SUB: Borrow generated using Borrow_in
        A=4'b0000; B=4'b0000;
        CIN=0; Borrow_in=1; S=3'b001;
        #10;


        $finish;
end

endmodule