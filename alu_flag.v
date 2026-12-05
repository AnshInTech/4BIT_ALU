module flags(A, B, Y, S, Carry, Borrow, Z, C, N, V,BF);

    input [3:0] A, B, Y;
    input [2:0] S;
    input Carry, Borrow;
    output wire N;
    output reg BF,Z,V, C;

    always @(*) begin
        if (Y==4'b0000) begin
            Z=1'b1;
        end
        else   begin
            Z=1'b0;
        end
        if (S==3'b000) begin
            C=Carry;
            BF=1'b0;
           
        end
        else if (S!=3'b000) begin
            C=1'b0;
            V=1'b0;
        end
        if (S==3'b001) begin
            BF=Borrow;
           
        end
        else if (S!=3'b000) begin
            BF=1'b0;
            V=1'b0;
        end
        if (S == 3'b000)
            V = (~(A[3] ^ B[3])) & (A[3] ^ Y[3]);
        else if (S == 3'b001)
            V = (A[3] ^ B[3]) & (A[3] ^ Y[3]);
        else
            V = 1'b0;

    end

assign N=Y[3];


endmodule