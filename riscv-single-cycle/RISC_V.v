module RISC_V (input clk, rst);


    wire [1:0] PCSrc, ResultSrc;
    wire MemWrite, ALUSrc, RegWrite,zero , lt;
    wire [2:0] ImmSrc, ALUControl, func3; 
    wire [6:0] op, func7;
     


    DataPath DP(clk, rst, PCSrc, ResultSrc,MemWrite, ALUControl, ALUSrc,  ImmSrc, RegWrite,
             zero , lt, op, func3, func7);

    Controller CU(op, func3, func7, zero, lt, PCSrc, ResultSrc, MemWrite, ALUControl, ALUSrc,  ImmSrc, RegWrite);

endmodule
