// CH_ID.v
`timescale 1ns / 1ps

module CH_ID #(
    parameter ID = 1
)(
    input  [31:0] DATA_I,
    output [35:0] ID_DATA_O 
);
    localparam [3:0] CH_PREFIX = ID;
    assign ID_DATA_O = {CH_PREFIX, DATA_I};
endmodule

