`timescale 1ns / 1ps

// ! histogram analysis, estimate next target frec
// ! report utilization
// ! summary of implem info, wns, slack, delay
// ! implemented design device slices

// ripple-carry adder will be the reference
`define MULT_REF
// `define MULT_BOOTH

module top_mults
#(
    parameter                           NB_DATA     = 6
)(
    output  logic   [NB_DATA*2  -1:0]   o_mult          ,
    input   logic   [NB_DATA    -1:0]   i_sampleA       ,
    input   logic   [NB_DATA    -1:0]   i_sampleB       ,
    input   logic                       clock           
);
    // LOCALPARAM/VARIABLES

    // SUBMODULES INSTANCES
    `ifdef MULT_REF
        mult
        mult_inst
        (
            .a      ( i_sampleA ),
            .b      ( i_sampleB ),
            .prod   ( o_mult    ),
            .clock  ( clock     )
        );
    `else
        boothMult
        boothMult_inst
        (
            .i_multiplier   ( i_sampleA ),
            .i_multiplicand ( i_sampleB ),
            .o_product      ( o_mult    ),
            .clock          ( clock     )
        );
    `endif

    // OUTPUT ASSIGNATION

endmodule
