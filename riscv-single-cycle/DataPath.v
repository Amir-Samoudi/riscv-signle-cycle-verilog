module DataPath(input clk, rst, input [1:0] PCSrc, input [1:0] ResultSrc, input MemWrite,input[2:0] ALUControl,
                   input ALUSrc, input [2:0] ImmSrc, input RegWrite, output zero , lt,
                    output [6:0] op, output [2:0] func3, output [6:0] func7);


    wire [31:0] Adr_Ins,Ins_out;
    Inst_Mem Instruction_Memory(Adr_Ins , Ins_out);



    wire [4:0] adr_A1 , adr_A2 , adr_A3;
    wire [31:0] Result_bus , Reg_out1 , Reg_out2;
    assign adr_A1 = Ins_out[19:15];
    assign adr_A2 = Ins_out[24:20];
    assign adr_A3 = Ins_out[11:7];      
    Reg_File Register_File(clk , rst , RegWrite , adr_A1 , adr_A2 , adr_A3 , Result_bus , Reg_out1 , Reg_out2);



    wire [24:0] adr_Extend;
    wire [31:0] Extend_out;
    assign adr_Extend = Ins_out[31:7];
    Imm_Extend Extend(adr_Extend , ImmSrc , Extend_out);



    wire [31:0] ALU_in; 
    MUX_2 ALU_mux(Reg_out2 , Extend_out , ALUSrc , ALU_in);



    wire [31:0] ALU_out;
    ALU ALU_opration(Reg_out1 , ALU_in , ALUControl , ALU_out , zero , lt);


    wire [31:0] Mem_out;
    Data_Mem Data_Memory(clk , rst , MemWrite , ALU_out , Reg_out2 , Mem_out);



    wire [31:0] Next_pc;
    wire [31:0] const_4;
    assign const_4 = 32'h00000004;
    Adder Address_plus4 (Adr_Ins , const_4 , Next_pc);


    MUX_4 Result_mux(ALU_out , Mem_out , Next_pc , Extend_out , ResultSrc , Result_bus);



    wire [31:0] ImmAdd_Pc;
    Adder Address_plusImm(Adr_Ins , Extend_out , ImmAdd_Pc);



    wire [31:0] Adr_pc;
    PC pc_register(Adr_pc , clk , rst , Adr_Ins);


    MUX_4 Pc_mux(Next_pc , ImmAdd_Pc , ALU_out , , PCSrc , Adr_pc);

    assign func3 = Ins_out[14:12];
    assign func7 = Ins_out[31:25];
    assign op = Ins_out[6:0];
endmodule


