module ALU_TB ();
//parameters
parameter DATA_SIZE  = 8;
parameter OPCODE_SIZE= 3;
// signals
reg clk , rstn ,CIN           ;
reg  [DATA_SIZE -1:0 ] A , B  ;
reg  [OPCODE_SIZE-1:0] OPCODE ;
wire [DATA_SIZE -1:0 ] RESULT ;
wire COUT , ZERO_FLAG         ;

//institation
 TOP_ALU #(.DATA_SIZE(DATA_SIZE), .OPCODE_SIZE(OPCODE_SIZE))
      DUT (.clk(clk), .rstn(rstn), .CIN(CIN),.A(A), .B(B), .OPCODE(OPCODE),
           .RESULT(RESULT), .COUT(COUT), .ZERO_FLAG(ZERO_FLAG));
///////////////////CLK///////////////////
initial 
begin
    clk=0;
    forever begin
            #1 clk = ~clk;
    end
end

initial 
begin
    rstn = 0 ;
    @(negedge clk);
    rstn = 1 ;
    //////////////////////////////// FORCED ////////////////////////////////  
    //Arithmetic
    // 1
    A = 8'b0000_0000 ; B = 8'b0000_0000 ; OPCODE = 3'b000; CIN =1'b1 ; #10; //COUT =0 RESULT =0000_0001
    //2
    A = 8'b0100_0111 ; B = 8'b0100_0001 ; OPCODE = 3'b001; CIN =1'b0 ; #10; //COUT =0 RESULT =0000_0110
    //3
    A = 8'b1111_1111 ; B = 8'b0100_1001 ; OPCODE = 3'b010; CIN =1'b0 ; #10; //COUT =1 RESULT =0000_0000
    //4
    A = 8'b0011_0100 ; B = 8'b0100_1111 ; OPCODE = 3'b011; CIN =1'b1 ; #10; //COUT =0 RESULT =0100_1110
    //LOGIC
    //5
    A = 8'b0011_0001 ; B = 8'b0010_0111 ; OPCODE = 3'b100; #10; // Result = 0010_0001
    //6
    A = 8'b0011_0101 ; B = 8'b0101_1111 ; OPCODE = 3'b101; #10; // Result = 0111_1111
    //7
    A = 8'b0101_1010 ; B = 8'b0110_1001 ; OPCODE = 3'b110; #10; // Result = 0011_0011
    //8
    A = 8'b1111_0100 ; B = 8'b0101_1011 ; OPCODE = 3'b111; #10; // Result = 0000_1011
    
    //////////////////////////////// RANDOM ////////////////////////////////
     #10;
     repeat (300)
     begin
       A      = $random ;
       B      = $random ;
       OPCODE = $random %8 ; // to keep in 3 bits 
       CIN    = $random %2 ; // to keep in one bit
       @(negedge clk);
    end
    $stop;
end
    // Monitor
    initial begin
         $monitor ("A=%h, B=%h , CIN=%h , OPCODE=%h , RESULT=%h , COUT=%h , ZERO_FLAG=%h",A,B,CIN,OPCODE,RESULT,COUT,ZERO_FLAG);   
    end
    
endmodule //ALU_TB