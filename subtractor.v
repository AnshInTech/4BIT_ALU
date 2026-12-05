module ripple_sub(A,B,CIN,C_out,Y);
    input [3:0] A,B;
    input CIN;
    output [3:0] C_out,Y;
    
    assign Y[0]=(A[0])^(B[0])^(CIN);
    assign C_out[0]=(~A[0])&(B[0]) |(~A[0])&(CIN) |(B[0])&(CIN);
    assign Y[1]=(A[1])^(B[1])^(C_out[0]);
    assign C_out[1]=(~A[1])&(B[1]) |(~A[1])&(C_out[0]) |(B[1])&(C_out[0]);
    assign Y[2]=(A[2])^(B[2])^(C_out[1]);
    assign C_out[2]=(~A[2])&(B[2]) |(~A[2])&(C_out[1]) |(B[2])&(C_out[1]);
    assign Y[3]=(A[3])^(B[3])^(C_out[2]);
    assign C_out[3]=(~A[3])&(B[3]) |(~A[3])&(C_out[2]) |(B[3])&(C_out[2]);


endmodule