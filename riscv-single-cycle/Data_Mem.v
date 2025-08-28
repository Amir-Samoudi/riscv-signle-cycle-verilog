module Data_Mem(input clk, rst, Memwrite , input [31:0] adr_A , WriteData , output [31:0] RD);
 
  
  reg [31:0] memData[0:63];

  integer i;

  initial begin
      $readmemb( "Data_Mem.txt" ,memData,0 ,63 );
  end

  always @(posedge clk, posedge rst) //Sync write
    begin
      if(rst == 1'b1)
        begin
          for(i = 0; i < 64; i = i+1)
            memData[i] = 32'b0; // initialize to zero
            $readmemb( "Data_Mem.txt" ,memData,0 ,63 );//initialize memory
        end
        else begin
          if(Memwrite == 1'b1)
            begin
              memData[adr_A] <= WriteData;
              $writememb("Data_Mem.txt",memData,0 ,31);
            end
        end
    end

  
  assign  RD = memData[adr_A];

endmodule
