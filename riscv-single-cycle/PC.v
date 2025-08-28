module PC(input [31:0] pi, input clk, rst, output reg [31:0] po);
    always @(posedge clk, posedge rst) begin
        if (rst)
            po <= 32'b0;
        else
            po <= pi;
    end

endmodule


