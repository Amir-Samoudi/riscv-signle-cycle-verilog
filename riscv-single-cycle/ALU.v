module ALU (input [31:0] ScrA , ScrB , input [2:0] ALUCotrol , output reg [31:0] ALUResult , output Zero , lt);

always @(ScrA , ScrB , ALUCotrol) begin
    
    {ALUResult} = 32'b0;
    case (ALUCotrol)
        3'b000 : ALUResult = ScrA + ScrB;
        3'b001 : ALUResult = ScrA - ScrB;
        3'b010 : ALUResult = ScrA & ScrB;
        3'b011 : ALUResult = ScrA | ScrB;
        3'b100 : ALUResult = (ScrA < ScrB) ? 32'h00000001 : 32'b0;
        3'b101 : ALUResult = ScrA ^ ScrB;
        default: ALUResult = 32'b0;
    endcase

end

assign lt = ($signed(ScrA) < $signed(ScrB)) ? 1'b1 : 1'b0 ;  //signed comparator
assign Zero = (ALUResult == 32'b0) ? 1'b1 : 1'b0 ;

endmodule //ALU
