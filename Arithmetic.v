module Arithmetic (CIN,A,B,OPCODE,A_RESULT,A_COUT,A_ZERO_FLAG);
    //PARAMETERS
    parameter DATA_SIZE   = 8 ;
    parameter OPCODE_SIZE = 3 ;
    //SIGNALS
    input  CIN;
    input [DATA_SIZE -1:0] A , B       ;
    input [OPCODE_SIZE-1:0] OPCODE     ;
    output reg [DATA_SIZE-1:0] A_RESULT;
    output reg A_COUT ,  A_ZERO_FLAG   ;
   
    always @(*) 
         begin
            case (OPCODE)
               3'b000 : {A_COUT,A_RESULT} = A + B + CIN ; // Addition
               3'b001 : {A_COUT,A_RESULT} = A - B - CIN ; // Subtraction
               3'b010 : {A_COUT,A_RESULT} = A + 1'b1        ; // Increment
               3'b011 : {A_COUT,A_RESULT} = B - 1'b1        ; // Decrement
               default: {A_COUT,A_RESULT} = 9'b000_000_000  ; // DEFAULT
            endcase
            if (A_RESULT != 0) A_ZERO_FLAG = 1'b0 ;
            else A_ZERO_FLAG = 1'b1 ;
         end
endmodule //Arithmetic