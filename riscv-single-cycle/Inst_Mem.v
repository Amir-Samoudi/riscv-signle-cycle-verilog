module Inst_Mem(input [31:0] adr_Bus, output [31:0] RD);
 
  
    reg [7:0] InstMem[0:255];

    initial begin
        $readmemb( "Inst_Mem.txt" ,InstMem ,0 ,255 );  
    end

    assign RD = {InstMem[adr_Bus+3], InstMem[adr_Bus + 2], InstMem[adr_Bus+1], InstMem[adr_Bus]};

endmodule
