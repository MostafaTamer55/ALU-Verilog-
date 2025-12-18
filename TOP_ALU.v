 module TOP_ALU (A,B,OPCODE,rstn,clk,,CIN,RESULT,COUT,ZERO_FLAG);
// PARAMETRS 
parameter DATA_SIZE  = 8;
parameter OPCODE_SIZE= 3;
//SIGNALS
input clk , rstn , CIN              ;
input  [DATA_SIZE -1:0 ] A , B      ;
input  [OPCODE_SIZE-1:0] OPCODE     ;
output reg [DATA_SIZE -1:0 ] RESULT ;
output reg  COUT , ZERO_FLAG        ;
// internal signals
reg  [DATA_SIZE -1:0 ] A_reg , B_reg        ;
reg           CIN_reg                       ;
reg  [OPCODE_SIZE-1:0] OPCODE_reg           ;
reg  [DATA_SIZE -1:0 ] RESULT_SEl           ;
reg  COUT_reg , ZERO_FLAG_SEL               ;
wire [DATA_SIZE -1:0 ] RESULT_LO,RESULT_AR  ;
wire COUT_AR, ZERO_FLAG_LO ,ZERO_FLAG_AR    ;
//institation
Logic       #(.DATA_SIZE(DATA_SIZE), .OPCODE_SIZE(OPCODE_SIZE))
L1           (.A(A_reg),.B(B_reg),.OPCODE(OPCODE_reg),
              .L_RESULT(RESULT_LO), .L_ZERO_FLAG(ZERO_FLAG_LO));

Arithmetic  #(.DATA_SIZE(DATA_SIZE), .OPCODE_SIZE(OPCODE_SIZE))
A1           (.CIN(CIN_reg),.A(A_reg),.B(B_reg),.OPCODE(OPCODE_reg),
              .A_RESULT(RESULT_AR),.A_COUT(COUT_AR),.A_ZERO_FLAG(ZERO_FLAG_AR));  

//////input signals check //////
always @(posedge clk or negedge rstn)   
 begin
    if  (!rstn)
    begin
          A_reg <=8'b0 ; B_reg <=8'b0 ; CIN_reg <=1'b0  ; OPCODE_reg <=3'b0  ;  
    end
    else  
    begin
      A_reg <=A ; B_reg <=B ; CIN_reg <=CIN; OPCODE_reg <= OPCODE;     
    end    
 end

//////output signals check//////
always @(posedge clk or negedge rstn) begin
     if(!rstn) 
        begin
            RESULT <=8'b0 ;COUT <=1'b0; ZERO_FLAG <=1'b1;
        end
     else 
     begin
        RESULT <= RESULT_SEl ; COUT<= COUT_reg ; ZERO_FLAG <= ZERO_FLAG_SEL ;
     end
end

//////OPCODE check//////
always @(posedge clk) 
    begin
          if (OPCODE_reg >= 3'b000 && OPCODE_reg<=3'b011 ) //Arithmetic
          begin
            RESULT_SEl <= RESULT_AR ; COUT_reg <= COUT_AR  ; ZERO_FLAG_SEL <= ZERO_FLAG_AR; 
          end    
          else //Logic
          begin
            RESULT_SEl <= RESULT_LO ; ZERO_FLAG_SEL <= ZERO_FLAG_LO; COUT_reg <= 1'b0; 
          end
    end

endmodule //TOP_ALU