module Controller (input [6:0] op, input [2:0] func3, input [6:0] func7, input zero, lt,
                   output reg [1:0] PCSrc, output reg [1:0] ResultSrc, output reg MemWrite,output reg[2:0] ALUControl,
                   output reg ALUSrc, output reg [2:0] ImmSrc, output reg RegWrite);

    reg branch, Jal, Jalr;
    reg [1:0] ALUOP;

    always @(op) begin
        {ResultSrc,MemWrite,ALUSrc,ImmSrc,RegWrite,branch, Jal, Jalr,ALUOP} = 13'b0;
        
        case (op)

        7'b0000011 : {RegWrite,ALUSrc,ResultSrc} = 4'b1101;          // load word
        7'b0100011 : {ImmSrc , ALUSrc , MemWrite } = 5'b00111;       // Store word
        7'b0110011 : {RegWrite , ALUOP} = 3'b110;                    // R type
        7'b1100011 : {ImmSrc , branch , ALUOP} = 6'b010101;          // B type
        7'b0010011 : {RegWrite , ALUSrc , ALUOP} = 4'b1111;          // I type
        7'b1101111 : {RegWrite , ImmSrc , ResultSrc , Jal} = 7'b1100101 ;   // jal
        7'b0110111 : {RegWrite , ImmSrc , ResultSrc} = 6'b101111;           //U type
        7'b1100111 : {RegWrite , ALUSrc , ResultSrc , Jalr} = 5'b11101;     //Jalr 

        endcase       
    end
    
    always @(func3,func7,ALUOP) begin
        ALUControl = 3'b0;
        case (ALUOP)
            2'b00 : ALUControl = 3'b000;
            2'b01 : ALUControl = 3'b001;
            2'b10 : ALUControl =  ({func3, func7} == 10'b0)? 3'b000 : 
                                  ({func3, func7} == 10'b0000100000)? 3'b001:
                                  (func3 == 3'b111) ? 3'b010:
                                  (func3 == 3'b110) ? 3'b011:
                                  (func3 == 3'b010) ? 3'b100: 3'b0;
                                 
            2'b11 : ALUControl = (func3 == 3'b000) ? 3'b000:
                                 (func3 == 3'b100) ? 3'b101:
                                 (func3 == 3'b110) ? 3'b011:
                                 (func3 == 3'b010) ? 3'b100: 3'b0;         
            default : ALUControl = 3'b000;
        endcase     
    end


    always @(func3, Jal, Jalr, branch, zero, lt) begin
        
        PCSrc = 2'b0;
        if(Jal) PCSrc = 2'b01;
        else if(Jalr) PCSrc = 2'b10;
        else if(branch) begin
            case (func3)
                3'b000: if(branch & zero) PCSrc = 2'b01;
                3'b001: if(branch & ~zero) PCSrc = 2'b01;
                3'b101: if(branch & ~lt)  PCSrc = 2'b01;
                3'b100: if(branch & lt)  PCSrc = 2'b01;
                default: PCSrc = 2'b0;
            endcase
        end
        else PCSrc = 2'b0;

    end
endmodule
