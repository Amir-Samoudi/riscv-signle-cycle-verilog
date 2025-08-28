module MUX_4 (input [31:0]In0, In1, In2, In3,  input [1:0] control, output [31:0] Out);

    assign Out =(control == 2'b00) ? In0:
                (control == 2'b01) ? In1:
                (control == 2'b10) ? In2:
                In3;
    
endmodule
