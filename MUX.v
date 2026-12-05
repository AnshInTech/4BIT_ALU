module mux_8(I0,I1,I2,I3,I4,I5,I6,I7,S,Y);
    input [3:0] I0,I1,I2,I3,I4,I5,I6,I7 ;
    input [2:0] S;
    output reg [3:0] Y;
    always @(*) begin
        if (S==3'b000) begin
            Y=I0;
            
        end
        else if (S==3'b001) begin
            Y=I1;
            
        end
        else if (S==3'b010) begin
            Y=I2;
            
        end
        else if (S==3'b011) begin
            Y=I3;
            
        end
        else if (S==3'b100) begin
            Y=I4;
            
        end
        else if (S==3'b101) begin
            Y=I5;
            
        end
        else if (S==3'b110) begin
            Y=I6;
            
        end
        else begin
            Y=I7;
            
        end
    end
endmodule