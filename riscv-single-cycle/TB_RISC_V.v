`timescale 1ns/1ns
module TB_RISC_V ();
    
    reg clk = 0 ,rst = 0;

    RISC_V UUT(clk, rst);

    always #5 clk = ~clk;

    initial begin
        #10 rst = 1;
        #10 rst = 0;
        #1000 $stop;
    end

endmodule
