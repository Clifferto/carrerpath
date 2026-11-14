`timescale 1ns / 1ps

// TODO MISMO TOP, TB, ENTORNOS SYNTH-IMP PARA MULS Y FIRS
// ! histogram analysis, estimate next target frec
// ! report utilization
// ! summary of implem info, wns, slack, delay
// ! implemented design device slices

// ripple-carry adder will be the reference
// `define ADDER_RCA
// `define ADDER_BCLA
`define ADDER_HCSA

module top_adders
#(
    parameter                       W           = 16
)(
    output  logic   [W+1    -1:0]   o_sum               ,
    input   logic   [W      -1:0]   i_sampleA           ,
    input   logic   [W      -1:0]   i_sampleB           ,
    input   logic                   i_carry             ,
    input   logic                   clock               
);
    // LOCALPARAM/VARIABLES

    // SUBMODULES INSTANCES
    `ifdef ADDER_RCA
        rca # (
            .W      ( W             )
        )
        rca_inst (
            .clk    ( clock         ),
            .a      ( i_sampleA     ),
            .b      ( i_sampleB     ),
            .cin    ( i_carry       ),
            .s_r    ( o_sum[15:0]   ),
            .cout_r ( o_sum[16]     )
        );
    `elsif ADDER_BCLA
        bcla # (
            .N          ( W             )
        )
        bcla_inst (
            .a          ( i_sampleA     ),
            .b          ( i_sampleB     ),
            .c_in       ( i_carry       ),
            .clk        ( clock         ),
            .sum_r      ( o_sum[15:0]   ),
            .c_out_r    ( o_sum[16]     )
        );
    `else
        hierarchicalcsa
        hierarchicalcsa_inst
        (
            .a          (i_sampleA      ),
            .b          (i_sampleB      ),
            .cin        (i_carry        ),
            .clk        (clock          ),
            .c_out_r    (o_sum[16]      ),
            .sum_r      (o_sum[15:0]    )
        );
    `endif

    // OUTPUT ASSIGNATION

endmodule
