module Imm_Extend (input [24:0] imm, input [2:0] Immsrc, output reg [31:0] ImmExt);
    
    always @(imm, Immsrc) begin
        ImmExt = 32'b0;
        case (Immsrc)
            3'b000 : ImmExt <= {{20{imm[24]}}, imm[24:13]}; // I_Type
            3'b001 : ImmExt <= {{20{imm[24]}}, imm[24:19],imm[4:0]}; // S_Type
            3'b010 : ImmExt <= {{20{imm[24]}}, imm[0], imm[23:18], imm[4:1], 1'b0};  // B_Type
            3'b011 : ImmExt <= {imm[24:5], 12'b0};  // U_Type
            3'b100 : ImmExt <= {{11{imm[24]}}, imm[24], imm[12:5], imm[13], imm[23:14], 1'b0}; // J_Type
            default: ImmExt <= 32'b0;
        endcase
    end

endmodule
