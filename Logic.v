module Logic (A,B,OPCODE,L_RESULT, L_ZERO_FLAG);
     //parameter
     parameter DATA_SIZE   = 8 ;
     parameter OPCODE_SIZE = 3 ;
     //SIGNALS
     input [DATA_SIZE -1:0] A , B       ;
     input [OPCODE_SIZE-1:0] OPCODE     ;
     output reg [DATA_SIZE-1:0] L_RESULT;
     output reg L_ZERO_FLAG             ;
       // OPERATIONS
      always @(*) 
        begin
             case (OPCODE)
                3'b100: L_RESULT = (A & B);
                3'b101: L_RESULT = (A | B);
                3'b110: L_RESULT = (A ^ B);
                3'b111: L_RESULT = ( ~ A );
                default:L_RESULT = 8'b0000_0000;
             endcase
             if (L_RESULT != 8'b0) L_ZERO_FLAG = 1'b0 ;
            else L_ZERO_FLAG = 1'b1 ;
        end
endmodule //Logic 
