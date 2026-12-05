module adder_ripple(A,B,CIN,Y,C_out);
    input [3:0] A,B ;
    input CIN;
    output [3:0] Y ;
    output [3:0] C_out ;
    assign  Y[0]= (A[0]) ^ (B[0]) ^ (CIN);
    assign  C_out[0]= (A[0]&B[0]) | (CIN)&(A[0]^B[0]);
    assign  Y[1]= (A[1]) ^ (B[1]) ^ (C_out[0]);
    assign  C_out[1]= (A[1]&B[1]) | (C_out[0])&(A[1]^B[1]);
    assign  Y[2]= (A[2]) ^ (B[2]) ^ (C_out[1]);
    assign  C_out[2]= (A[2]&B[2]) | (C_out[1])&(A[2]^B[2]);
    assign  Y[3]= (A[3]) ^ (B[3]) ^ (C_out[2]);
    assign  C_out[3]= (A[3]&B[3]) | (C_out[2])&(A[3]^B[3]);





endmodule