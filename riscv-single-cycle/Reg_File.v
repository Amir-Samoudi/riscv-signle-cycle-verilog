
module Reg_File(input clk, rst, Regwrite, input [4:0] adr_A1, adr_A2, adr_A3, input [31:0] write_data, output [31:0] RD1, RD2);
 
  
  reg [31:0] memData[0:31];

  integer i;

  always @(posedge clk, posedge rst) //Sync write
    begin
      if(rst == 1'b1)
        begin
          for(i = 0; i < 32; i = i+1)
            memData[i] <= 32'b0; // initialize to zero
        end
        else begin
          if(Regwrite == 1'b1)
            if(adr_A3 != 5'b0)  
                memData[adr_A3] <= write_data;
        end
          
    end

  always @(*) begin
    memData[0] <= 32'b0;
   end

  //Async Read
  assign RD1 = memData[adr_A1];
  assign RD2 = memData[adr_A2];



endmodule
