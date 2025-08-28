module MUX_2 (input [31:0]In0, In1, input control, output [31:0] Out);

    assign Out = control ? In1 : In0;

endmodule
