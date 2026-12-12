`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7


module fifo_apb_bridge(
       INFRAME_FIFO1_0_Q,
       CoreAPB3_0_APBmslave2_PRDATA,
       CoreAPB3_0_APBmslave0_PADDR_0,
       CoreAPB3_0_APBmslave0_PADDR,
       CoreAPB3_0_APBmslave0_PADDR_1_0,
       COREABC_0_APB3Initiator_PADDR,
       fifo_apb_bridge_0_FIFO_RE,
       INFRAME_FIFO1_0_EMPTY,
       CoreAPB3_0_APBmslave0_PENABLE,
       N_58,
       CoreAPB3_0_APBmslave0_PWRITE
    );
input  [35:0] INFRAME_FIFO1_0_Q;
output [7:0] CoreAPB3_0_APBmslave2_PRDATA;
input  [4:2] CoreAPB3_0_APBmslave0_PADDR_0;
input  [4:3] CoreAPB3_0_APBmslave0_PADDR;
input  CoreAPB3_0_APBmslave0_PADDR_1_0;
input  [9:8] COREABC_0_APB3Initiator_PADDR;
output fifo_apb_bridge_0_FIFO_RE;
input  INFRAME_FIFO1_0_EMPTY;
input  CoreAPB3_0_APBmslave0_PENABLE;
input  N_58;
input  CoreAPB3_0_APBmslave0_PWRITE;

    wire m5_6_net_1, m5_2_net_1, m5_3_net_1, N_7_0, N_8_0, N_9_0, 
        N_10_0, N_66_0, N_22_0, N_23_0, N_24_0, N_25_0, N_75, N_47_0, 
        N_63_0, N_48_0, N_49_0, N_50_0, N_87_0, N_92_mux, N_39_0, 
        N_40_0, N_92_0, N_84_0, N_60_0, N_43_0, N_91_mux, N_33_0, 
        N_34_0, N_91_0, N_81_0, N_57, N_37_0, N_90_mux, N_27_0, N_28_0, 
        N_90_0, N_78, N_54_0, N_31_0, N_69_0, N_14_0, N_15_0, N_12_0, 
        N_13_0, N_72, N_19_0, N_20_0, N_17_0, N_18_0, GND, VCC;
    
    MX2A m50 (.A(N_49_0), .B(N_50_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[3]), .Y(
        CoreAPB3_0_APBmslave2_PRDATA[0]));
    NOR2 m30 (.A(N_78), .B(CoreAPB3_0_APBmslave0_PADDR[4]), .Y(N_31_0));
    MX2C m53 (.A(INFRAME_FIFO1_0_Q[27]), .B(INFRAME_FIFO1_0_Q[35]), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_54_0));
    NOR2B m41_e (.A(INFRAME_FIFO1_0_Q[1]), .B(
        CoreAPB3_0_APBmslave0_PADDR_1_0), .Y(N_92_0));
    NOR2A m33 (.A(CoreAPB3_0_APBmslave0_PADDR[4]), .B(
        INFRAME_FIFO1_0_Q[34]), .Y(N_34_0));
    MX2C m77 (.A(INFRAME_FIFO1_0_Q[11]), .B(INFRAME_FIFO1_0_Q[19]), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_78));
    NOR2 m42 (.A(N_84_0), .B(CoreAPB3_0_APBmslave0_PADDR[4]), .Y(
        N_43_0));
    NOR2B m16 (.A(INFRAME_FIFO1_0_Q[29]), .B(
        CoreAPB3_0_APBmslave0_PADDR_0[4]), .Y(N_17_0));
    MX2C m68 (.A(INFRAME_FIFO1_0_Q[14]), .B(INFRAME_FIFO1_0_Q[22]), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_69_0));
    MX2C m59 (.A(INFRAME_FIFO1_0_Q[25]), .B(INFRAME_FIFO1_0_Q[33]), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_60_0));
    NOR2A m39 (.A(CoreAPB3_0_APBmslave0_PADDR[4]), .B(
        INFRAME_FIFO1_0_Q[33]), .Y(N_40_0));
    MX2 m15 (.A(N_14_0), .B(N_15_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[3]), .Y(
        CoreAPB3_0_APBmslave2_PRDATA[6]));
    MX2 m10 (.A(N_9_0), .B(N_10_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[3]), .Y(
        CoreAPB3_0_APBmslave2_PRDATA[7]));
    MX2 m13 (.A(N_12_0), .B(N_13_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_14_0));
    NOR2B m29_e (.A(INFRAME_FIFO1_0_Q[3]), .B(
        CoreAPB3_0_APBmslave0_PADDR_1_0), .Y(N_90_0));
    MX2 m46 (.A(INFRAME_FIFO1_0_EMPTY), .B(N_63_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[4]), .Y(N_47_0));
    MX2A m37 (.A(N_91_mux), .B(N_37_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[3]), .Y(
        CoreAPB3_0_APBmslave2_PRDATA[2]));
    VCC VCC_i (.Y(VCC));
    NOR3B m5_6 (.A(m5_2_net_1), .B(CoreAPB3_0_APBmslave0_PWRITE), .C(
        CoreAPB3_0_APBmslave0_PADDR_0[4]), .Y(m5_6_net_1));
    NOR2 m19 (.A(N_72), .B(CoreAPB3_0_APBmslave0_PADDR_0[4]), .Y(
        N_20_0));
    NOR2B m21 (.A(INFRAME_FIFO1_0_Q[28]), .B(
        CoreAPB3_0_APBmslave0_PADDR_0[4]), .Y(N_22_0));
    MX2A m43 (.A(N_92_mux), .B(N_43_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[3]), .Y(
        CoreAPB3_0_APBmslave2_PRDATA[1]));
    NOR2A m17 (.A(INFRAME_FIFO1_0_Q[5]), .B(
        CoreAPB3_0_APBmslave0_PADDR_0[4]), .Y(N_18_0));
    NOR2 m9 (.A(N_66_0), .B(CoreAPB3_0_APBmslave0_PADDR[4]), .Y(N_10_0)
        );
    NOR2 m49 (.A(N_87_0), .B(CoreAPB3_0_APBmslave0_PADDR[4]), .Y(
        N_50_0));
    NOR2A m38 (.A(CoreAPB3_0_APBmslave0_PADDR[4]), .B(N_60_0), .Y(
        N_39_0));
    NOR2A m22 (.A(INFRAME_FIFO1_0_Q[4]), .B(
        CoreAPB3_0_APBmslave0_PADDR_0[4]), .Y(N_23_0));
    MX2 m8 (.A(N_7_0), .B(N_8_0), .S(CoreAPB3_0_APBmslave0_PADDR_1_0), 
        .Y(N_9_0));
    NOR2 m24 (.A(N_75), .B(CoreAPB3_0_APBmslave0_PADDR_0[4]), .Y(
        N_25_0));
    MX2C m86 (.A(INFRAME_FIFO1_0_Q[8]), .B(INFRAME_FIFO1_0_Q[16]), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_87_0));
    MX2A m47 (.A(INFRAME_FIFO1_0_Q[0]), .B(N_63_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[4]), .Y(N_48_0));
    MX2 m18 (.A(N_17_0), .B(N_18_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_19_0));
    MX2C m80 (.A(INFRAME_FIFO1_0_Q[10]), .B(INFRAME_FIFO1_0_Q[18]), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_81_0));
    NOR2A m26 (.A(CoreAPB3_0_APBmslave0_PADDR[4]), .B(N_54_0), .Y(
        N_27_0));
    MX2C m83 (.A(INFRAME_FIFO1_0_Q[9]), .B(INFRAME_FIFO1_0_Q[17]), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_84_0));
    MX2 m25 (.A(N_24_0), .B(N_25_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[3]), .Y(
        CoreAPB3_0_APBmslave2_PRDATA[4]));
    MX2 m20 (.A(N_19_0), .B(N_20_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[3]), .Y(
        CoreAPB3_0_APBmslave2_PRDATA[5]));
    GND GND_i (.Y(GND));
    MX2 m23 (.A(N_22_0), .B(N_23_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_24_0));
    MX2C m62 (.A(INFRAME_FIFO1_0_Q[24]), .B(INFRAME_FIFO1_0_Q[32]), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_63_0));
    MX2 m48 (.A(N_47_0), .B(N_48_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_49_0));
    MX2C m71 (.A(INFRAME_FIFO1_0_Q[13]), .B(INFRAME_FIFO1_0_Q[21]), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_72));
    MX2A m29 (.A(N_27_0), .B(N_28_0), .S(N_90_0), .Y(N_90_mux));
    NOR3B m5_3 (.A(N_58), .B(COREABC_0_APB3Initiator_PADDR[9]), .C(
        CoreAPB3_0_APBmslave0_PADDR[3]), .Y(m5_3_net_1));
    NOR2B m6 (.A(INFRAME_FIFO1_0_Q[31]), .B(
        CoreAPB3_0_APBmslave0_PADDR[4]), .Y(N_7_0));
    MX2C m74 (.A(INFRAME_FIFO1_0_Q[12]), .B(INFRAME_FIFO1_0_Q[20]), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_75));
    NOR2A m27 (.A(CoreAPB3_0_APBmslave0_PADDR[4]), .B(
        INFRAME_FIFO1_0_Q[35]), .Y(N_28_0));
    MX2C m65 (.A(INFRAME_FIFO1_0_Q[15]), .B(INFRAME_FIFO1_0_Q[23]), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_66_0));
    NOR3A m5_2 (.A(CoreAPB3_0_APBmslave0_PENABLE), .B(
        INFRAME_FIFO1_0_EMPTY), .C(COREABC_0_APB3Initiator_PADDR[8]), 
        .Y(m5_2_net_1));
    MX2A m31 (.A(N_90_mux), .B(N_31_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[3]), .Y(
        CoreAPB3_0_APBmslave2_PRDATA[3]));
    NOR2A m7 (.A(INFRAME_FIFO1_0_Q[7]), .B(
        CoreAPB3_0_APBmslave0_PADDR[4]), .Y(N_8_0));
    NOR2B m35_e (.A(INFRAME_FIFO1_0_Q[2]), .B(
        CoreAPB3_0_APBmslave0_PADDR_1_0), .Y(N_91_0));
    NOR2A m32 (.A(CoreAPB3_0_APBmslave0_PADDR[4]), .B(N_57), .Y(N_33_0)
        );
    NOR2B m11 (.A(INFRAME_FIFO1_0_Q[30]), .B(
        CoreAPB3_0_APBmslave0_PADDR_0[4]), .Y(N_12_0));
    NOR3B m5 (.A(m5_3_net_1), .B(m5_6_net_1), .C(
        CoreAPB3_0_APBmslave0_PADDR_1_0), .Y(fifo_apb_bridge_0_FIFO_RE)
        );
    NOR2A m12 (.A(INFRAME_FIFO1_0_Q[6]), .B(
        CoreAPB3_0_APBmslave0_PADDR_0[4]), .Y(N_13_0));
    MX2C m56 (.A(INFRAME_FIFO1_0_Q[26]), .B(INFRAME_FIFO1_0_Q[34]), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_57));
    NOR2 m36 (.A(N_81_0), .B(CoreAPB3_0_APBmslave0_PADDR[4]), .Y(
        N_37_0));
    MX2A m41 (.A(N_39_0), .B(N_40_0), .S(N_92_0), .Y(N_92_mux));
    NOR2 m14 (.A(N_69_0), .B(CoreAPB3_0_APBmslave0_PADDR_0[4]), .Y(
        N_15_0));
    MX2A m35 (.A(N_33_0), .B(N_34_0), .S(N_91_0), .Y(N_91_mux));
    
endmodule


module COREAPB3_MUXPTOB3(
       CoreAPB3_0_APBmslave1_PRDATA,
       CoreAPB3_0_APBmslave0_PRDATA,
       PRDATA_0_iv_i_0,
       COREABC_0_APB3Initiator_PADDR,
       CoreAPB3_0_APBmslave2_PRDATA,
       N_13,
       N_7,
       N_19,
       N_17,
       N_15,
       N_9,
       N_57,
       N_11,
       COREABC_0_APB3Initiator_PSELx
    );
input  [7:0] CoreAPB3_0_APBmslave1_PRDATA;
input  [7:0] CoreAPB3_0_APBmslave0_PRDATA;
output PRDATA_0_iv_i_0;
input  [11:8] COREABC_0_APB3Initiator_PADDR;
input  [7:0] CoreAPB3_0_APBmslave2_PRDATA;
output N_13;
output N_7;
output N_19;
output N_17;
output N_15;
output N_9;
input  N_57;
output N_11;
input  COREABC_0_APB3Initiator_PSELx;

    wire \PRDATA_0_iv_i_1[0]_net_1 , \PRDATA_0_iv_i_0[0]_net_1 , N_54, 
        N_40, \PRDATA_0_iv_i_1[7]_net_1 , \PRDATA_0_iv_i_0[7]_net_1 , 
        \PRDATA_0_iv_i_1[2]_net_1 , \PRDATA_0_iv_i_0[2]_net_1 , 
        \PRDATA_0_iv_i_1[4]_net_1 , \PRDATA_0_iv_i_0[4]_net_1 , 
        \PRDATA_0_iv_i_1[6]_net_1 , \PRDATA_0_iv_i_0[6]_net_1 , 
        \PRDATA_0_iv_i_1[5]_net_1 , \PRDATA_0_iv_i_0[5]_net_1 , 
        \PRDATA_0_iv_i_1[3]_net_1 , \PRDATA_0_iv_i_0[3]_net_1 , 
        \PRDATA_0_iv_i_1[1]_net_1 , \PRDATA_0_iv_i_0[1]_net_1 , 
        \PRDATA_0_iv_i_o5_0[7]_net_1 , N_56, GND, VCC;
    
    AO1A \PRDATA_0_iv_i_0[7]  (.A(CoreAPB3_0_APBmslave1_PRDATA[7]), .B(
        COREABC_0_APB3Initiator_PADDR[8]), .C(N_40), .Y(
        \PRDATA_0_iv_i_0[7]_net_1 ));
    AO1A \PRDATA_0_iv_i_0[1]  (.A(CoreAPB3_0_APBmslave1_PRDATA[1]), .B(
        COREABC_0_APB3Initiator_PADDR[8]), .C(N_40), .Y(
        \PRDATA_0_iv_i_0[1]_net_1 ));
    OR2 \PRDATA_0_iv_i_0[0]  (.A(N_54), .B(N_40), .Y(
        \PRDATA_0_iv_i_0[0]_net_1 ));
    OA1C \PRDATA_0_iv_i[3]  (.A(N_57), .B(
        CoreAPB3_0_APBmslave0_PRDATA[3]), .C(
        \PRDATA_0_iv_i_1[3]_net_1 ), .Y(N_15));
    AO1A \PRDATA_0_iv_i_1[5]  (.A(CoreAPB3_0_APBmslave2_PRDATA[5]), .B(
        COREABC_0_APB3Initiator_PADDR[9]), .C(
        \PRDATA_0_iv_i_0[5]_net_1 ), .Y(\PRDATA_0_iv_i_1[5]_net_1 ));
    AO1A \PRDATA_0_iv_i_0[5]  (.A(CoreAPB3_0_APBmslave1_PRDATA[5]), .B(
        COREABC_0_APB3Initiator_PADDR[8]), .C(N_40), .Y(
        \PRDATA_0_iv_i_0[5]_net_1 ));
    OA1C \PRDATA_0_iv_i[2]  (.A(N_57), .B(
        CoreAPB3_0_APBmslave0_PRDATA[2]), .C(
        \PRDATA_0_iv_i_1[2]_net_1 ), .Y(N_17));
    VCC VCC_i (.Y(VCC));
    AO1A \PRDATA_0_iv_i_0[2]  (.A(CoreAPB3_0_APBmslave1_PRDATA[2]), .B(
        COREABC_0_APB3Initiator_PADDR[8]), .C(N_40), .Y(
        \PRDATA_0_iv_i_0[2]_net_1 ));
    OA1C \PRDATA_0_iv_i[1]  (.A(N_57), .B(
        CoreAPB3_0_APBmslave0_PRDATA[1]), .C(
        \PRDATA_0_iv_i_1[1]_net_1 ), .Y(N_19));
    AO1A \PRDATA_0_iv_i_1[3]  (.A(CoreAPB3_0_APBmslave2_PRDATA[3]), .B(
        COREABC_0_APB3Initiator_PADDR[9]), .C(
        \PRDATA_0_iv_i_0[3]_net_1 ), .Y(\PRDATA_0_iv_i_1[3]_net_1 ));
    AO1A \PRDATA_0_iv_i_0[3]  (.A(CoreAPB3_0_APBmslave1_PRDATA[3]), .B(
        COREABC_0_APB3Initiator_PADDR[8]), .C(N_40), .Y(
        \PRDATA_0_iv_i_0[3]_net_1 ));
    OA1C \PRDATA_0_iv_i[5]  (.A(N_57), .B(
        CoreAPB3_0_APBmslave0_PRDATA[5]), .C(
        \PRDATA_0_iv_i_1[5]_net_1 ), .Y(N_11));
    NOR2A \PRDATA_0_iv_i_a5_0[0]  (.A(COREABC_0_APB3Initiator_PADDR[8])
        , .B(CoreAPB3_0_APBmslave1_PRDATA[0]), .Y(N_54));
    AO1A \PRDATA_0_iv_i_1[4]  (.A(CoreAPB3_0_APBmslave2_PRDATA[4]), .B(
        COREABC_0_APB3Initiator_PADDR[9]), .C(
        \PRDATA_0_iv_i_0[4]_net_1 ), .Y(\PRDATA_0_iv_i_1[4]_net_1 ));
    AO1A \PRDATA_0_iv_i_0[4]  (.A(CoreAPB3_0_APBmslave1_PRDATA[4]), .B(
        COREABC_0_APB3Initiator_PADDR[8]), .C(N_40), .Y(
        \PRDATA_0_iv_i_0[4]_net_1 ));
    OA1C \PRDATA_0_iv_i[7]  (.A(N_57), .B(
        CoreAPB3_0_APBmslave0_PRDATA[7]), .C(
        \PRDATA_0_iv_i_1[7]_net_1 ), .Y(N_7));
    GND GND_i (.Y(GND));
    AO1A \PRDATA_0_iv_i_1[6]  (.A(CoreAPB3_0_APBmslave2_PRDATA[6]), .B(
        COREABC_0_APB3Initiator_PADDR[9]), .C(
        \PRDATA_0_iv_i_0[6]_net_1 ), .Y(\PRDATA_0_iv_i_1[6]_net_1 ));
    OR3A \PRDATA_0_iv_i_o5_0[7]  (.A(COREABC_0_APB3Initiator_PSELx), 
        .B(COREABC_0_APB3Initiator_PADDR[10]), .C(
        COREABC_0_APB3Initiator_PADDR[11]), .Y(
        \PRDATA_0_iv_i_o5_0[7]_net_1 ));
    NOR2B \PRDATA_0_iv_i_a2[7]  (.A(COREABC_0_APB3Initiator_PADDR[9]), 
        .B(COREABC_0_APB3Initiator_PADDR[8]), .Y(N_56));
    OR2 \PRDATA_0_iv_i_o5[7]  (.A(\PRDATA_0_iv_i_o5_0[7]_net_1 ), .B(
        N_56), .Y(N_40));
    AO1A \PRDATA_0_iv_i_1[2]  (.A(CoreAPB3_0_APBmslave2_PRDATA[2]), .B(
        COREABC_0_APB3Initiator_PADDR[9]), .C(
        \PRDATA_0_iv_i_0[2]_net_1 ), .Y(\PRDATA_0_iv_i_1[2]_net_1 ));
    AO1A \PRDATA_0_iv_i_1[1]  (.A(CoreAPB3_0_APBmslave2_PRDATA[1]), .B(
        COREABC_0_APB3Initiator_PADDR[9]), .C(
        \PRDATA_0_iv_i_0[1]_net_1 ), .Y(\PRDATA_0_iv_i_1[1]_net_1 ));
    AO1A \PRDATA_0_iv_i_0[6]  (.A(CoreAPB3_0_APBmslave1_PRDATA[6]), .B(
        COREABC_0_APB3Initiator_PADDR[8]), .C(N_40), .Y(
        \PRDATA_0_iv_i_0[6]_net_1 ));
    OA1C \PRDATA_0_iv_i[4]  (.A(N_57), .B(
        CoreAPB3_0_APBmslave0_PRDATA[4]), .C(
        \PRDATA_0_iv_i_1[4]_net_1 ), .Y(N_13));
    AO1A \PRDATA_0_iv_i_1[0]  (.A(CoreAPB3_0_APBmslave2_PRDATA[0]), .B(
        COREABC_0_APB3Initiator_PADDR[9]), .C(
        \PRDATA_0_iv_i_0[0]_net_1 ), .Y(\PRDATA_0_iv_i_1[0]_net_1 ));
    AO1A \PRDATA_0_iv_i_1[7]  (.A(CoreAPB3_0_APBmslave2_PRDATA[7]), .B(
        COREABC_0_APB3Initiator_PADDR[9]), .C(
        \PRDATA_0_iv_i_0[7]_net_1 ), .Y(\PRDATA_0_iv_i_1[7]_net_1 ));
    OA1C \PRDATA_0_iv_i[6]  (.A(N_57), .B(
        CoreAPB3_0_APBmslave0_PRDATA[6]), .C(
        \PRDATA_0_iv_i_1[6]_net_1 ), .Y(N_9));
    OA1C \PRDATA_0_iv_i[0]  (.A(N_57), .B(
        CoreAPB3_0_APBmslave0_PRDATA[0]), .C(
        \PRDATA_0_iv_i_1[0]_net_1 ), .Y(PRDATA_0_iv_i_0));
    
endmodule


module CoreAPB3_Z3(
       CoreAPB3_0_APBmslave2_PRDATA,
       PRDATA_0_iv_i_0,
       CoreAPB3_0_APBmslave0_PRDATA,
       CoreAPB3_0_APBmslave1_PRDATA,
       COREABC_0_APB3Initiator_PADDR,
       N_11,
       N_9,
       N_15,
       N_17,
       N_19,
       N_7,
       N_13,
       COREABC_0_APB3Initiator_PSELx,
       N_57,
       N_58,
       CoreAPB3_0_APBmslave1_PSELx
    );
input  [7:0] CoreAPB3_0_APBmslave2_PRDATA;
output PRDATA_0_iv_i_0;
input  [7:0] CoreAPB3_0_APBmslave0_PRDATA;
input  [7:0] CoreAPB3_0_APBmslave1_PRDATA;
input  [11:8] COREABC_0_APB3Initiator_PADDR;
output N_11;
output N_9;
output N_15;
output N_17;
output N_19;
output N_7;
output N_13;
input  COREABC_0_APB3Initiator_PSELx;
output N_57;
output N_58;
output CoreAPB3_0_APBmslave1_PSELx;

    wire GND, VCC;
    
    COREAPB3_MUXPTOB3 u_mux_p_to_b3 (.CoreAPB3_0_APBmslave1_PRDATA({
        CoreAPB3_0_APBmslave1_PRDATA[7], 
        CoreAPB3_0_APBmslave1_PRDATA[6], 
        CoreAPB3_0_APBmslave1_PRDATA[5], 
        CoreAPB3_0_APBmslave1_PRDATA[4], 
        CoreAPB3_0_APBmslave1_PRDATA[3], 
        CoreAPB3_0_APBmslave1_PRDATA[2], 
        CoreAPB3_0_APBmslave1_PRDATA[1], 
        CoreAPB3_0_APBmslave1_PRDATA[0]}), 
        .CoreAPB3_0_APBmslave0_PRDATA({CoreAPB3_0_APBmslave0_PRDATA[7], 
        CoreAPB3_0_APBmslave0_PRDATA[6], 
        CoreAPB3_0_APBmslave0_PRDATA[5], 
        CoreAPB3_0_APBmslave0_PRDATA[4], 
        CoreAPB3_0_APBmslave0_PRDATA[3], 
        CoreAPB3_0_APBmslave0_PRDATA[2], 
        CoreAPB3_0_APBmslave0_PRDATA[1], 
        CoreAPB3_0_APBmslave0_PRDATA[0]}), .PRDATA_0_iv_i_0(
        PRDATA_0_iv_i_0), .COREABC_0_APB3Initiator_PADDR({
        COREABC_0_APB3Initiator_PADDR[11], 
        COREABC_0_APB3Initiator_PADDR[10], 
        COREABC_0_APB3Initiator_PADDR[9], 
        COREABC_0_APB3Initiator_PADDR[8]}), 
        .CoreAPB3_0_APBmslave2_PRDATA({CoreAPB3_0_APBmslave2_PRDATA[7], 
        CoreAPB3_0_APBmslave2_PRDATA[6], 
        CoreAPB3_0_APBmslave2_PRDATA[5], 
        CoreAPB3_0_APBmslave2_PRDATA[4], 
        CoreAPB3_0_APBmslave2_PRDATA[3], 
        CoreAPB3_0_APBmslave2_PRDATA[2], 
        CoreAPB3_0_APBmslave2_PRDATA[1], 
        CoreAPB3_0_APBmslave2_PRDATA[0]}), .N_13(N_13), .N_7(N_7), 
        .N_19(N_19), .N_17(N_17), .N_15(N_15), .N_9(N_9), .N_57(N_57), 
        .N_11(N_11), .COREABC_0_APB3Initiator_PSELx(
        COREABC_0_APB3Initiator_PSELx));
    NOR2 \iPSELS_0_a2[0]  (.A(COREABC_0_APB3Initiator_PADDR[9]), .B(
        COREABC_0_APB3Initiator_PADDR[8]), .Y(N_57));
    VCC VCC_i (.Y(VCC));
    NOR3B \iPSELS_0_a5[1]  (.A(N_58), .B(
        COREABC_0_APB3Initiator_PADDR[8]), .C(
        COREABC_0_APB3Initiator_PADDR[9]), .Y(
        CoreAPB3_0_APBmslave1_PSELx));
    NOR3A \iPSELS_0_a2[2]  (.A(COREABC_0_APB3Initiator_PSELx), .B(
        COREABC_0_APB3Initiator_PADDR[10]), .C(
        COREABC_0_APB3Initiator_PADDR[11]), .Y(N_58));
    GND GND_i (.Y(GND));
    
endmodule


module PLL_clock(
       PLL_clock_0_LOCK,
       PLL_clock_0_GLB,
       CLK_X2_5MHz_c,
       GLA
    );
output PLL_clock_0_LOCK;
output PLL_clock_0_GLB;
input  CLK_X2_5MHz_c;
output GLA;

    wire CLKAP, Core_GLC, Core_YB, Core_YC, PLL_clock_GND, 
        PLL_clock_VCC;
    
    PLL #( .VCOFREQUENCY(50.000000) )  Core (.CLKA(CLKAP), .EXTFB(
        PLL_clock_GND), .POWERDOWN(PLL_clock_VCC), .GLA(GLA), .LOCK(
        PLL_clock_0_LOCK), .GLB(PLL_clock_0_GLB), .YB(Core_YB), .GLC(
        Core_GLC), .YC(Core_YC), .OADIV0(PLL_clock_GND), .OADIV1(
        PLL_clock_GND), .OADIV2(PLL_clock_GND), .OADIV3(PLL_clock_GND), 
        .OADIV4(PLL_clock_GND), .OAMUX0(PLL_clock_GND), .OAMUX1(
        PLL_clock_GND), .OAMUX2(PLL_clock_VCC), .DLYGLA0(PLL_clock_GND)
        , .DLYGLA1(PLL_clock_GND), .DLYGLA2(PLL_clock_GND), .DLYGLA3(
        PLL_clock_GND), .DLYGLA4(PLL_clock_GND), .OBDIV0(PLL_clock_GND)
        , .OBDIV1(PLL_clock_GND), .OBDIV2(PLL_clock_GND), .OBDIV3(
        PLL_clock_GND), .OBDIV4(PLL_clock_GND), .OBMUX0(PLL_clock_GND), 
        .OBMUX1(PLL_clock_VCC), .OBMUX2(PLL_clock_GND), .DLYYB0(
        PLL_clock_GND), .DLYYB1(PLL_clock_GND), .DLYYB2(PLL_clock_GND), 
        .DLYYB3(PLL_clock_GND), .DLYYB4(PLL_clock_GND), .DLYGLB0(
        PLL_clock_GND), .DLYGLB1(PLL_clock_GND), .DLYGLB2(
        PLL_clock_GND), .DLYGLB3(PLL_clock_GND), .DLYGLB4(
        PLL_clock_GND), .OCDIV0(PLL_clock_GND), .OCDIV1(PLL_clock_GND), 
        .OCDIV2(PLL_clock_GND), .OCDIV3(PLL_clock_GND), .OCDIV4(
        PLL_clock_GND), .OCMUX0(PLL_clock_GND), .OCMUX1(PLL_clock_GND), 
        .OCMUX2(PLL_clock_GND), .DLYYC0(PLL_clock_GND), .DLYYC1(
        PLL_clock_GND), .DLYYC2(PLL_clock_GND), .DLYYC3(PLL_clock_GND), 
        .DLYYC4(PLL_clock_GND), .DLYGLC0(PLL_clock_GND), .DLYGLC1(
        PLL_clock_GND), .DLYGLC2(PLL_clock_GND), .DLYGLC3(
        PLL_clock_GND), .DLYGLC4(PLL_clock_GND), .FINDIV0(
        PLL_clock_GND), .FINDIV1(PLL_clock_GND), .FINDIV2(
        PLL_clock_GND), .FINDIV3(PLL_clock_GND), .FINDIV4(
        PLL_clock_GND), .FINDIV5(PLL_clock_GND), .FINDIV6(
        PLL_clock_GND), .FBDIV0(PLL_clock_VCC), .FBDIV1(PLL_clock_GND), 
        .FBDIV2(PLL_clock_GND), .FBDIV3(PLL_clock_VCC), .FBDIV4(
        PLL_clock_GND), .FBDIV5(PLL_clock_GND), .FBDIV6(PLL_clock_GND), 
        .FBDLY0(PLL_clock_GND), .FBDLY1(PLL_clock_GND), .FBDLY2(
        PLL_clock_GND), .FBDLY3(PLL_clock_GND), .FBDLY4(PLL_clock_GND), 
        .FBSEL0(PLL_clock_VCC), .FBSEL1(PLL_clock_GND), .XDLYSEL(
        PLL_clock_GND), .VCOSEL0(PLL_clock_VCC), .VCOSEL1(
        PLL_clock_VCC), .VCOSEL2(PLL_clock_GND));
    PLLINT pllint1 (.A(CLK_X2_5MHz_c), .Y(CLKAP));
    VCC VCC_i (.Y(PLL_clock_VCC));
    GND GND_i (.Y(PLL_clock_GND));
    
endmodule


module spi_clockmux(
       SPIMODE,
       SPISCLKO_c,
       clock_rx_mux1
    );
input  SPIMODE;
input  SPISCLKO_c;
output clock_rx_mux1;

    wire GND, VCC;
    
    OR2B clkout (.A(SPISCLKO_c), .B(SPIMODE), .Y(clock_rx_mux1));
    VCC VCC_i (.Y(VCC));
    GND GND_i (.Y(GND));
    
endmodule


module spi_chanctrl_Z4(
       rx_fifo_data_in,
       clk_div_val,
       tx_fifo_data_out,
       cfg_cmdsize,
       cfg_ssel_0,
       SPISS_2_0,
       rx_fifo_first_in,
       rx_cmdsize,
       rx_pktend,
       rx_done_i_0,
       tx_fifo_empty_i,
       SYNC3_stxp_dataerr_i_0,
       SPISCLKO_c,
       GLA,
       cfg_frameurun,
       tx_fifo_read,
       tx_fifo_last_out,
       SPISDI_c,
       cfg_enable,
       tx_done,
       SPISDO_c,
       SPIMODE,
       active,
       master_ssel_out,
       SPISS_c,
       rx_fifo_write,
       tx_fifo_empty,
       SYNC2_stxp_dataerr,
       COREABC_0_PRESETN
    );
output [7:0] rx_fifo_data_in;
input  [7:0] clk_div_val;
input  [7:0] tx_fifo_data_out;
input  [2:0] cfg_cmdsize;
input  cfg_ssel_0;
input  SPISS_2_0;
output rx_fifo_first_in;
output rx_cmdsize;
output rx_pktend;
output rx_done_i_0;
input  tx_fifo_empty_i;
output SYNC3_stxp_dataerr_i_0;
output SPISCLKO_c;
input  GLA;
input  cfg_frameurun;
output tx_fifo_read;
input  tx_fifo_last_out;
input  SPISDI_c;
input  cfg_enable;
output tx_done;
output SPISDO_c;
input  SPIMODE;
output active;
output master_ssel_out;
output SPISS_c;
output rx_fifo_write;
input  tx_fifo_empty;
output SYNC2_stxp_dataerr;
input  COREABC_0_PRESETN;

    wire N_707_0, stx_async_reset_ok_net_1, ssel_rx_q2_net_1, 
        stxs_state_i, stxs_state_net_1, mtx_re_q1_i, mtx_re_q1_net_1, 
        txfifo_davailable_i, txfifo_davailable_net_1, msrxp_alldone_i, 
        msrxp_alldone_net_1, SYNC2_stxp_strobetx_i, 
        SYNC2_stxp_strobetx_net_1, SYNC2_stxp_dataerr_i, 
        mtx_spi_data_out_2_iv_4, \txfifo_dhold_dec[3] , 
        \txfifo_data_m[5] , mtx_spi_data_out_2_iv_3, 
        \txfifo_data_m_1[7] , \txfifo_data_m[4] , 
        mtx_spi_data_out_2_iv_2, \mtx_datahold_m[0] , 
        mtx_spi_data_out_2_iv_0, \txfifo_data_m[6] , 
        \txfifo_dhold_dec[2] , \mtx_datahold[2]_net_1 , 
        \mtx_datahold_m[1] , \txfifo_data_m_0[5] , 
        \mtx_bitsel[2]_net_1 , \mtx_bitsel[0]_net_1 , 
        \mtx_bitsel[1]_net_1 , \txfifo_data_m_0[4] , 
        \txfifo_data_m_0[6] , \txfifo_data_m_2[6] , 
        \txfifo_data_m_3[4] , \mtx_state_ns_0_0_a2_1[5] , N_49, N_94, 
        mtx_bitsel_c1, un1_mtx_alldone_2_sqmuxa_2_i_0, 
        un1_mtx_alldone_2_sqmuxa_2_i_a2_0, N_47, 
        mtx_consecutive_0_sqmuxa_0_a2_1, \mtx_state[3]_net_1 , 
        mtx_lastframe_net_1, un1_mtx_alldone_2_sqmuxa_2_i_a2_0_0, 
        \mtx_state[4]_net_1 , spi_clk_tick_net_1, 
        mtx_bitsellde_0_a2_1_0, \mtx_state_ns_0_i_1[3] , N_73, N_72, 
        N_29, mtx_holdsel_net_1, \mtx_state_ns_i_0_a2_0[1] , 
        \mtx_state[5]_net_1 , \mtx_state_ns_0_i_a2_2[3] , 
        \mtx_state_ns_0_i_a2_0[3] , \mtx_state[2]_net_1 , 
        stxs_checkorun_i_m_0, stxs_checkorun_net_1, stxs_checkorun_m_0, 
        rx_cmdsize_4_1, \msrxp_frames[0]_net_1 , rx_cmdsize_4_0, 
        un1_sresetn_4_i, stxs_datareg_1_sqmuxa_0, stxs_direct_net_1, 
        txfifo_dhold_dec_2_0, \mtx_bitsel[4]_net_1 , 
        spi_clk_nextd4_NE_5, spi_clk_nextd4_2, spi_clk_nextd4_3, 
        spi_clk_nextd4_NE_3, spi_clk_nextd4_NE_4, spi_clk_nextd4_5, 
        spi_clk_nextd4_7, spi_clk_nextd4_NE_1, 
        \spi_clk_count[1]_net_1 , \clk_div_val_reg[1]_net_1 , 
        spi_clk_nextd4_0, \spi_clk_count[4]_net_1 , 
        \clk_div_val_reg[4]_net_1 , spi_clk_nextd4_6, 
        stxs_strobetx_2_sqmuxa_2, stxs_datareg5_3, 
        stxs_strobetx_2_sqmuxa_1, \stxs_bitcnt[1]_net_1 , 
        \stxs_bitcnt[4]_net_1 , \stxs_bitcnt[0]_net_1 , 
        stxs_midbit_2_1, active_0_1, mtx_busy_net_1, mtx_rxbusy_net_1, 
        stxs_datareg5_3_0, stxs_datareg5_2, SYNC1_stxs_txready_i_0, 
        msrxs_strobe_1_sqmuxa_0, mtx_midbit_i_0, stxs_midbit_net_1, 
        stxs_lastbit_3_0, \stxs_bitsel[0]_net_1 , 
        \stxs_bitsel[1]_net_1 , N_68, N_70, N_31, N_43, 
        \txfifo_dhold_dec[0] , mtx_spi_data_out_2, N_76, 
        \mtx_state[1]_net_1 , N_52, \mtx_state_ns[0] , N_77, 
        \mtx_state_RNO[1]_net_1 , N_75, N_74, \mtx_state[0]_net_1 , 
        mtx_consecutive_0_sqmuxa, mtx_bitsel_c3, N_50, N_561_3, N_21, 
        N_95, stxs_lastbit_3, \stxs_bitsel[2]_net_1 , 
        mtx_state_1_sqmuxa_1, mtx_consecutive_net_1, rx_cmdsize_4, 
        rx_cmdsize_2_1, rx_cmdsize_2_2, spi_data_out_iv_0, 
        spi_data_out_iv_0_tz, stxs_txzeros_net_1, 
        \stxs_datareg[7]_net_1 , \txfifo_datadelay[7]_net_1 , 
        mtx_spi_data_out_net_1, spi_clk_count_n3, spi_clk_count_c2, 
        \spi_clk_count[3]_net_1 , spi_clk_count_1_sqmuxa, 
        spi_clk_count_n4, spi_clk_count_c3, spi_clk_count_n5, 
        spi_clk_count_c4, \spi_clk_count[5]_net_1 , spi_clk_count_n6, 
        spi_clk_count_c5, \spi_clk_count[6]_net_1 , spi_clk_count_n7, 
        spi_clk_count_39_0, \spi_clk_count[7]_net_1 , spi_clk_count_n2, 
        \spi_clk_count[2]_net_1 , spi_clk_count_c1, N_698, 
        stxs_bitsel_c1, N_695_i, N_695_tz, N_415, N_693, N_693_tz, 
        stxs_bitcnt_n2, stxs_bitcnt_c1, \stxs_bitcnt[2]_net_1 , 
        stxs_bitcnt_0_sqmuxa, stxs_bitcnt_n3, stxs_bitcnt_c2, 
        \stxs_bitcnt[3]_net_1 , stxs_bitcnt_n4, stxs_bitcnt_125_0, 
        msrxp_pktend5, SYNC3_msrxp_pktsel_net_1, mtx_alldone_net_1, 
        CO1, \msrxp_frames[1]_net_1 , \clk_div_val_reg[5]_net_1 , 
        \clk_div_val_reg[6]_net_1 , \clk_div_val_reg[7]_net_1 , 
        spi_clk_count_n0, \spi_clk_count[0]_net_1 , spi_clk_count_n1, 
        \mtx_datahold[0]_net_1 , un1_msrxp_strobe, \msrxp_frames_4[0] , 
        \msrxp_frames_4[1] , \msrxp_frames_4[2] , 
        \msrxp_frames[2]_net_1 , stxs_state4, cfg_enable_P1_net_1, 
        mtx_fiforead_0_sqmuxa, N_702, \mtx_bitsel[3]_net_1 , N_697, 
        stxs_pktsel_0_sqmuxa, N_696, \msrxs_shiftreg_5[0] , spi_di_mux, 
        msrxs_first5, data_rx_q2_net_1, msrxs_first_2, 
        stxs_first_net_1, mtx_firstrx_net_1, N_708, clock_rx_fe, 
        stxs_pktsel_RNO_net_1, stxs_pktsel_net_1, stxs_bitsele, N_699, 
        stxs_bitcnt_n1, N_383, \txfifo_datadelay[3]_net_1 , 
        \stxs_datareg[3]_net_1 , N_385, \txfifo_datadelay[5]_net_1 , 
        \stxs_datareg[5]_net_1 , \stxs_datareg_10[4] , 
        un1_stxs_datareg_2_sqmuxa, \stxs_datareg_10[6] , 
        un1_stxs_bitsel_1, N_386, \txfifo_datadelay[6]_net_1 , 
        \stxs_datareg[6]_net_1 , \stxs_datareg_10[7] , 
        \stxs_datareg_10[0] , clock_rx_q3_net_1, clock_rx_q2_net_1, 
        un1_stxs_strobetx14_2, N_380, \txfifo_datadelay[0]_net_1 , 
        \stxs_datareg[0]_net_1 , N_381, \txfifo_datadelay[1]_net_1 , 
        \stxs_datareg[1]_net_1 , \stxs_datareg_10[1] , 
        \stxs_datareg_10[2] , stxs_state_RNO_net_1, 
        stxs_datareg_1_sqmuxa_2, msrxs_pktsel, mtx_pktsel_net_1, 
        mtx_re_d, mtx_re_q2_i_0, clock_rx_re, clock_rx_re_slave, 
        \un1_stxs_state4[0] , \stxs_datareg_10[5] , N_384, 
        \stxs_datareg_10[3] , N_382, \txfifo_datadelay[4]_net_1 , 
        \stxs_datareg[4]_net_1 , \txfifo_datadelay[2]_net_1 , 
        \stxs_datareg[2]_net_1 , N_53, N_98, mtx_bitsele, N_79, 
        un1_mtx_bitsel_0_sqmuxa, \txfifo_dhold_dec[1] , 
        mtx_oen_0_sqmuxa, mtx_lastframe_1_sqmuxa, mtx_bitsel_c2, N_430, 
        N_694, stxp_strobe, SYNC3_stxp_strobetx_i_0, msrxp_alldone_4, 
        stxp_lastframe_net_1, msrxp_alldone_0_sqmuxa, stxp_lastframe_5, 
        SYNC2_msrxp_strobe_net_1, SYNC3_msrxp_strobe_net_1, N_61, N_97, 
        un1_sresetn_10, N_82, N_101, mtx_fiforead_net_1, 
        un1_txfifo_read, N_692, N_691, \mtx_datahold[1]_net_1 , N_84, 
        N_38, mtx_lastbit_net_1, stxs_lastbit_net_1, 
        \msrxs_shiftreg_5[1] , \msrxs_shiftreg[0]_net_1 , 
        \msrxs_shiftreg_5[2] , \msrxs_shiftreg[1]_net_1 , 
        \msrxs_shiftreg_5[3] , \msrxs_shiftreg[2]_net_1 , 
        \msrxs_shiftreg_5[4] , \msrxs_shiftreg[3]_net_1 , 
        \msrxs_shiftreg_5[5] , \msrxs_shiftreg[4]_net_1 , 
        \msrxs_shiftreg_5[6] , \msrxs_shiftreg[5]_net_1 , 
        msrxs_datain_0_sqmuxa_1, un1_msrxs_datain_1_sqmuxa_1, 
        stxs_strobetx5, stxs_dataerr_net_1, stxs_checkorun_0_sqmuxa, 
        stxs_checkorun_1_sqmuxa, stxs_strobetx_0_sqmuxa, stxs_midbit_3, 
        stxs_dataerr_m, stxs_dataerr_5, cfg_frameurun_m, 
        stxs_checkorun_5_iv, N_709, N_710, N_63, N_58, N_45, 
        stx_async_reset_ok_2, N_27_1, \mtx_state_RNO[2]_net_1 , 
        \mtx_state_ns[5] , \mtx_state_RNO[4]_net_1 , N_64, 
        spi_clk_tick_4, \clk_div_val_reg[3]_net_1 , 
        \clk_div_val_reg[2]_net_1 , \clk_div_val_reg[0]_net_1 , N_690, 
        spi_clk_next_net_1, ssel_rx_q2_RNIBQH6_net_1, mtx_re_net_1, 
        mtx_first_net_1, SYNC1_stxp_dataerr_net_1, 
        SYNC1_stxp_strobetx_net_1, stxs_strobetx_net_1, 
        clock_rx_q1_net_1, clock_rx_mux1, data_rx_q1_net_1, 
        ssel_rx_q1_net_1, spi_chanctrl_Z4_VCC, 
        SYNC1_msrxp_pktsel_net_1, SYNC1_msrxp_strobe_net_1, 
        msrxs_strobe_net_1, \msrxs_shiftreg[6]_net_1 , GND;
    
    OR2 \mtx_bitsel_RNIRN4N[1]  (.A(\mtx_bitsel[1]_net_1 ), .B(
        \mtx_bitsel[0]_net_1 ), .Y(mtx_bitsel_c1));
    OR2A \mtx_bitsel_RNO[0]  (.A(\mtx_bitsel[0]_net_1 ), .B(N_415), .Y(
        N_691));
    XA1 \stxs_bitcnt_RNO[2]  (.A(stxs_bitcnt_c1), .B(
        \stxs_bitcnt[2]_net_1 ), .C(stxs_bitcnt_0_sqmuxa), .Y(
        stxs_bitcnt_n2));
    NOR2A \mtx_state_RNO_2[1]  (.A(spi_clk_tick_net_1), .B(
        \mtx_state[5]_net_1 ), .Y(\mtx_state_ns_i_0_a2_0[1] ));
    NOR2A stxs_dataerr_RNISQLI (.A(txfifo_davailable_net_1), .B(
        stxs_dataerr_net_1), .Y(stxs_strobetx5));
    DFN1C0 stx_async_reset_ok (.D(stx_async_reset_ok_2), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(stx_async_reset_ok_net_1));
    DFN1P0 SYNC1_stxs_txready (.D(txfifo_davailable_i), .CLK(GLA), 
        .PRE(COREABC_0_PRESETN), .Q(SYNC1_stxs_txready_i_0));
    NOR3B stxs_dataerr_RNO_1 (.A(stxs_state_net_1), .B(
        stxs_dataerr_net_1), .C(stxs_checkorun_1_sqmuxa), .Y(
        stxs_dataerr_m));
    AOI1B \stxs_bitcnt_RNIU2LK3[4]  (.A(stxs_datareg5_3_0), .B(
        stxs_datareg5_3), .C(un1_stxs_strobetx14_2), .Y(
        stxs_datareg_1_sqmuxa_2));
    DFN1P0 spi_ssel_pos (.D(N_29), .CLK(GLA), .PRE(COREABC_0_PRESETN), 
        .Q(master_ssel_out));
    NOR2B \stxs_datareg_RNO[0]  (.A(tx_fifo_data_out[0]), .B(
        un1_stxs_datareg_2_sqmuxa), .Y(\stxs_datareg_10[0] ));
    NOR2B \mtx_bitsel_RNIB3SP1_1[0]  (.A(N_95), .B(
        \mtx_bitsel[0]_net_1 ), .Y(\txfifo_dhold_dec[1] ));
    DFN1E1C0 \msrxp_frames[2]  (.D(\msrxp_frames_4[2] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .E(un1_msrxp_strobe), .Q(
        \msrxp_frames[2]_net_1 ));
    XO1A \stxs_bitsel_RNO[1]  (.A(\stxs_bitsel[1]_net_1 ), .B(
        \stxs_bitsel[0]_net_1 ), .C(stxs_pktsel_0_sqmuxa), .Y(N_697));
    DFN1C0 spi_clk_out (.D(\mtx_state[3]_net_1 ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(SPISCLKO_c));
    XOR2 \clk_div_val_reg_RNICS2C[0]  (.A(\clk_div_val_reg[0]_net_1 ), 
        .B(\spi_clk_count[0]_net_1 ), .Y(spi_clk_nextd4_0));
    DFN1C0 \spi_clk_count[0]  (.D(spi_clk_count_n0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\spi_clk_count[0]_net_1 ));
    NOR2 \mtx_state_RNO_2[3]  (.A(\mtx_state[2]_net_1 ), .B(
        \mtx_bitsel[0]_net_1 ), .Y(\mtx_state_ns_0_i_a2_0[3] ));
    NOR2B stxs_direct_RNIIUSE (.A(stxs_direct_net_1), .B(
        stxs_state_net_1), .Y(stxs_datareg_1_sqmuxa_0));
    NOR2B \spi_clk_count_RNO_0[7]  (.A(\spi_clk_count[6]_net_1 ), .B(
        spi_clk_count_c5), .Y(spi_clk_count_39_0));
    MX2 \stxs_datareg_RNO_0[3]  (.A(\txfifo_datadelay[2]_net_1 ), .B(
        \stxs_datareg[2]_net_1 ), .S(stxs_bitcnt_0_sqmuxa), .Y(N_382));
    DFN1E0C0 stxp_lastframe (.D(stxp_lastframe_5), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(un1_txfifo_read), .Q(
        stxp_lastframe_net_1));
    NOR2A msrxs_strobe_RNO_0 (.A(mtx_midbit_i_0), .B(stxs_midbit_net_1)
        , .Y(msrxs_strobe_1_sqmuxa_0));
    MX2 stxs_state_RNIUP9K1 (.A(stxs_state4), .B(un1_stxs_bitsel_1), 
        .S(stxs_state_net_1), .Y(\un1_stxs_state4[0] ));
    NOR3B cfg_enable_P1_RNIDQUT (.A(cfg_enable), .B(
        cfg_enable_P1_net_1), .C(SPIMODE), .Y(stxs_state4));
    DFN1E1C0 \mtx_bitsel[3]  (.D(N_694), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(mtx_bitsele), .Q(\mtx_bitsel[3]_net_1 ));
    DFN1E1P0 \mtx_bitsel[0]  (.D(N_691), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .E(mtx_bitsele), .Q(\mtx_bitsel[0]_net_1 ));
    NOR3A stxs_strobetx_RNO_2 (.A(\stxs_bitcnt[1]_net_1 ), .B(
        \stxs_bitcnt[4]_net_1 ), .C(\stxs_bitcnt[0]_net_1 ), .Y(
        stxs_strobetx_2_sqmuxa_1));
    NOR3A mtx_consecutive_RNO_1 (.A(\mtx_state[3]_net_1 ), .B(
        mtx_lastframe_net_1), .C(tx_fifo_empty), .Y(
        mtx_consecutive_0_sqmuxa_0_a2_1));
    DFN1E1C1 \stxs_bitcnt[3]  (.D(stxs_bitcnt_n3), .CLK(GLA), .CLR(
        ssel_rx_q2_RNIBQH6_net_1), .E(clock_rx_fe), .Q(
        \stxs_bitcnt[3]_net_1 ));
    NOR2B mtx_alldone_RNO (.A(N_98), .B(mtx_lastframe_net_1), .Y(
        mtx_oen_0_sqmuxa));
    DFN1E1C0 \msrxs_shiftreg[5]  (.D(\msrxs_shiftreg_5[5] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .E(clock_rx_re), .Q(
        \msrxs_shiftreg[5]_net_1 ));
    DFN1E1C0 \msrxs_datain[1]  (.D(\msrxs_shiftreg[0]_net_1 ), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(msrxs_datain_0_sqmuxa_1), .Q(
        rx_fifo_data_in[1]));
    DFN1E1C1 stxs_dataerr (.D(stxs_dataerr_5), .CLK(GLA), .CLR(
        ssel_rx_q2_RNIBQH6_net_1), .E(clock_rx_fe), .Q(
        stxs_dataerr_net_1));
    AO1A mtx_spi_data_out_RNO_6 (.A(\txfifo_dhold_dec[2] ), .B(
        \mtx_datahold[2]_net_1 ), .C(\mtx_datahold_m[1] ), .Y(
        mtx_spi_data_out_2_iv_0));
    DFN1C0 cfg_enable_P1 (.D(cfg_enable), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(cfg_enable_P1_net_1));
    NOR3B stxs_lastbit_RNO (.A(stxs_lastbit_3_0), .B(stxs_state_net_1), 
        .C(\stxs_bitsel[2]_net_1 ), .Y(stxs_lastbit_3));
    DFN1E1C0 \msrxs_datain[3]  (.D(\msrxs_shiftreg[2]_net_1 ), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(msrxs_datain_0_sqmuxa_1), .Q(
        rx_fifo_data_in[3]));
    XO1 \clk_div_val_reg_RNIQQ5O[1]  (.A(\spi_clk_count[1]_net_1 ), .B(
        \clk_div_val_reg[1]_net_1 ), .C(spi_clk_nextd4_0), .Y(
        spi_clk_nextd4_NE_3));
    XO1A \mtx_bitsel_RNO[1]  (.A(\mtx_bitsel[1]_net_1 ), .B(
        \mtx_bitsel[0]_net_1 ), .C(N_415), .Y(N_692));
    DFN1E1C0 \msrxs_datain[2]  (.D(\msrxs_shiftreg[1]_net_1 ), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(msrxs_datain_0_sqmuxa_1), .Q(
        rx_fifo_data_in[2]));
    OR2 \mtx_bitsel_RNIQJ9E1[3]  (.A(mtx_bitsel_c2), .B(
        \mtx_bitsel[3]_net_1 ), .Y(mtx_bitsel_c3));
    NOR2A \msrxs_shiftreg_RNO[5]  (.A(\msrxs_shiftreg[4]_net_1 ), .B(
        msrxs_first5), .Y(\msrxs_shiftreg_5[5] ));
    DFN1C0 SYNC3_msrxp_pktsel (.D(un1_sresetn_4_i), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(SYNC3_msrxp_pktsel_net_1));
    DFN1E1C1 \stxs_bitcnt[1]  (.D(stxs_bitcnt_n1), .CLK(GLA), .CLR(
        ssel_rx_q2_RNIBQH6_net_1), .E(clock_rx_fe), .Q(
        \stxs_bitcnt[1]_net_1 ));
    NOR2A \mtx_bitsel_RNIUN9E1[1]  (.A(N_94), .B(\mtx_bitsel[1]_net_1 )
        , .Y(N_95));
    MX2 \stxs_datareg_RNO[2]  (.A(N_381), .B(tx_fifo_data_out[2]), .S(
        un1_stxs_datareg_2_sqmuxa), .Y(\stxs_datareg_10[2] ));
    OA1B \clk_div_val_reg_RNI57QF3[1]  (.A(spi_clk_nextd4_NE_4), .B(
        spi_clk_nextd4_NE_5), .C(SPISS_2_0), .Y(spi_clk_count_1_sqmuxa)
        );
    MX2 \stxs_datareg_RNO_0[6]  (.A(\txfifo_datadelay[5]_net_1 ), .B(
        \stxs_datareg[5]_net_1 ), .S(stxs_bitcnt_0_sqmuxa), .Y(N_385));
    NOR3A mtx_spi_data_out_RNO_9 (.A(\mtx_bitsel[2]_net_1 ), .B(
        \mtx_bitsel[1]_net_1 ), .C(\mtx_bitsel[0]_net_1 ), .Y(
        \txfifo_data_m_0[4] ));
    NOR2B \mtx_bitsel_RNITP4N[2]  (.A(\mtx_bitsel[2]_net_1 ), .B(
        \mtx_bitsel[1]_net_1 ), .Y(\txfifo_data_m_2[6] ));
    DFN1C0 \mtx_state[3]  (.D(N_21), .CLK(GLA), .CLR(COREABC_0_PRESETN)
        , .Q(\mtx_state[3]_net_1 ));
    OR3 \clk_div_val_reg_RNISTBG1[1]  (.A(spi_clk_nextd4_2), .B(
        spi_clk_nextd4_3), .C(spi_clk_nextd4_NE_3), .Y(
        spi_clk_nextd4_NE_5));
    NOR2B \spi_clk_count_RNI9NHI[5]  (.A(spi_clk_count_c4), .B(
        \spi_clk_count[5]_net_1 ), .Y(spi_clk_count_c5));
    DFN1C0 SYNC1_stxp_dataerr (.D(stxs_dataerr_net_1), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(SYNC1_stxp_dataerr_net_1));
    AO1 mtx_consecutive_RNO_0 (.A(\txfifo_dhold_dec[1] ), .B(N_702), 
        .C(N_82), .Y(un1_sresetn_10));
    OR3 \mtx_state_RNO_1[3]  (.A(N_73), .B(N_72), .C(SPISS_2_0), .Y(
        \mtx_state_ns_0_i_1[3] ));
    DFN1E1C0 \clk_div_val_reg[4]  (.D(clk_div_val[4]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_47), .Q(\clk_div_val_reg[4]_net_1 ));
    AO1A \mtx_state_RNO[2]  (.A(N_50), .B(N_101), .C(N_68), .Y(
        \mtx_state_RNO[2]_net_1 ));
    AO1A \mtx_state_RNO[5]  (.A(un1_mtx_bitsel_0_sqmuxa), .B(
        \mtx_state_ns_0_0_a2_1[5] ), .C(N_70), .Y(\mtx_state_ns[5] ));
    DFN1E0C0 msrxs_strobe (.D(msrxs_first5), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(un1_msrxs_datain_1_sqmuxa_1), .Q(
        msrxs_strobe_net_1));
    DFN1C0 rx_cmdsize_inst_1 (.D(rx_cmdsize_4), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(rx_cmdsize));
    NOR2A mtx_first_RNO (.A(N_29), .B(SPISS_2_0), .Y(N_31));
    XA1 \spi_clk_count_RNO[4]  (.A(spi_clk_count_c3), .B(
        \spi_clk_count[4]_net_1 ), .C(spi_clk_count_1_sqmuxa), .Y(
        spi_clk_count_n4));
    OR3 \mtx_state_RNO[0]  (.A(N_76), .B(N_77), .C(SPISS_2_0), .Y(
        \mtx_state_ns[0] ));
    OR2 mtx_rxbusy_RNO (.A(N_84), .B(N_61), .Y(N_38));
    XA1 rx_cmdsize_RNO_0 (.A(\msrxp_frames[0]_net_1 ), .B(
        cfg_cmdsize[0]), .C(rx_cmdsize_4_0), .Y(rx_cmdsize_4_1));
    DFN1P0 mtx_re_q2 (.D(mtx_re_q1_i), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .Q(mtx_re_q2_i_0));
    AO1B ssel_rx_q2_RNIBQH6 (.A(stx_async_reset_ok_net_1), .B(
        ssel_rx_q2_net_1), .C(COREABC_0_PRESETN), .Y(
        ssel_rx_q2_RNIBQH6_net_1));
    OR3A spi_ssel_pos_RNIKMB21 (.A(cfg_ssel_0), .B(SPISS_2_0), .C(
        master_ssel_out), .Y(SPISS_c));
    DFN1C0 \txfifo_datadelay[4]  (.D(tx_fifo_data_out[4]), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\txfifo_datadelay[4]_net_1 ));
    NOR2A clock_rx_q3_RNI3249 (.A(clock_rx_q3_net_1), .B(
        clock_rx_q2_net_1), .Y(clock_rx_fe));
    DFN1E1C0 \clk_div_val_reg[7]  (.D(clk_div_val[7]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_47), .Q(\clk_div_val_reg[7]_net_1 ));
    XA1 \stxs_bitcnt_RNO[4]  (.A(stxs_bitcnt_125_0), .B(
        \stxs_bitcnt[4]_net_1 ), .C(stxs_bitcnt_0_sqmuxa), .Y(
        stxs_bitcnt_n4));
    DFN1E1C0 \clk_div_val_reg[6]  (.D(clk_div_val[6]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_47), .Q(\clk_div_val_reg[6]_net_1 ));
    DFN1C0 SYNC2_msrxp_pktsel (.D(SYNC1_msrxp_pktsel_net_1), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(un1_sresetn_4_i));
    DFN1E1C1 \stxs_bitcnt[0]  (.D(N_699), .CLK(GLA), .CLR(
        ssel_rx_q2_RNIBQH6_net_1), .E(clock_rx_fe), .Q(
        \stxs_bitcnt[0]_net_1 ));
    NOR2A mtx_first_RNO_3 (.A(spi_clk_tick_net_1), .B(
        \mtx_state[4]_net_1 ), .Y(un1_mtx_alldone_2_sqmuxa_2_i_a2_0));
    NOR2A stxs_checkorun_RNO_1 (.A(cfg_frameurun), .B(stxs_state_net_1)
        , .Y(cfg_frameurun_m));
    NOR2B \stxs_bitcnt_RNIFL6O[1]  (.A(\stxs_bitcnt[0]_net_1 ), .B(
        \stxs_bitcnt[1]_net_1 ), .Y(stxs_bitcnt_c1));
    NOR2A stxs_state_RNIHVAM (.A(stxs_state_net_1), .B(
        un1_stxs_bitsel_1), .Y(stxs_bitcnt_0_sqmuxa));
    DFN1E1C0 \msrxp_frames[1]  (.D(\msrxp_frames_4[1] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .E(un1_msrxp_strobe), .Q(
        \msrxp_frames[1]_net_1 ));
    NOR2A stxs_lastbit_RNO_0 (.A(\stxs_bitsel[0]_net_1 ), .B(
        \stxs_bitsel[1]_net_1 ), .Y(stxs_lastbit_3_0));
    OR2A mtx_consecutive_RNIBOPH (.A(mtx_consecutive_net_1), .B(
        mtx_lastframe_net_1), .Y(N_49));
    DFN1E0C1 \stxs_datareg[1]  (.D(\stxs_datareg_10[1] ), .CLK(GLA), 
        .CLR(N_707_0), .E(stxs_datareg_1_sqmuxa_2), .Q(
        \stxs_datareg[1]_net_1 ));
    NOR2B \spi_clk_count_RNI0N89[2]  (.A(spi_clk_count_c1), .B(
        \spi_clk_count[2]_net_1 ), .Y(spi_clk_count_c2));
    AOI1 \mtx_state_RNO[3]  (.A(\mtx_state_ns_0_i_a2_2[3] ), .B(N_95), 
        .C(\mtx_state_ns_0_i_1[3] ), .Y(N_21));
    OR2 mtx_lastbit_RNI34FG (.A(mtx_lastbit_net_1), .B(
        stxs_lastbit_net_1), .Y(msrxs_first5));
    MX2 \stxs_datareg_RNO[1]  (.A(N_380), .B(tx_fifo_data_out[1]), .S(
        un1_stxs_datareg_2_sqmuxa), .Y(\stxs_datareg_10[1] ));
    OR2 \mtx_state_RNINJM1[1]  (.A(\mtx_state[0]_net_1 ), .B(
        \mtx_state[1]_net_1 ), .Y(N_47));
    NOR2B \mtx_bitsel_RNIVH1I2[0]  (.A(\txfifo_dhold_dec[3] ), .B(
        N_702), .Y(mtx_fiforead_0_sqmuxa));
    NOR2A \stxs_bitcnt_RNO[0]  (.A(stxs_bitcnt_0_sqmuxa), .B(
        \stxs_bitcnt[0]_net_1 ), .Y(N_699));
    MX2 clock_rx_q3_RNIF9K21 (.A(clock_rx_re_slave), .B(mtx_re_d), .S(
        SPIMODE), .Y(clock_rx_re));
    INV SYNC3_stxp_dataerr_RNO (.A(SYNC2_stxp_dataerr), .Y(
        SYNC2_stxp_dataerr_i));
    NOR3A rx_cmdsize_RNO (.A(rx_cmdsize_4_1), .B(rx_cmdsize_2_1), .C(
        rx_cmdsize_2_2), .Y(rx_cmdsize_4));
    NOR3C stxs_midbit_RNO (.A(stxs_datareg5_3), .B(stxs_midbit_2_1), 
        .C(stxs_state_net_1), .Y(stxs_midbit_3));
    MX2 \stxs_datareg_RNO_0[7]  (.A(\txfifo_datadelay[6]_net_1 ), .B(
        \stxs_datareg[6]_net_1 ), .S(stxs_bitcnt_0_sqmuxa), .Y(N_386));
    MX2 \mtx_state_RNO_0[4]  (.A(\mtx_state[4]_net_1 ), .B(
        \mtx_state[3]_net_1 ), .S(spi_clk_tick_net_1), .Y(N_64));
    AO1 mtx_first_RNO_2 (.A(un1_mtx_alldone_2_sqmuxa_2_i_a2_0), .B(
        N_47), .C(SPISS_2_0), .Y(un1_mtx_alldone_2_sqmuxa_2_i_0));
    DFN1C0 \txfifo_datadelay[3]  (.D(tx_fifo_data_out[3]), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\txfifo_datadelay[3]_net_1 ));
    NOR2B \spi_clk_count_RNIVO56[1]  (.A(\spi_clk_count[0]_net_1 ), .B(
        \spi_clk_count[1]_net_1 ), .Y(spi_clk_count_c1));
    AO1 mtx_spi_data_out_RNO_2 (.A(\txfifo_dhold_dec[3] ), .B(
        tx_fifo_data_out[3]), .C(\txfifo_data_m[5] ), .Y(
        mtx_spi_data_out_2_iv_4));
    XOR2 \mtx_bitsel_RNO_0[2]  (.A(mtx_bitsel_c1), .B(
        \mtx_bitsel[2]_net_1 ), .Y(N_693_tz));
    DFN1E1C1 stxs_lastbit (.D(stxs_lastbit_3), .CLK(GLA), .CLR(
        ssel_rx_q2_RNIBQH6_net_1), .E(clock_rx_fe), .Q(
        stxs_lastbit_net_1));
    NOR2A \mtx_state_RNIQ5LI[4]  (.A(\mtx_state[4]_net_1 ), .B(N_49), 
        .Y(mtx_bitsellde_0_a2_1_0));
    DFN1C0 ssel_rx_q2 (.D(ssel_rx_q1_net_1), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(ssel_rx_q2_net_1));
    DFN1C0 mtx_re (.D(N_702), .CLK(GLA), .CLR(COREABC_0_PRESETN), .Q(
        mtx_re_net_1));
    OR3 \clk_div_val_reg_RNISUCG1[4]  (.A(spi_clk_nextd4_5), .B(
        spi_clk_nextd4_7), .C(spi_clk_nextd4_NE_1), .Y(
        spi_clk_nextd4_NE_4));
    DFN1E1C0 \clk_div_val_reg[3]  (.D(clk_div_val[3]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_47), .Q(\clk_div_val_reg[3]_net_1 ));
    DFN1C0 \spi_clk_count[6]  (.D(spi_clk_count_n6), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\spi_clk_count[6]_net_1 ));
    DFN1E0C0 mtx_rxbusy (.D(\mtx_state[2]_net_1 ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_38), .Q(mtx_rxbusy_net_1));
    NOR2A \msrxs_shiftreg_RNO[6]  (.A(\msrxs_shiftreg[5]_net_1 ), .B(
        msrxs_first5), .Y(\msrxs_shiftreg_5[6] ));
    GND GND_i (.Y(GND));
    INV mtx_re_q2_RNO (.A(mtx_re_q1_net_1), .Y(mtx_re_q1_i));
    NOR2A \msrxs_shiftreg_RNO[4]  (.A(\msrxs_shiftreg[3]_net_1 ), .B(
        msrxs_first5), .Y(\msrxs_shiftreg_5[4] ));
    DFN1C0 ssel_rx_q1 (.D(spi_chanctrl_Z4_VCC), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(ssel_rx_q1_net_1));
    OR2 stxs_pktsel_RNO (.A(stxs_pktsel_net_1), .B(
        stxs_pktsel_0_sqmuxa), .Y(stxs_pktsel_RNO_net_1));
    NOR2B \stxs_bitcnt_RNO_0[4]  (.A(\stxs_bitcnt[3]_net_1 ), .B(
        stxs_bitcnt_c2), .Y(stxs_bitcnt_125_0));
    OR2 mtx_pktsel_RNO_2 (.A(\mtx_state[5]_net_1 ), .B(N_52), .Y(N_63));
    NOR2A \msrxs_shiftreg_RNO[0]  (.A(spi_di_mux), .B(msrxs_first5), 
        .Y(\msrxs_shiftreg_5[0] ));
    NOR2A mtx_rxbusy_RNO_0 (.A(mtx_busy_net_1), .B(
        \mtx_state[2]_net_1 ), .Y(N_84));
    OR2 \mtx_state_RNIGRBQ1[0]  (.A(N_97), .B(N_50), .Y(N_61));
    DFN1C1 stxs_pktsel (.D(stxs_pktsel_RNO_net_1), .CLK(GLA), .CLR(
        ssel_rx_q2_RNIBQH6_net_1), .Q(stxs_pktsel_net_1));
    NOR2B stxs_strobetx_RNO (.A(stxs_checkorun_0_sqmuxa), .B(
        stxs_state_net_1), .Y(stxs_strobetx_0_sqmuxa));
    XOR2 \clk_div_val_reg_RNIO83C[6]  (.A(\clk_div_val_reg[6]_net_1 ), 
        .B(\spi_clk_count[6]_net_1 ), .Y(spi_clk_nextd4_6));
    DFN1C0 \spi_clk_count[7]  (.D(spi_clk_count_n7), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\spi_clk_count[7]_net_1 ));
    XOR3 rx_cmdsize_RNO_1 (.A(\msrxp_frames[0]_net_1 ), .B(
        \msrxp_frames[1]_net_1 ), .C(cfg_cmdsize[1]), .Y(
        rx_cmdsize_2_1));
    XA1 \spi_clk_count_RNO[1]  (.A(\spi_clk_count[1]_net_1 ), .B(
        \spi_clk_count[0]_net_1 ), .C(spi_clk_count_1_sqmuxa), .Y(
        spi_clk_count_n1));
    AO1 stxs_dataerr_RNO (.A(stxs_checkorun_m_0), .B(
        stxs_checkorun_1_sqmuxa), .C(stxs_dataerr_m), .Y(
        stxs_dataerr_5));
    OR2A msrxp_strobe_RNIMEIF (.A(un1_sresetn_4_i), .B(rx_fifo_write), 
        .Y(un1_msrxp_strobe));
    NOR2 \mtx_state_RNO_0[1]  (.A(\mtx_state[1]_net_1 ), .B(
        spi_clk_tick_net_1), .Y(N_75));
    NOR2A clock_rx_q3_RNI3249_0 (.A(clock_rx_q2_net_1), .B(
        clock_rx_q3_net_1), .Y(clock_rx_re_slave));
    NOR2B mtx_first_RNO_1 (.A(\mtx_state[4]_net_1 ), .B(
        spi_clk_tick_net_1), .Y(un1_mtx_alldone_2_sqmuxa_2_i_a2_0_0));
    DFN1C0 SYNC1_msrxp_pktsel (.D(msrxs_pktsel), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(SYNC1_msrxp_pktsel_net_1));
    DFN1E0C1 \stxs_datareg[4]  (.D(\stxs_datareg_10[4] ), .CLK(GLA), 
        .CLR(N_707_0), .E(stxs_datareg_1_sqmuxa_2), .Q(
        \stxs_datareg[4]_net_1 ));
    DFN1E0C1 \stxs_datareg[3]  (.D(\stxs_datareg_10[3] ), .CLK(GLA), 
        .CLR(N_707_0), .E(stxs_datareg_1_sqmuxa_2), .Q(
        \stxs_datareg[3]_net_1 ));
    DFN1P0 SYNC3_stxp_strobetx (.D(SYNC2_stxp_strobetx_i), .CLK(GLA), 
        .PRE(COREABC_0_PRESETN), .Q(SYNC3_stxp_strobetx_i_0));
    NOR3C mtx_spi_data_out_RNO_7 (.A(\txfifo_data_m_3[4] ), .B(
        \txfifo_data_m_0[6] ), .C(tx_fifo_data_out[6]), .Y(
        \txfifo_data_m[6] ));
    NOR3A \mtx_state_RNO_0[2]  (.A(\mtx_state[2]_net_1 ), .B(
        spi_clk_tick_net_1), .C(SPISS_2_0), .Y(N_68));
    NOR2A \msrxs_shiftreg_RNO[1]  (.A(\msrxs_shiftreg[0]_net_1 ), .B(
        msrxs_first5), .Y(\msrxs_shiftreg_5[1] ));
    DFN1E1C0 msrxs_first (.D(msrxs_first_2), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(msrxs_datain_0_sqmuxa_1), .Q(
        rx_fifo_first_in));
    AO1 mtx_spi_data_out_RNO_0 (.A(\txfifo_data_m_1[7] ), .B(
        tx_fifo_data_out[7]), .C(\txfifo_data_m[4] ), .Y(
        mtx_spi_data_out_2_iv_3));
    MX2 \stxs_datareg_RNO[7]  (.A(N_386), .B(tx_fifo_data_out[7]), .S(
        un1_stxs_datareg_2_sqmuxa), .Y(\stxs_datareg_10[7] ));
    NOR2B mtx_spi_data_out_RNO_5 (.A(\mtx_datahold[0]_net_1 ), .B(
        \txfifo_dhold_dec[0] ), .Y(\mtx_datahold_m[0] ));
    OR3B \mtx_bitsel_RNIB3SP1[0]  (.A(txfifo_dhold_dec_2_0), .B(
        N_561_3), .C(\mtx_bitsel[0]_net_1 ), .Y(\txfifo_dhold_dec[2] ));
    MX2 mtx_fiforead_RNIS4RD1 (.A(stxp_strobe), .B(mtx_fiforead_net_1), 
        .S(SPIMODE), .Y(tx_fifo_read));
    AO1 \mtx_state_RNIE1JF3[4]  (.A(mtx_bitsellde_0_a2_1_0), .B(
        \txfifo_dhold_dec[0] ), .C(N_101), .Y(N_53));
    DFN1E1C1 stxs_first (.D(stxs_state_i), .CLK(GLA), .CLR(
        ssel_rx_q2_RNIBQH6_net_1), .E(N_708), .Q(stxs_first_net_1));
    DFN1P0 SYNC3_msrxp_strobe (.D(SYNC2_msrxp_strobe_net_1), .CLK(GLA), 
        .PRE(COREABC_0_PRESETN), .Q(SYNC3_msrxp_strobe_net_1));
    DFN1E1C1 stxs_checkorun (.D(stxs_checkorun_5_iv), .CLK(GLA), .CLR(
        ssel_rx_q2_RNIBQH6_net_1), .E(clock_rx_fe), .Q(
        stxs_checkorun_net_1));
    NOR2A \mtx_state_RNIKE5O[3]  (.A(\mtx_state[3]_net_1 ), .B(N_50), 
        .Y(N_702));
    NOR2B SYNC3_stxp_strobetx_RNI3G1P (.A(SYNC2_stxp_strobetx_net_1), 
        .B(SYNC3_stxp_strobetx_i_0), .Y(stxp_strobe));
    MX2 \stxs_datareg_RNO[6]  (.A(N_385), .B(tx_fifo_data_out[6]), .S(
        un1_stxs_datareg_2_sqmuxa), .Y(\stxs_datareg_10[6] ));
    DFN1C0 \txfifo_datadelay[0]  (.D(tx_fifo_data_out[0]), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\txfifo_datadelay[0]_net_1 ));
    DFN1C0 mtx_spi_data_out (.D(mtx_spi_data_out_2), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(mtx_spi_data_out_net_1));
    DFN1C0 \spi_clk_count[4]  (.D(spi_clk_count_n4), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\spi_clk_count[4]_net_1 ));
    DFN1E1C0 \mtx_datahold[1]  (.D(tx_fifo_data_out[1]), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .E(mtx_fiforead_0_sqmuxa), .Q(
        \mtx_datahold[1]_net_1 ));
    spi_clockmux UCLKMUX1 (.SPIMODE(SPIMODE), .SPISCLKO_c(SPISCLKO_c), 
        .clock_rx_mux1(clock_rx_mux1));
    NOR2A SYNC3_msrxp_strobe_RNI1LDN (.A(SYNC2_msrxp_strobe_net_1), .B(
        SYNC3_msrxp_strobe_net_1), .Y(msrxp_alldone_0_sqmuxa));
    DFN1C0 \spi_clk_count[5]  (.D(spi_clk_count_n5), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\spi_clk_count[5]_net_1 ));
    NOR2A stxs_first_RNO (.A(clock_rx_fe), .B(stxs_bitcnt_0_sqmuxa), 
        .Y(N_708));
    DFN1E1C0 \msrxp_frames[0]  (.D(\msrxp_frames_4[0] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .E(un1_msrxp_strobe), .Q(
        \msrxp_frames[0]_net_1 ));
    DFN1E1C0 \msrxs_shiftreg[2]  (.D(\msrxs_shiftreg_5[2] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .E(clock_rx_re), .Q(
        \msrxs_shiftreg[2]_net_1 ));
    VCC VCC_i (.Y(spi_chanctrl_Z4_VCC));
    NOR2B mtx_lastbit_RNIID3J1 (.A(clock_rx_re), .B(msrxs_first5), .Y(
        msrxs_datain_0_sqmuxa_1));
    INV SYNC1_stxs_txready_RNO (.A(txfifo_davailable_net_1), .Y(
        txfifo_davailable_i));
    DFN1P0 SYNC1_msrxp_strobe (.D(msrxs_strobe_net_1), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .Q(SYNC1_msrxp_strobe_net_1));
    NOR2 \stxs_bitsel_RNILT18[2]  (.A(stxs_bitsel_c1), .B(
        \stxs_bitsel[2]_net_1 ), .Y(un1_stxs_bitsel_1));
    XAI1 \stxs_bitsel_RNO[2]  (.A(stxs_bitsel_c1), .B(
        \stxs_bitsel[2]_net_1 ), .C(stxs_state_net_1), .Y(N_698));
    NOR2A \mtx_state_RNI0J1I2[4]  (.A(\txfifo_dhold_dec[0] ), .B(
        un1_mtx_bitsel_0_sqmuxa), .Y(N_98));
    NOR3B mtx_consecutive_RNO (.A(mtx_bitsel_c3), .B(
        mtx_consecutive_0_sqmuxa_0_a2_1), .C(N_50), .Y(
        mtx_consecutive_0_sqmuxa));
    DFN1E0C0 spi_clk_next (.D(N_690), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(SPISS_2_0), .Q(spi_clk_next_net_1));
    DFN1C0 mtx_lastbit (.D(\txfifo_dhold_dec[0] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(mtx_lastbit_net_1));
    DFN1C0 \spi_clk_count[2]  (.D(spi_clk_count_n2), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\spi_clk_count[2]_net_1 ));
    OR2A \mtx_bitsel_RNO[2]  (.A(N_693_tz), .B(N_415), .Y(N_693));
    DFN1C0 clock_rx_q3 (.D(clock_rx_q2_net_1), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(clock_rx_q3_net_1));
    XOR2 \clk_div_val_reg_RNII23C[3]  (.A(\clk_div_val_reg[3]_net_1 ), 
        .B(\spi_clk_count[3]_net_1 ), .Y(spi_clk_nextd4_3));
    XOR2 \clk_div_val_reg_RNIG03C[2]  (.A(\clk_div_val_reg[2]_net_1 ), 
        .B(\spi_clk_count[2]_net_1 ), .Y(spi_clk_nextd4_2));
    AOI1 \mtx_state_RNIAP131[0]  (.A(\mtx_state[0]_net_1 ), .B(N_52), 
        .C(\mtx_state[2]_net_1 ), .Y(N_97));
    DFN1E0C0 mtx_holdsel (.D(mtx_state_1_sqmuxa_1), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(un1_mtx_bitsel_0_sqmuxa), .Q(
        mtx_holdsel_net_1));
    DFN1E0C1 \stxs_datareg[0]  (.D(\stxs_datareg_10[0] ), .CLK(GLA), 
        .CLR(N_707_0), .E(stxs_datareg_1_sqmuxa_2), .Q(
        \stxs_datareg[0]_net_1 ));
    DFN1C0 \txfifo_datadelay[5]  (.D(tx_fifo_data_out[5]), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\txfifo_datadelay[5]_net_1 ));
    DFN1E1P0 \mtx_bitsel[2]  (.D(N_693), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .E(mtx_bitsele), .Q(\mtx_bitsel[2]_net_1 ));
    OA1C stxs_checkorun_RNO (.A(stxs_checkorun_i_m_0), .B(
        stxs_checkorun_0_sqmuxa), .C(cfg_frameurun_m), .Y(
        stxs_checkorun_5_iv));
    NOR2A \mtx_state_RNO[4]  (.A(N_64), .B(SPISS_2_0), .Y(
        \mtx_state_RNO[4]_net_1 ));
    NOR2A mtx_spi_data_out_RNO_11 (.A(\txfifo_data_m_2[6] ), .B(
        \mtx_bitsel[0]_net_1 ), .Y(\txfifo_data_m_0[6] ));
    DFN1C0 spi_clk_tick (.D(spi_clk_tick_4), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(spi_clk_tick_net_1));
    AO1A spi_clk_tick_RNI07P05 (.A(N_50), .B(N_53), .C(N_79), .Y(
        mtx_bitsele));
    DFN1E1C0 mtx_lastframe (.D(tx_fifo_last_out), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(mtx_lastframe_1_sqmuxa), .Q(
        mtx_lastframe_net_1));
    DFN1E1P0 mtx_first (.D(N_31), .CLK(GLA), .PRE(COREABC_0_PRESETN), 
        .E(N_43), .Q(mtx_first_net_1));
    NOR3 \mtx_state_RNO[1]  (.A(SPISS_2_0), .B(N_75), .C(N_74), .Y(
        \mtx_state_RNO[1]_net_1 ));
    DFN1E1C0 \msrxs_datain[4]  (.D(\msrxs_shiftreg[3]_net_1 ), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(msrxs_datain_0_sqmuxa_1), .Q(
        rx_fifo_data_in[4]));
    DFN1E1C0 \msrxs_datain[7]  (.D(\msrxs_shiftreg[6]_net_1 ), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(msrxs_datain_0_sqmuxa_1), .Q(
        rx_fifo_data_in[7]));
    DFN1C1 stxs_state (.D(stxs_state_RNO_net_1), .CLK(GLA), .CLR(
        ssel_rx_q2_RNIBQH6_net_1), .Q(stxs_state_net_1));
    NOR2 \mtx_bitsel_RNIB3SP1[4]  (.A(mtx_bitsel_c3), .B(
        \mtx_bitsel[4]_net_1 ), .Y(\txfifo_dhold_dec[0] ));
    DFN1P0 \mtx_state[0]  (.D(\mtx_state_ns[0] ), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .Q(\mtx_state[0]_net_1 ));
    NOR2B tmp_1_CO1 (.A(\msrxp_frames[1]_net_1 ), .B(
        \msrxp_frames[0]_net_1 ), .Y(CO1));
    NOR3A \stxs_bitcnt_RNI1BBS1[4]  (.A(stxs_datareg5_2), .B(
        \stxs_bitcnt[1]_net_1 ), .C(\stxs_bitcnt[4]_net_1 ), .Y(
        stxs_datareg5_3_0));
    DFN1E1P0 \mtx_bitsel[1]  (.D(N_692), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .E(mtx_bitsele), .Q(\mtx_bitsel[1]_net_1 ));
    OR3 mtx_spi_data_out_RNO_1 (.A(\mtx_datahold_m[0] ), .B(
        mtx_spi_data_out_2_iv_0), .C(\txfifo_data_m[6] ), .Y(
        mtx_spi_data_out_2_iv_2));
    DFN1E1C0 \msrxs_shiftreg[1]  (.D(\msrxs_shiftreg_5[1] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .E(clock_rx_re), .Q(
        \msrxs_shiftreg[1]_net_1 ));
    NOR3B mtx_spi_data_out_RNO_12 (.A(\mtx_bitsel[2]_net_1 ), .B(
        \mtx_bitsel[0]_net_1 ), .C(\mtx_bitsel[1]_net_1 ), .Y(
        \txfifo_data_m_0[5] ));
    DFN1C0 txfifo_davailable (.D(tx_fifo_empty_i), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(txfifo_davailable_net_1));
    NOR2 stxp_lastframe_RNO_0 (.A(stxp_strobe), .B(SPIMODE), .Y(
        un1_txfifo_read));
    DFN1E0C1 \stxs_datareg[5]  (.D(\stxs_datareg_10[5] ), .CLK(GLA), 
        .CLR(N_707_0), .E(stxs_datareg_1_sqmuxa_2), .Q(
        \stxs_datareg[5]_net_1 ));
    AO1C stxs_direct_RNIAU201 (.A(un1_stxs_bitsel_1), .B(
        stxs_datareg_1_sqmuxa_0), .C(clock_rx_fe), .Y(
        un1_stxs_strobetx14_2));
    DFN1E1C1 \stxs_bitsel[0]  (.D(N_696), .CLK(GLA), .CLR(N_707_0), .E(
        stxs_bitsele), .Q(\stxs_bitsel[0]_net_1 ));
    DFN1P0 rx_alldone (.D(msrxp_alldone_i), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .Q(rx_done_i_0));
    DFN1C0 \mtx_state[2]  (.D(\mtx_state_RNO[2]_net_1 ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\mtx_state[2]_net_1 ));
    OR3 mtx_spi_data_out_RNO (.A(mtx_spi_data_out_2_iv_3), .B(
        mtx_spi_data_out_2_iv_2), .C(mtx_spi_data_out_2_iv_4), .Y(
        mtx_spi_data_out_2));
    XOR3 rx_cmdsize_RNO_2 (.A(\msrxp_frames[2]_net_1 ), .B(CO1), .C(
        cfg_cmdsize[2]), .Y(rx_cmdsize_2_2));
    AO1B ssel_rx_q2_RNIBQH6_0 (.A(stx_async_reset_ok_net_1), .B(
        ssel_rx_q2_net_1), .C(COREABC_0_PRESETN), .Y(N_707_0));
    NOR2 \mtx_bitsel_RNIVR4N[3]  (.A(\mtx_bitsel[3]_net_1 ), .B(
        \mtx_bitsel[2]_net_1 ), .Y(N_561_3));
    AX1B spi_clk_next_RNO (.A(spi_clk_nextd4_NE_4), .B(
        spi_clk_nextd4_NE_5), .C(spi_clk_next_net_1), .Y(N_690));
    DFN1C0 \spi_clk_count[3]  (.D(spi_clk_count_n3), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\spi_clk_count[3]_net_1 ));
    OR2 \mtx_bitsel_RNIA5N21[2]  (.A(mtx_bitsel_c1), .B(
        \mtx_bitsel[2]_net_1 ), .Y(mtx_bitsel_c2));
    NOR2A \msrxs_shiftreg_RNO[3]  (.A(\msrxs_shiftreg[2]_net_1 ), .B(
        msrxs_first5), .Y(\msrxs_shiftreg_5[3] ));
    DFN1E1C0 \msrxs_shiftreg[0]  (.D(\msrxs_shiftreg_5[0] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .E(clock_rx_re), .Q(
        \msrxs_shiftreg[0]_net_1 ));
    DFN1C0 data_rx_q1 (.D(SPISDI_c), .CLK(GLA), .CLR(COREABC_0_PRESETN)
        , .Q(data_rx_q1_net_1));
    DFN1E1C1 stxs_strobetx (.D(stxs_strobetx_0_sqmuxa), .CLK(GLA), 
        .CLR(N_707_0), .E(N_710), .Q(stxs_strobetx_net_1));
    NOR3C \mtx_state_RNO_0[3]  (.A(\mtx_state_ns_0_i_a2_0[3] ), .B(
        spi_clk_tick_net_1), .C(N_49), .Y(\mtx_state_ns_0_i_a2_2[3] ));
    DFN1C0 msrxp_pktend (.D(msrxp_pktend5), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(rx_pktend));
    AO1 stxs_state_RNI00RK2 (.A(clock_rx_fe), .B(stxs_state_net_1), .C(
        stxs_pktsel_0_sqmuxa), .Y(stxs_bitsele));
    DFN1E1C0 \msrxs_datain[6]  (.D(\msrxs_shiftreg[5]_net_1 ), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(msrxs_datain_0_sqmuxa_1), .Q(
        rx_fifo_data_in[6]));
    DFN1E1C0 \clk_div_val_reg[1]  (.D(clk_div_val[1]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_47), .Q(\clk_div_val_reg[1]_net_1 ));
    DFN1P0 mtx_midbit (.D(\txfifo_dhold_dec[2] ), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .Q(mtx_midbit_i_0));
    DFN1E1C0 \clk_div_val_reg[5]  (.D(clk_div_val[5]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_47), .Q(\clk_div_val_reg[5]_net_1 ));
    NOR2B \spi_clk_count_RNI2MBC[3]  (.A(spi_clk_count_c2), .B(
        \spi_clk_count[3]_net_1 ), .Y(spi_clk_count_c3));
    NOR2B stxs_strobetx_RNO_1 (.A(stxs_state_net_1), .B(
        stxs_datareg5_3), .Y(stxs_strobetx_2_sqmuxa_2));
    MX2 \stxs_datareg_RNO[5]  (.A(N_384), .B(tx_fifo_data_out[5]), .S(
        un1_stxs_datareg_2_sqmuxa), .Y(\stxs_datareg_10[5] ));
    MX2 data_rx_q2_RNI6R1S (.A(data_rx_q2_net_1), .B(SPISDI_c), .S(
        SPIMODE), .Y(spi_di_mux));
    NOR3B SYNC1_stxs_txready_RNIEH441 (.A(txfifo_davailable_net_1), .B(
        SYNC1_stxs_txready_i_0), .C(\stxs_bitcnt[0]_net_1 ), .Y(
        stxs_datareg5_2));
    XA1 \spi_clk_count_RNO[3]  (.A(spi_clk_count_c2), .B(
        \spi_clk_count[3]_net_1 ), .C(spi_clk_count_1_sqmuxa), .Y(
        spi_clk_count_n3));
    OR2 \stxs_bitsel_RNIDTB5[1]  (.A(\stxs_bitsel[0]_net_1 ), .B(
        \stxs_bitsel[1]_net_1 ), .Y(stxs_bitsel_c1));
    INV stxs_state_RNIS19E (.A(stxs_state_net_1), .Y(stxs_state_i));
    NOR2B mtx_spi_data_out_RNO_10 (.A(\mtx_datahold[1]_net_1 ), .B(
        \txfifo_dhold_dec[1] ), .Y(\mtx_datahold_m[1] ));
    OA1A \mtx_bitsel_RNO_0[3]  (.A(N_53), .B(N_50), .C(
        \mtx_bitsel[3]_net_1 ), .Y(N_430));
    NOR3C \mtx_bitsel_RNIB3SP1_0[0]  (.A(txfifo_dhold_dec_2_0), .B(
        \mtx_bitsel[0]_net_1 ), .C(N_561_3), .Y(\txfifo_dhold_dec[3] ));
    DFN1E1C0 \msrxs_shiftreg[4]  (.D(\msrxs_shiftreg_5[4] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .E(clock_rx_re), .Q(
        \msrxs_shiftreg[4]_net_1 ));
    NOR3B \mtx_state_RNO_0[5]  (.A(N_49), .B(N_94), .C(mtx_bitsel_c1), 
        .Y(\mtx_state_ns_0_0_a2_1[5] ));
    NOR2A mtx_consecutive_RNO_2 (.A(N_98), .B(N_49), .Y(N_82));
    NOR2A \msrxs_shiftreg_RNO[2]  (.A(\msrxs_shiftreg[1]_net_1 ), .B(
        msrxs_first5), .Y(\msrxs_shiftreg_5[2] ));
    XA1 \stxs_bitcnt_RNO[1]  (.A(\stxs_bitcnt[1]_net_1 ), .B(
        \stxs_bitcnt[0]_net_1 ), .C(stxs_bitcnt_0_sqmuxa), .Y(
        stxs_bitcnt_n1));
    AO1 mtx_pktsel_RNO_0 (.A(N_58), .B(spi_clk_tick_net_1), .C(
        SPISS_2_0), .Y(N_45));
    XA1 \spi_clk_count_RNO[7]  (.A(spi_clk_count_39_0), .B(
        \spi_clk_count[7]_net_1 ), .C(spi_clk_count_1_sqmuxa), .Y(
        spi_clk_count_n7));
    XA1 \msrxp_frames_RNO[1]  (.A(\msrxp_frames[0]_net_1 ), .B(
        \msrxp_frames[1]_net_1 ), .C(un1_sresetn_4_i), .Y(
        \msrxp_frames_4[1] ));
    OR2 SYNC1_msrxp_pktsel_RNO (.A(mtx_pktsel_net_1), .B(
        stxs_pktsel_net_1), .Y(msrxs_pktsel));
    MX2 \stxs_datareg_RNO_0[4]  (.A(\txfifo_datadelay[3]_net_1 ), .B(
        \stxs_datareg[3]_net_1 ), .S(stxs_bitcnt_0_sqmuxa), .Y(N_383));
    OA1A stxs_txzeros_RNO (.A(stxs_state_net_1), .B(
        stxs_checkorun_1_sqmuxa), .C(clock_rx_fe), .Y(N_709));
    DFN1E1C1 stxs_midbit (.D(stxs_midbit_3), .CLK(GLA), .CLR(
        ssel_rx_q2_RNIBQH6_net_1), .E(clock_rx_fe), .Q(
        stxs_midbit_net_1));
    MX2 \stxs_datareg_RNO[4]  (.A(N_383), .B(tx_fifo_data_out[4]), .S(
        un1_stxs_datareg_2_sqmuxa), .Y(\stxs_datareg_10[4] ));
    NOR3A stxs_txzeros_RNIQ1IN (.A(spi_data_out_iv_0_tz), .B(SPIMODE), 
        .C(stxs_txzeros_net_1), .Y(spi_data_out_iv_0));
    OA1C mtx_pktsel_RNO (.A(N_63), .B(mtx_holdsel_net_1), .C(SPISS_2_0)
        , .Y(N_27_1));
    AO1A mtx_alldone_RNIQ5TR (.A(SPIMODE), .B(msrxp_alldone_net_1), .C(
        mtx_alldone_net_1), .Y(tx_done));
    DFN1C0 \spi_clk_count[1]  (.D(spi_clk_count_n1), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\spi_clk_count[1]_net_1 ));
    AO1 mtx_first_RNO_0 (.A(un1_mtx_alldone_2_sqmuxa_2_i_a2_0_0), .B(
        \txfifo_dhold_dec[0] ), .C(un1_mtx_alldone_2_sqmuxa_2_i_0), .Y(
        N_43));
    DFN1E1C0 mtx_pktsel (.D(N_27_1), .CLK(GLA), .CLR(COREABC_0_PRESETN)
        , .E(N_45), .Q(mtx_pktsel_net_1));
    NOR2A \msrxp_frames_RNO[0]  (.A(un1_sresetn_4_i), .B(
        \msrxp_frames[0]_net_1 ), .Y(\msrxp_frames_4[0] ));
    AO1A msrxs_first_RNO (.A(SPIMODE), .B(stxs_first_net_1), .C(
        mtx_firstrx_net_1), .Y(msrxs_first_2));
    DFN1C0 \txfifo_datadelay[2]  (.D(tx_fifo_data_out[2]), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\txfifo_datadelay[2]_net_1 ));
    MX2 \stxs_datareg_RNO_0[1]  (.A(\txfifo_datadelay[0]_net_1 ), .B(
        \stxs_datareg[0]_net_1 ), .S(stxs_bitcnt_0_sqmuxa), .Y(N_380));
    DFN1C0 \mtx_state[1]  (.D(\mtx_state_RNO[1]_net_1 ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\mtx_state[1]_net_1 ));
    OR3 mtx_rxbusy_RNIGDN01 (.A(mtx_busy_net_1), .B(mtx_rxbusy_net_1), 
        .C(stxs_state_net_1), .Y(active_0_1));
    NOR2B \stxs_bitcnt_RNIO1A41[2]  (.A(stxs_bitcnt_c1), .B(
        \stxs_bitcnt[2]_net_1 ), .Y(stxs_bitcnt_c2));
    DFN1C0 mtx_fiforead (.D(mtx_lastframe_1_sqmuxa), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(mtx_fiforead_net_1));
    XA1 \msrxp_frames_RNO[2]  (.A(\msrxp_frames[2]_net_1 ), .B(CO1), 
        .C(un1_sresetn_4_i), .Y(\msrxp_frames_4[2] ));
    AO1 stxs_state_RNO (.A(stxs_state4), .B(clock_rx_fe), .C(
        stxs_state_net_1), .Y(stxs_state_RNO_net_1));
    NOR2A \mtx_state_RNO_1[0]  (.A(\mtx_state[0]_net_1 ), .B(
        spi_clk_tick_net_1), .Y(N_77));
    NOR2 \mtx_state_RNIC3SP[4]  (.A(un1_mtx_bitsel_0_sqmuxa), .B(N_47), 
        .Y(N_79));
    DFN1C0 \txfifo_datadelay[1]  (.D(tx_fifo_data_out[1]), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\txfifo_datadelay[1]_net_1 ));
    DFN1E1C0 \msrxs_datain[0]  (.D(spi_di_mux), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(msrxs_datain_0_sqmuxa_1), .Q(
        rx_fifo_data_in[0]));
    DFN1C0 \txfifo_datadelay[7]  (.D(tx_fifo_data_out[7]), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\txfifo_datadelay[7]_net_1 ));
    DFN1C0 msrxp_alldone (.D(msrxp_alldone_4), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(msrxp_alldone_net_1));
    DFN1P0 SYNC3_stxp_dataerr (.D(SYNC2_stxp_dataerr_i), .CLK(GLA), 
        .PRE(COREABC_0_PRESETN), .Q(SYNC3_stxp_dataerr_i_0));
    AX1B \mtx_bitsel_RNO[3]  (.A(N_415), .B(mtx_bitsel_c2), .C(N_430), 
        .Y(N_694));
    XOR2 \clk_div_val_reg_RNIQA3C[7]  (.A(\spi_clk_count[7]_net_1 ), 
        .B(\clk_div_val_reg[7]_net_1 ), .Y(spi_clk_nextd4_7));
    NOR2B \spi_clk_count_RNI5MEF[4]  (.A(spi_clk_count_c3), .B(
        \spi_clk_count[4]_net_1 ), .Y(spi_clk_count_c4));
    NOR3A \stxs_bitcnt_RNIQ3A41[4]  (.A(\stxs_bitcnt[0]_net_1 ), .B(
        \stxs_bitcnt[1]_net_1 ), .C(\stxs_bitcnt[4]_net_1 ), .Y(
        stxs_midbit_2_1));
    DFN1C0 clock_rx_q2 (.D(clock_rx_q1_net_1), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(clock_rx_q2_net_1));
    DFN1E0C1 \stxs_datareg[6]  (.D(\stxs_datareg_10[6] ), .CLK(GLA), 
        .CLR(N_707_0), .E(stxs_datareg_1_sqmuxa_2), .Q(
        \stxs_datareg[6]_net_1 ));
    DFN1E1C0 \mtx_datahold[2]  (.D(tx_fifo_data_out[2]), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .E(mtx_fiforead_0_sqmuxa), .Q(
        \mtx_datahold[2]_net_1 ));
    DFN1C0 \txfifo_datadelay[6]  (.D(tx_fifo_data_out[6]), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\txfifo_datadelay[6]_net_1 ));
    NOR3A mtx_holdsel_RNO (.A(\txfifo_dhold_dec[0] ), .B(
        mtx_lastframe_net_1), .C(mtx_consecutive_net_1), .Y(
        mtx_state_1_sqmuxa_1));
    DFN1E1C1 stxs_txzeros (.D(stxs_state_net_1), .CLK(GLA), .CLR(
        ssel_rx_q2_RNIBQH6_net_1), .E(N_709), .Q(stxs_txzeros_net_1));
    NOR3A \mtx_state_RNO_1[5]  (.A(\mtx_state[5]_net_1 ), .B(
        spi_clk_tick_net_1), .C(SPISS_2_0), .Y(N_70));
    DFN1C0 SYNC2_stxp_dataerr_inst_1 (.D(SYNC1_stxp_dataerr_net_1), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .Q(SYNC2_stxp_dataerr));
    AO1 stxs_state_RNIRTDM1 (.A(un1_stxs_bitsel_1), .B(
        stxs_state_net_1), .C(un1_stxs_strobetx14_2), .Y(
        un1_stxs_datareg_2_sqmuxa));
    NOR2 \stxs_bitcnt_RNIJP6O[2]  (.A(\stxs_bitcnt[3]_net_1 ), .B(
        \stxs_bitcnt[2]_net_1 ), .Y(stxs_datareg5_3));
    NOR2 \mtx_bitsel_RNI1U4N[3]  (.A(\mtx_bitsel[3]_net_1 ), .B(
        \mtx_bitsel[4]_net_1 ), .Y(\txfifo_data_m_3[4] ));
    OR3B cfg_enable_P1_RNII4B11 (.A(cfg_enable), .B(
        cfg_enable_P1_net_1), .C(tx_fifo_empty), .Y(N_52));
    NOR2A \spi_clk_count_RNO[0]  (.A(spi_clk_count_1_sqmuxa), .B(
        \spi_clk_count[0]_net_1 ), .Y(spi_clk_count_n0));
    NOR3 spi_clk_tick_RNO (.A(spi_clk_nextd4_NE_4), .B(
        spi_clk_nextd4_NE_5), .C(SPISS_2_0), .Y(spi_clk_tick_4));
    NOR2A mtx_holdsel_RNI4L08 (.A(N_47), .B(mtx_holdsel_net_1), .Y(
        N_29));
    XNOR2 \mtx_bitsel_RNO_0[4]  (.A(\mtx_bitsel[4]_net_1 ), .B(
        mtx_bitsel_c3), .Y(N_695_tz));
    MX2 \stxs_datareg_RNI9G47[7]  (.A(\stxs_datareg[7]_net_1 ), .B(
        \txfifo_datadelay[7]_net_1 ), .S(stxs_direct_net_1), .Y(
        spi_data_out_iv_0_tz));
    AOI1B \mtx_state_RNO_1[1]  (.A(\mtx_state[0]_net_1 ), .B(N_52), .C(
        \mtx_state_ns_i_0_a2_0[1] ), .Y(N_74));
    NOR3B stxs_dataerr_RNI9O6F2_0 (.A(stxs_datareg5_3), .B(
        stxs_midbit_2_1), .C(stxs_strobetx5), .Y(
        stxs_checkorun_1_sqmuxa));
    DFN1E1C0 \mtx_bitsel[4]  (.D(N_695_i), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(mtx_bitsele), .Q(\mtx_bitsel[4]_net_1 ));
    OA1 msrxp_alldone_RNO (.A(mtx_lastframe_net_1), .B(
        stxp_lastframe_net_1), .C(msrxp_alldone_0_sqmuxa), .Y(
        msrxp_alldone_4));
    DFN1E1C1 \stxs_bitsel[1]  (.D(N_697), .CLK(GLA), .CLR(N_707_0), .E(
        stxs_bitsele), .Q(\stxs_bitsel[1]_net_1 ));
    NOR2A \mtx_bitsel_RNIVR4N[4]  (.A(\mtx_bitsel[1]_net_1 ), .B(
        \mtx_bitsel[4]_net_1 ), .Y(txfifo_dhold_dec_2_0));
    INV SYNC3_stxp_strobetx_RNO (.A(SYNC2_stxp_strobetx_net_1), .Y(
        SYNC2_stxp_strobetx_i));
    NOR3C stxs_dataerr_RNI9O6F2 (.A(stxs_datareg5_3), .B(
        stxs_midbit_2_1), .C(stxs_strobetx5), .Y(
        stxs_checkorun_0_sqmuxa));
    INV rx_alldone_RNO (.A(msrxp_alldone_net_1), .Y(msrxp_alldone_i));
    NOR3C mtx_spi_data_out_RNO_4 (.A(\txfifo_data_m_3[4] ), .B(
        \txfifo_data_m_0[4] ), .C(tx_fifo_data_out[4]), .Y(
        \txfifo_data_m[4] ));
    NOR2B stxs_state_RNI1SDT1 (.A(\un1_stxs_state4[0] ), .B(
        clock_rx_fe), .Y(stxs_pktsel_0_sqmuxa));
    DFN1C0 mtx_firstrx (.D(mtx_first_net_1), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(mtx_firstrx_net_1));
    AO1C msrxs_strobe_RNO (.A(msrxs_first5), .B(
        msrxs_strobe_1_sqmuxa_0), .C(clock_rx_re), .Y(
        un1_msrxs_datain_1_sqmuxa_1));
    NOR2A stxp_lastframe_RNO (.A(tx_fifo_last_out), .B(SPIMODE), .Y(
        stxp_lastframe_5));
    DFN1E1C1 \stxs_bitcnt[4]  (.D(stxs_bitcnt_n4), .CLK(GLA), .CLR(
        ssel_rx_q2_RNIBQH6_net_1), .E(clock_rx_fe), .Q(
        \stxs_bitcnt[4]_net_1 ));
    NOR3C \mtx_state_RNO_0[0]  (.A(spi_clk_tick_net_1), .B(
        \mtx_state[1]_net_1 ), .C(N_52), .Y(N_76));
    XO1 \clk_div_val_reg_RNICD6O[4]  (.A(\spi_clk_count[4]_net_1 ), .B(
        \clk_div_val_reg[4]_net_1 ), .C(spi_clk_nextd4_6), .Y(
        spi_clk_nextd4_NE_1));
    NOR3A \mtx_state_RNO_3[3]  (.A(spi_clk_tick_net_1), .B(
        \mtx_state[2]_net_1 ), .C(\mtx_state[4]_net_1 ), .Y(N_73));
    DFN1E1C1 \stxs_bitsel[2]  (.D(N_698), .CLK(GLA), .CLR(N_707_0), .E(
        stxs_bitsele), .Q(\stxs_bitsel[2]_net_1 ));
    NOR2A \mtx_bitsel_RNIGBN21[4]  (.A(N_561_3), .B(
        \mtx_bitsel[4]_net_1 ), .Y(N_94));
    DFN1E1C0 \msrxs_shiftreg[3]  (.D(\msrxs_shiftreg_5[3] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .E(clock_rx_re), .Q(
        \msrxs_shiftreg[3]_net_1 ));
    DFN1E1C0 \mtx_datahold[0]  (.D(tx_fifo_data_out[0]), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .E(mtx_fiforead_0_sqmuxa), .Q(
        \mtx_datahold[0]_net_1 ));
    MX2 \stxs_datareg_RNO_0[5]  (.A(\txfifo_datadelay[4]_net_1 ), .B(
        \stxs_datareg[4]_net_1 ), .S(stxs_bitcnt_0_sqmuxa), .Y(N_384));
    NOR3C mtx_spi_data_out_RNO_3 (.A(\txfifo_data_m_2[6] ), .B(
        \mtx_bitsel[0]_net_1 ), .C(\txfifo_data_m_3[4] ), .Y(
        \txfifo_data_m_1[7] ));
    DFN1E0C0 mtx_busy (.D(\mtx_state[2]_net_1 ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_61), .Q(mtx_busy_net_1));
    OR2A \mtx_state_RNILF5O[4]  (.A(\mtx_state[4]_net_1 ), .B(N_50), 
        .Y(un1_mtx_bitsel_0_sqmuxa));
    DFN1E1C0 mtx_consecutive (.D(mtx_consecutive_0_sqmuxa), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .E(un1_sresetn_10), .Q(
        mtx_consecutive_net_1));
    DFN1C0 \mtx_state[4]  (.D(\mtx_state_RNO[4]_net_1 ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\mtx_state[4]_net_1 ));
    NOR2B mtx_re_q2_RNILHVH (.A(mtx_re_q1_net_1), .B(mtx_re_q2_i_0), 
        .Y(mtx_re_d));
    OR2 mtx_pktsel_RNO_1 (.A(\mtx_state[5]_net_1 ), .B(N_47), .Y(N_58));
    XA1 \spi_clk_count_RNO[2]  (.A(\spi_clk_count[2]_net_1 ), .B(
        spi_clk_count_c1), .C(spi_clk_count_1_sqmuxa), .Y(
        spi_clk_count_n2));
    NOR2A \mtx_bitsel_RNIVH1I2_0[0]  (.A(N_702), .B(
        \txfifo_dhold_dec[2] ), .Y(mtx_lastframe_1_sqmuxa));
    DFN1E1C0 \clk_div_val_reg[0]  (.D(clk_div_val[0]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_47), .Q(\clk_div_val_reg[0]_net_1 ));
    DFN1C0 SYNC2_stxp_strobetx (.D(SYNC1_stxp_strobetx_net_1), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .Q(SYNC2_stxp_strobetx_net_1));
    XA1 \stxs_bitcnt_RNO[3]  (.A(stxs_bitcnt_c2), .B(
        \stxs_bitcnt[3]_net_1 ), .C(stxs_bitcnt_0_sqmuxa), .Y(
        stxs_bitcnt_n3));
    AO1 mtx_spi_data_out_RNIF5IB1 (.A(mtx_spi_data_out_net_1), .B(
        SPIMODE), .C(spi_data_out_iv_0), .Y(SPISDO_c));
    DFN1E0C1 \stxs_datareg[2]  (.D(\stxs_datareg_10[2] ), .CLK(GLA), 
        .CLR(N_707_0), .E(stxs_datareg_1_sqmuxa_2), .Q(
        \stxs_datareg[2]_net_1 ));
    NOR2A stx_async_reset_ok_RNO (.A(cfg_enable), .B(SPIMODE), .Y(
        stx_async_reset_ok_2));
    DFN1E1P0 \clk_div_val_reg[2]  (.D(clk_div_val[2]), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .E(N_47), .Q(\clk_div_val_reg[2]_net_1 ));
    AOI1B stxs_strobetx_RNO_0 (.A(stxs_strobetx_2_sqmuxa_2), .B(
        stxs_strobetx_2_sqmuxa_1), .C(clock_rx_fe), .Y(N_710));
    OR2A spi_clk_tick_RNI62AN (.A(spi_clk_tick_net_1), .B(SPISS_2_0), 
        .Y(N_50));
    AO1A mtx_rxbusy_RNI335J1 (.A(tx_fifo_empty), .B(SPIMODE), .C(
        active_0_1), .Y(active));
    DFN1P0 SYNC2_msrxp_strobe (.D(SYNC1_msrxp_strobe_net_1), .CLK(GLA), 
        .PRE(COREABC_0_PRESETN), .Q(SYNC2_msrxp_strobe_net_1));
    DFN1E0C1 \stxs_datareg[7]  (.D(\stxs_datareg_10[7] ), .CLK(GLA), 
        .CLR(N_707_0), .E(stxs_datareg_1_sqmuxa_2), .Q(
        \stxs_datareg[7]_net_1 ));
    OR2A \stxs_bitsel_RNO[0]  (.A(\stxs_bitsel[0]_net_1 ), .B(
        stxs_pktsel_0_sqmuxa), .Y(N_696));
    DFN1C0 \mtx_state[5]  (.D(\mtx_state_ns[5] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\mtx_state[5]_net_1 ));
    DFN1E1C0 \msrxs_datain[5]  (.D(\msrxs_shiftreg[4]_net_1 ), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(msrxs_datain_0_sqmuxa_1), .Q(
        rx_fifo_data_in[5]));
    DFN1C0 data_rx_q2 (.D(data_rx_q1_net_1), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(data_rx_q2_net_1));
    NOR2A stxs_checkorun_RNO_0 (.A(stxs_state_net_1), .B(
        stxs_checkorun_net_1), .Y(stxs_checkorun_i_m_0));
    NOR2A msrxp_pktend_RNO (.A(SYNC3_msrxp_pktsel_net_1), .B(
        un1_sresetn_4_i), .Y(msrxp_pktend5));
    NOR2 \mtx_state_RNO_4[3]  (.A(\mtx_state[3]_net_1 ), .B(
        spi_clk_tick_net_1), .Y(N_72));
    NOR2B rx_cmdsize_RNO_3 (.A(rx_fifo_write), .B(un1_sresetn_4_i), .Y(
        rx_cmdsize_4_0));
    DFN1C0 mtx_re_q1 (.D(mtx_re_net_1), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(mtx_re_q1_net_1));
    DFN1C0 clock_rx_q1 (.D(clock_rx_mux1), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(clock_rx_q1_net_1));
    MX2 \stxs_datareg_RNO_0[2]  (.A(\txfifo_datadelay[1]_net_1 ), .B(
        \stxs_datareg[1]_net_1 ), .S(stxs_bitcnt_0_sqmuxa), .Y(N_381));
    MX2 \stxs_datareg_RNO[3]  (.A(N_382), .B(tx_fifo_data_out[3]), .S(
        un1_stxs_datareg_2_sqmuxa), .Y(\stxs_datareg_10[3] ));
    DFN1E1C1 \stxs_bitcnt[2]  (.D(stxs_bitcnt_n2), .CLK(GLA), .CLR(
        ssel_rx_q2_RNIBQH6_net_1), .E(clock_rx_fe), .Q(
        \stxs_bitcnt[2]_net_1 ));
    DFN1C0 mtx_alldone (.D(mtx_oen_0_sqmuxa), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(mtx_alldone_net_1));
    DFN1C0 SYNC1_stxp_strobetx (.D(stxs_strobetx_net_1), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(SYNC1_stxp_strobetx_net_1));
    NOR3C mtx_spi_data_out_RNO_8 (.A(\txfifo_data_m_3[4] ), .B(
        \txfifo_data_m_0[5] ), .C(tx_fifo_data_out[5]), .Y(
        \txfifo_data_m[5] ));
    NOR2A \mtx_bitsel_RNO[4]  (.A(N_695_tz), .B(N_415), .Y(N_695_i));
    DFN1C0 msrxp_strobe (.D(msrxp_alldone_0_sqmuxa), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(rx_fifo_write));
    NOR2A cfg_enable_P1_RNI9O131 (.A(N_47), .B(N_52), .Y(N_101));
    XA1 \spi_clk_count_RNO[6]  (.A(spi_clk_count_c5), .B(
        \spi_clk_count[6]_net_1 ), .C(spi_clk_count_1_sqmuxa), .Y(
        spi_clk_count_n6));
    XOR2 \clk_div_val_reg_RNIM63C[5]  (.A(\clk_div_val_reg[5]_net_1 ), 
        .B(\spi_clk_count[5]_net_1 ), .Y(spi_clk_nextd4_5));
    DFN1E1P1 stxs_direct (.D(stxs_state_i), .CLK(GLA), .PRE(N_707_0), 
        .E(clock_rx_fe), .Q(stxs_direct_net_1));
    XA1 \spi_clk_count_RNO[5]  (.A(spi_clk_count_c4), .B(
        \spi_clk_count[5]_net_1 ), .C(spi_clk_count_1_sqmuxa), .Y(
        spi_clk_count_n5));
    DFN1E1C0 \msrxs_shiftreg[6]  (.D(\msrxs_shiftreg_5[6] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .E(clock_rx_re), .Q(
        \msrxs_shiftreg[6]_net_1 ));
    NOR2B stxs_dataerr_RNO_0 (.A(stxs_checkorun_net_1), .B(
        stxs_state_net_1), .Y(stxs_checkorun_m_0));
    OR2 \mtx_state_RNIEKK16[4]  (.A(N_53), .B(N_98), .Y(N_415));
    
endmodule


module spi_fifo_8s_20s_5_1(
       CoreAPB3_0_APBmslave0_PWDATA,
       CoreAPB3_0_APBmslave0_PWDATA_0,
       tx_fifo_data_out,
       tx_fifo_last_in,
       tx_fifo_last_out,
       tx_fifo_write,
       tx_fifo_read,
       tx_fifo_full,
       fiforsttx,
       tx_fifo_empty,
       tx_fifo_empty_i,
       COREABC_0_PRESETN,
       GLA
    );
input  [7:0] CoreAPB3_0_APBmslave0_PWDATA;
input  [7:0] CoreAPB3_0_APBmslave0_PWDATA_0;
output [7:0] tx_fifo_data_out;
input  tx_fifo_last_in;
output tx_fifo_last_out;
input  tx_fifo_write;
input  tx_fifo_read;
output tx_fifo_full;
input  fiforsttx;
output tx_fifo_empty;
output tx_fifo_empty_i;
input  COREABC_0_PRESETN;
input  GLA;

    wire \rd_pointer_q_0[1]_net_1 , \rd_pointer_q_3[1] , 
        \rd_pointer_q[0]_net_1 , \rd_pointer_q_0[0] , 
        \DWACT_ADD_CI_0_g_array_2[0] , \DWACT_ADD_CI_0_g_array_1[0] , 
        \DWACT_ADD_CI_0_pog_array_1[0] , 
        \DWACT_ADD_CI_0_g_array_2_0[0] , 
        \DWACT_ADD_CI_0_g_array_1_0[0] , 
        \DWACT_ADD_CI_0_pog_array_1_0[0] , 
        \DWACT_ADD_CI_0_g_array_2_1[0] , 
        \DWACT_ADD_CI_0_g_array_1_1[0] , 
        \DWACT_ADD_CI_0_pog_array_1_1[0] , \DWACT_ADD_CI_0_TMP[0] , 
        \counter_q[1]_net_1 , \DWACT_ADD_CI_0_g_array_12[0] , 
        \counter_q[2]_net_1 , \DWACT_ADD_CI_0_g_array_12_1[0] , 
        \counter_q[4]_net_1 , \DWACT_ADD_CI_0_TMP_0[0] , 
        \rd_pointer_q[1]_net_1 , \DWACT_ADD_CI_0_g_array_12_0[0] , 
        \rd_pointer_q[2]_net_1 , \DWACT_ADD_CI_0_TMP_1[0] , 
        \wr_pointer_q[1]_net_1 , \DWACT_ADD_CI_0_g_array_12_2[0] , 
        \wr_pointer_q[2]_net_1 , m12_0, \counter_d[2] , N_39, 
        awe19_0_a2_0_0, \wr_pointer_q[4]_net_1 , 
        \un22_fifo_mem_d_2[19] , un1_data_out_dx_19_1, 
        \rd_pointer_q[4]_net_1 , \rd_pointer_q[3]_net_1 , 
        un22_fifo_mem_d_19_0, \wr_pointer_q[0]_net_1 , awe16, N_65, 
        N_65_0, N_60, N_36, full_out_2, N_51, N_48, N_42, N_58, 
        counter_d_0_sqmuxa_1_1, awe18, awe17, \un1_data_out_dx[19] , 
        \rd_pointer_q_3[0] , \DWACT_ADD_CI_0_partial_sum[0] , N_56_mux, 
        I_18_0, \rd_pointer_q_3[2] , I_22_0, \rd_pointer_q_3[3] , 
        I_21_0, \rd_pointer_q_3[4] , I_20_0, N_224, ram0_1, ram1_1, 
        N_226, ram0_3, ram1_3, N_229, ram0_6, ram1_6, N_233, ram2_1, 
        ram3_1, N_235, ram2_3, ram3_3, N_238, ram2_6, ram3_6, N_242, 
        N_244, N_247, N_251, ram4_1, ram5_1, N_253, ram4_3, ram5_3, 
        N_256, ram4_6, ram5_6, N_260, ram6_1, ram7_1, N_262, ram6_3, 
        ram7_3, N_265, ram6_6, ram7_6, N_271, N_274, N_280, N_283, 
        N_287, ram8_1, ram9_1, N_289, ram8_3, ram9_3, N_292, ram8_6, 
        ram9_6, N_296, ram10_1, ram11_1, N_298, ram10_3, ram11_3, 
        N_301, ram10_6, ram11_6, N_305, N_307, N_310, N_314, ram12_1, 
        ram13_1, N_316, ram12_3, ram13_3, N_319, ram12_6, ram13_6, 
        N_323, ram14_1, ram15_1, N_325, ram14_3, ram15_3, N_328, 
        ram14_6, ram15_6, N_334, N_337, N_343, N_346, N_352, N_355, 
        N_364, ram16_6, ram17_6, N_373, ram18_6, ram19_6, N_382, awe15, 
        N_59, N_66, awe14, awe13, N_57, awe12, awe11, N_62, awe10, 
        awe9, awe8, awe7, N_61, awe4, awe3, awe0, 
        \wr_pointer_q[3]_net_1 , N_56, rd_pointer_d_1_sqmuxa_2, N_347, 
        N_311, N_338, N_320, N_329, ram14_7, ram15_7, ram12_7, ram13_7, 
        N_293, N_302, ram10_7, ram11_7, ram8_7, ram9_7, N_284, N_248, 
        N_275, N_257, N_266, ram6_7, ram7_7, ram4_7, ram5_7, N_230, 
        N_239, ram2_7, ram3_7, ram0_7, ram1_7, N_357, N_384, N_353, 
        N_380, N_366, N_375, N_362, N_371, ram18_8, ram19_8, ram18_4, 
        ram19_4, ram16_8, ram17_8, ram16_4, ram17_4, N_285, N_348, 
        N_281, N_344, N_312, N_339, N_308, N_335, N_342, N_306, N_333, 
        N_321, N_330, N_317, N_326, N_315, N_324, ram14_8, ram15_8, 
        ram14_4, ram15_4, ram14_2, ram15_2, ram12_8, ram13_8, ram12_4, 
        ram13_4, ram12_2, ram13_2, N_294, N_303, N_290, N_299, N_288, 
        N_297, ram10_8, ram11_8, ram10_4, ram11_4, ram10_2, ram11_2, 
        ram8_8, ram9_8, ram8_4, ram9_4, ram8_2, ram9_2, N_249, N_276, 
        N_245, N_272, N_258, N_267, N_254, N_263, ram6_8, ram7_8, 
        ram6_4, ram7_4, N_261, ram6_2, ram7_2, ram4_8, ram5_8, ram4_4, 
        ram5_4, N_252, ram4_2, ram5_2, N_231, N_240, N_227, N_236, 
        N_243, N_225, N_234, ram2_8, ram3_8, ram2_4, ram3_4, ram2_2, 
        ram3_2, ram0_8, ram1_8, ram0_4, ram1_4, ram0_2, ram1_2, N_356, 
        N_365, ram16_7, ram17_7, N_374, ram18_7, ram19_7, N_383, N_354, 
        N_381, N_379, N_351, N_378, N_350, N_377, N_363, N_372, N_361, 
        N_370, N_360, N_369, N_359, N_368, ram18_5, ram19_5, ram18_3, 
        ram19_3, ram18_2, ram19_2, ram18_1, ram19_1, ram16_5, ram17_5, 
        ram16_3, ram17_3, ram16_2, ram17_2, ram16_1, ram17_1, N_282, 
        N_345, N_279, N_278, N_341, N_309, N_336, N_332, N_318, N_327, 
        ram14_5, ram15_5, ram12_5, ram13_5, N_291, N_300, ram10_5, 
        ram11_5, ram8_5, ram9_5, N_246, N_273, N_270, N_269, N_255, 
        N_264, ram6_5, ram7_5, ram4_5, ram5_5, N_228, N_237, ram2_5, 
        ram3_5, ram0_5, ram1_5, \wr_pointer_q_3[0] , 
        \DWACT_ADD_CI_0_partial_sum_0[0] , N_58_mux, 
        \wr_pointer_q_3[1] , I_18, \wr_pointer_q_3[2] , I_22, 
        \wr_pointer_q_3[3] , I_21, \wr_pointer_q_3[4] , I_20, N_45, 
        \counter_d[4] , \counter_d[1] , \counter_d[0] , \counter_d[5] , 
        \counter_d[3] , N_27_0, \un1_counter_q0[5] , 
        \un1_counter_q1[5] , \un1_counter_q0[4] , \un1_counter_q1[4] , 
        \un1_counter_q0[3] , \un1_counter_q1[3] , \un1_counter_q0[2] , 
        \un1_counter_q1[2] , \un1_counter_q0[1] , \un1_counter_q1[1] , 
        \DWACT_ADD_CI_0_partial_sum_1[0] , 
        \DWACT_ADD_CI_0_partial_sum_2[0] , wr_pointer_d_1_sqmuxa_1, 
        empty_out_2, awe19, awe1, awe2, awe5, awe6, \fifo_mem_q[8] , 
        N_349, N_376, N_358, N_367, ram18_0, ram19_0, ram16_0, ram17_0, 
        N_277, N_340, N_304, N_331, N_313, N_322, ram14_0, ram15_0, 
        ram12_0, ram13_0, N_286, N_295, ram10_0, ram11_0, ram8_0, 
        ram9_0, N_241, N_268, N_250, N_259, ram6_0, ram7_0, ram4_0, 
        ram5_0, N_223, N_232, ram2_0, ram3_0, ram0_0, ram1_0, 
        \counter_q[0]_net_1 , \counter_q[3]_net_1 , 
        \counter_q[5]_net_1 , \DWACT_ADD_CI_0_pog_array_1_2[0] , 
        \DWACT_ADD_CI_0_pog_array_0_1[0] , 
        \DWACT_ADD_CI_0_pog_array_0_2[0] , 
        \DWACT_ADD_CI_0_g_array_2_2[0] , 
        \DWACT_ADD_CI_0_g_array_1_2[0] , 
        \DWACT_ADD_CI_0_g_array_1_1_0[0] , 
        \DWACT_ADD_CI_0_g_array_0_2[0] , 
        \DWACT_ADD_CI_0_g_array_0_3[0] , 
        \DWACT_ADD_CI_0_g_array_12_1_0[0] , 
        \DWACT_ADD_CI_0_pog_array_0_3[0] , 
        \DWACT_ADD_CI_0_g_array_0_4[0] , 
        \DWACT_ADD_CI_0_g_array_12_3[0] , 
        \DWACT_ADD_CI_0_pog_array_0[0] , \DWACT_ADD_CI_0_TMP_2[0] , 
        \DWACT_ADD_CI_0_g_array_0_1[0] , 
        \DWACT_ADD_CI_0_partial_sum[5] , 
        \DWACT_ADD_CI_0_partial_sum[1] , 
        \DWACT_ADD_CI_0_partial_sum[2] , 
        \DWACT_ADD_CI_0_partial_sum[3] , 
        \DWACT_ADD_CI_0_partial_sum[4] , GND, VCC;
    
    AND2 un1_wr_pointer_q_I_28 (.A(\wr_pointer_q[2]_net_1 ), .B(
        \wr_pointer_q[3]_net_1 ), .Y(\DWACT_ADD_CI_0_pog_array_1_1[0] )
        );
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[4]), .CLK(GLA), .E(awe2), .Q(
        ram2_5));
    DFN1P0 empty_out (.D(empty_out_2), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .Q(tx_fifo_empty));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[4]), .CLK(GLA), .E(awe14), .Q(
        ram14_5));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIMD3Q5[4]  (.A(N_281), .B(N_344)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_353));
    NOR2A fifo_mem_q_awe11_0_a2_0 (.A(\wr_pointer_q[3]_net_1 ), .B(
        \wr_pointer_q[2]_net_1 ), .Y(N_62));
    NOR2B un1_counter_q_1_I_28 (.A(\DWACT_ADD_CI_0_g_array_1[0] ), .B(
        \counter_q[2]_net_1 ), .Y(\DWACT_ADD_CI_0_g_array_12[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[6]), .CLK(GLA), .E(awe7), .Q(
        ram7_7));
    NOR3A \rd_pointer_q_RNIL0EE[4]  (.A(\rd_pointer_q[4]_net_1 ), .B(
        \rd_pointer_q[3]_net_1 ), .C(\rd_pointer_q[2]_net_1 ), .Y(
        un1_data_out_dx_19_1));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[0]), .CLK(GLA), .E(awe2), .Q(
        ram2_1));
    NOR3A fifo_mem_q_awe16_0_a2 (.A(N_65), .B(\wr_pointer_q[0]_net_1 ), 
        .C(\wr_pointer_q[1]_net_1 ), .Y(awe16));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIKS4Q2[8]  (.A(N_312), .B(
        N_339), .S(\rd_pointer_q[2]_net_1 ), .Y(N_348));
    XOR2 un1_rd_pointer_q_I_18 (.A(\rd_pointer_q[1]_net_1 ), .B(
        \DWACT_ADD_CI_0_TMP_0[0] ), .Y(I_18_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[5]), .CLK(GLA), .E(awe8), .Q(
        ram8_6));
    XOR2 un1_wr_pointer_q_I_16 (.A(\wr_pointer_q[0]_net_1 ), .B(
        wr_pointer_d_1_sqmuxa_1), .Y(\DWACT_ADD_CI_0_partial_sum_0[0] )
        );
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIBLJ9[5]  (.A(ram0_5), .B(
        ram1_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_228));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIFPRB1[5]  (.A(N_255), .B(N_264)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_273));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI3DJ9[1]  (.A(ram0_1), .B(
        ram1_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_224));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNICK4Q2[7]  (.A(N_311), .B(
        N_338), .S(\rd_pointer_q[2]_net_1 ), .Y(N_347));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIKQ2Q2[0]  (.A(N_304), .B(
        N_331), .S(\rd_pointer_q[2]_net_1 ), .Y(N_340));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[6]), .CLK(GLA), .E(awe2), .Q(
        ram2_7));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIHJ4B[4]  (.A(ram4_4), .B(
        ram5_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_254));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[5]), .CLK(GLA), .E(awe19), .Q(
        ram19_6));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[3]), .CLK(GLA), .E(awe3), .Q(
        ram3_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNIJEKK[4]  (.A(ram14_4), .B(
        ram15_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_326));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[3]), .CLK(GLA), .E(awe19), .Q(
        ram19_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNICAGP2[8]  (.A(N_249), .B(N_276)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_285));
    XOR2 un1_counter_q_0_I_19 (.A(\counter_q[5]_net_1 ), .B(N_56), .Y(
        \DWACT_ADD_CI_0_partial_sum[5] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[3]), .CLK(GLA), .E(awe4), .Q(
        ram4_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNI201F1[7]  (.A(N_320), .B(
        N_329), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_338));
    NOR3C \wr_pointer_q_RNIAI6G[4]  (.A(\wr_pointer_q[0]_net_1 ), .B(
        \wr_pointer_q[1]_net_1 ), .C(\wr_pointer_q[4]_net_1 ), .Y(
        un22_fifo_mem_d_19_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[0]  (.D(tx_fifo_last_in), 
        .CLK(GLA), .E(awe16), .Q(ram16_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIFURJ[4]  (.A(ram12_4), .B(
        ram13_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_317));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNI9FAF7[5]  (.A(N_354), .B(
        N_381), .S(\rd_pointer_q[4]_net_1 ), .Y(tx_fifo_data_out[4]));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[0]), .CLK(GLA), .E(awe10), .Q(
        ram10_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNISC961[5]  (.A(N_291), .B(N_300)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_309));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI2LFA1[2]  (.A(N_225), .B(N_234)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_243));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[3]), .CLK(GLA), .E(awe6), .Q(
        ram6_4));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[0]  (.D(tx_fifo_last_in), 
        .CLK(GLA), .E(awe13), .Q(ram13_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI6S1Q5[1]  (.A(N_278), .B(N_341)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_350));
    XOR2 un1_counter_q_1_I_24 (.A(\counter_q[1]_net_1 ), .B(
        \DWACT_ADD_CI_0_TMP[0] ), .Y(\un1_counter_q1[1] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIHOCL[1]  (.A(ram16_1), .B(
        ram17_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_359));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNIHCKK[3]  (.A(ram14_3), .B(
        ram15_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_325));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[0]  (.D(tx_fifo_last_in), .CLK(
        GLA), .E(awe3), .Q(ram3_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIBVBG1[1]  (.A(N_359), .B(
        N_368), .S(\rd_pointer_q[1]_net_1 ), .Y(N_377));
    NOR2 \counter_q_RNO[4]  (.A(N_39), .B(fiforsttx), .Y(
        \counter_d[4] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[7]), .CLK(GLA), .E(awe5), .Q(
        ram5_8));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNILN4B[6]  (.A(ram4_6), .B(
        ram5_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_256));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNI8O861[0]  (.A(N_286), .B(N_295)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_304));
    AND2 un1_counter_q_0_I_35 (.A(\DWACT_ADD_CI_0_pog_array_0_1[0] ), 
        .B(\DWACT_ADD_CI_0_pog_array_0_2[0] ), .Y(
        \DWACT_ADD_CI_0_pog_array_1_2[0] ));
    NOR2A \rd_pointer_q_RNO[4]  (.A(I_20_0), .B(N_56_mux), .Y(
        \rd_pointer_q_3[4] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[0]  (.D(tx_fifo_last_in), .CLK(
        GLA), .E(awe4), .Q(ram4_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIKR3Q2[4]  (.A(N_308), .B(
        N_335), .S(\rd_pointer_q[2]_net_1 ), .Y(N_344));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIF3CG1[2]  (.A(N_360), .B(
        N_369), .S(\rd_pointer_q[1]_net_1 ), .Y(N_378));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIB5Q81[8]  (.A(N_231), .B(N_240)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_249));
    CLKINT \rd_pointer_q_RNI4TP4[0]  (.A(\rd_pointer_q_0[0] ), .Y(
        \rd_pointer_q[0]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[3]), .CLK(GLA), .E(awe1), .Q(
        ram1_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNI4L961[7]  (.A(N_293), .B(N_302)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_311));
    DFN1C0 \counter_q[4]  (.D(\counter_d[4] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\counter_q[4]_net_1 ));
    XOR2 un1_counter_q_0_I_26 (.A(\DWACT_ADD_CI_0_partial_sum[5] ), .B(
        \DWACT_ADD_CI_0_g_array_12_1_0[0] ), .Y(\un1_counter_q0[5] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[0]  (.D(tx_fifo_last_in), .CLK(
        GLA), .E(awe6), .Q(ram6_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIJ95R2[3]  (.A(N_244), .B(N_271)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_280));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[5]), .CLK(GLA), .E(awe18), .Q(
        ram18_6));
    DFN1C0 \wr_pointer_q[4]  (.D(\wr_pointer_q_3[4] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\wr_pointer_q[4]_net_1 ));
    MX2C m38 (.A(\un1_counter_q0[4] ), .B(\un1_counter_q1[4] ), .S(
        tx_fifo_write), .Y(N_39));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNIL3TR[4]  (.A(ram6_4), .B(
        ram7_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_263));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIPS7F7[1]  (.A(N_350), .B(
        N_377), .S(\rd_pointer_q[4]_net_1 ), .Y(tx_fifo_data_out[0]));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNI169F7[3]  (.A(N_352), .B(
        N_379), .S(\rd_pointer_q[4]_net_1 ), .Y(tx_fifo_data_out[2]));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNIFAKK[2]  (.A(ram14_2), .B(
        ram15_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_324));
    DFN1C0 \counter_q[2]  (.D(\counter_d[2] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\counter_q[2]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[3]), .CLK(GLA), .E(awe18), .Q(
        ram18_4));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[2]), .CLK(GLA), .E(awe0), .Q(
        ram0_3));
    XOR2 un1_counter_q_0_I_11 (.A(\counter_q[3]_net_1 ), .B(N_56), .Y(
        \DWACT_ADD_CI_0_pog_array_0_2[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[0]  (.D(tx_fifo_last_in), .CLK(
        GLA), .E(awe1), .Q(ram1_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNIFI3J[6]  (.A(ram10_6), .B(
        ram11_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_301));
    NOR3B fifo_mem_q_awe17_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(N_65), 
        .C(\wr_pointer_q[1]_net_1 ), .Y(awe17));
    NOR2A \rd_pointer_q_RNO[3]  (.A(I_21_0), .B(N_56_mux), .Y(
        \rd_pointer_q_3[3] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[3]), .CLK(GLA), .E(awe7), .Q(
        ram7_4));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[5]), .CLK(GLA), .E(awe9), .Q(
        ram9_6));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIBD4B[1]  (.A(ram4_1), .B(
        ram5_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_251));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNIJ1TR[3]  (.A(ram6_3), .B(
        ram7_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_262));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[0]), .CLK(GLA), .E(awe14), .Q(
        ram14_1));
    NOR2 m2 (.A(N_45), .B(fiforsttx), .Y(\counter_d[2] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[4]), .CLK(GLA), .E(awe8), .Q(
        ram8_5));
    NOR2A \rd_pointer_q_RNIDF326[1]  (.A(I_18_0), .B(N_56_mux), .Y(
        \rd_pointer_q_3[1] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[0]), .CLK(GLA), .E(awe8), .Q(
        ram8_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIUGFA1[1]  (.A(N_224), .B(N_233)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_242));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[3]), .CLK(GLA), .E(awe2), .Q(
        ram2_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNINUCL[4]  (.A(ram16_4), .B(
        ram17_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_362));
    NOR3C fifo_mem_q_awe19_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(
        \wr_pointer_q[1]_net_1 ), .C(N_65), .Y(awe19));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[5]), .CLK(GLA), .E(awe11), .Q(
        ram11_6));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[0]  (.D(tx_fifo_last_in), .CLK(
        GLA), .E(awe7), .Q(ram7_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[3]), .CLK(GLA), .E(awe11), .Q(
        ram11_4));
    DFN1C0 \wr_pointer_q[1]  (.D(\wr_pointer_q_3[1] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\wr_pointer_q[1]_net_1 ));
    MX2C m41 (.A(\un1_counter_q0[3] ), .B(\un1_counter_q1[3] ), .S(
        tx_fifo_write), .Y(N_42));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[0]  (.D(tx_fifo_last_in), 
        .CLK(GLA), .E(awe19), .Q(ram19_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNIJM3J[8]  (.A(ram10_8), .B(
        ram11_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_303));
    XOR2 un1_counter_q_1_I_17 (.A(\counter_q[0]_net_1 ), .B(
        counter_d_0_sqmuxa_1_1), .Y(\DWACT_ADD_CI_0_partial_sum_2[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[6]), .CLK(GLA), .E(awe8), .Q(
        ram8_7));
    XOR2 un1_wr_pointer_q_I_22 (.A(\wr_pointer_q[2]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_1_1[0] ), .Y(I_22));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[7]), .CLK(GLA), .E(awe12), .Q(
        ram12_8));
    AO1 un1_counter_q_0_I_27 (.A(\DWACT_ADD_CI_0_pog_array_0[0] ), .B(
        \DWACT_ADD_CI_0_TMP_2[0] ), .C(\DWACT_ADD_CI_0_g_array_0_1[0] )
        , .Y(\DWACT_ADD_CI_0_g_array_1_2[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[0]  (.D(tx_fifo_last_in), .CLK(
        GLA), .E(awe2), .Q(ram2_0));
    XOR2 un1_rd_pointer_q_I_16 (.A(\rd_pointer_q[0]_net_1 ), .B(
        rd_pointer_d_1_sqmuxa_2), .Y(\DWACT_ADD_CI_0_partial_sum[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIFH4B[3]  (.A(ram4_3), .B(
        ram5_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_253));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI9B4B[0]  (.A(ram4_0), .B(
        ram5_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_250));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNINBCG1[4]  (.A(N_362), .B(
        N_371), .S(\rd_pointer_q[1]_net_1 ), .Y(N_380));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[1]), .CLK(GLA), .E(awe12), .Q(
        ram12_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[1]), .CLK(GLA), .E(awe0), .Q(
        ram0_2));
    MX2C m35 (.A(\un1_counter_q0[5] ), .B(\un1_counter_q1[5] ), .S(
        tx_fifo_write), .Y(N_36));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[5]), .CLK(GLA), .E(awe15), .Q(
        ram15_6));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIK4961[3]  (.A(N_289), .B(N_298)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_307));
    DFN1C0 \counter_q[1]  (.D(\counter_d[1] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\counter_q[1]_net_1 ));
    AND2 un1_counter_q_0_I_5 (.A(\counter_q[1]_net_1 ), .B(N_56), .Y(
        \DWACT_ADD_CI_0_g_array_0_1[0] ));
    XOR2 un1_counter_q_0_I_20 (.A(\counter_q[4]_net_1 ), .B(N_56), .Y(
        \DWACT_ADD_CI_0_partial_sum[4] ));
    DFN1C0 \wr_pointer_q[0]  (.D(\wr_pointer_q_3[0] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\wr_pointer_q[0]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[3]), .CLK(GLA), .E(awe15), .Q(
        ram15_4));
    NOR3B fifo_mem_q_awe12_0_a2 (.A(N_57), .B(N_66), .C(
        \wr_pointer_q[0]_net_1 ), .Y(awe12));
    AND2 un1_counter_q_0_I_1 (.A(\counter_q[0]_net_1 ), .B(N_56), .Y(
        \DWACT_ADD_CI_0_TMP_2[0] ));
    GND GND_i (.Y(GND));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[0]  (.D(tx_fifo_last_in), 
        .CLK(GLA), .E(awe18), .Q(ram18_0));
    AND2 un1_counter_q_0_I_9 (.A(\counter_q[3]_net_1 ), .B(N_56), .Y(
        \DWACT_ADD_CI_0_g_array_0_3[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIP0DL[5]  (.A(ram16_5), .B(
        ram17_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_363));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNINMEO5[7]  (.A(N_284), .B(N_347)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_356));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIT4DL[7]  (.A(ram16_7), .B(
        ram17_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_365));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI6T2Q5[3]  (.A(N_280), .B(N_343)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_352));
    NOR3 full_out_RNI8D7S1 (.A(fiforsttx), .B(tx_fifo_full), .C(
        tx_fifo_read), .Y(counter_d_0_sqmuxa_1_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIM4MD7[8]  (.A(N_357), .B(
        N_384), .S(\rd_pointer_q[4]_net_1 ), .Y(tx_fifo_data_out[7]));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[4]), .CLK(GLA), .E(awe9), .Q(
        ram9_5));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNILSCL[3]  (.A(ram16_3), .B(
        ram17_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_361));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[5]), .CLK(GLA), .E(awe17), .Q(
        ram17_6));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI3Q5R2[5]  (.A(N_246), .B(N_273)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_282));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNISPFP2[6]  (.A(N_247), .B(N_274)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_283));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNITBTR[8]  (.A(ram6_8), .B(
        ram7_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_267));
    NOR2A \rd_pointer_q_RNO[2]  (.A(I_22_0), .B(N_56_mux), .Y(
        \rd_pointer_q_3[2] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[3]), .CLK(GLA), .E(awe17), .Q(
        ram17_4));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[0]), .CLK(GLA), .E(awe9), .Q(
        ram9_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI7HRB1[3]  (.A(N_253), .B(N_262)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_271));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[7]), .CLK(GLA), .E(awe16), .Q(
        ram16_8));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNITNLC[6]  (.A(ram8_6), .B(
        ram9_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_292));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[2]), .CLK(GLA), .E(awe3), .Q(
        ram3_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNID8KK[1]  (.A(ram14_1), .B(
        ram15_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_323));
    NOR2B fifo_mem_q_awe15_0_a2_1 (.A(\wr_pointer_q[2]_net_1 ), .B(
        \wr_pointer_q[3]_net_1 ), .Y(N_66));
    XOR2 un1_counter_q_0_I_22 (.A(\DWACT_ADD_CI_0_partial_sum[3] ), .B(
        \DWACT_ADD_CI_0_g_array_12_3[0] ), .Y(\un1_counter_q0[3] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIJ65M[0]  (.A(ram18_0), .B(
        ram19_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_367));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNI9ORJ[1]  (.A(ram12_1), .B(
        ram13_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_314));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIMB1Q5[0]  (.A(N_277), .B(N_340)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_349));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[2]), .CLK(GLA), .E(awe4), .Q(
        ram4_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[1]), .CLK(GLA), .E(awe16), .Q(
        ram16_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[7]), .CLK(GLA), .E(awe13), .Q(
        ram13_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[5]), .CLK(GLA), .E(awe5), .Q(
        ram5_6));
    NOR2 \counter_q_RNO[1]  (.A(N_48), .B(fiforsttx), .Y(
        \counter_d[1] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[0]  (.D(tx_fifo_last_in), 
        .CLK(GLA), .E(awe11), .Q(ram11_0));
    NOR2A \wr_pointer_q_RNO[2]  (.A(I_22), .B(N_58_mux), .Y(
        \wr_pointer_q_3[2] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[6]), .CLK(GLA), .E(awe9), .Q(
        ram9_7));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNI8P961[8]  (.A(N_294), .B(N_303)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_312));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[1]), .CLK(GLA), .E(awe13), .Q(
        ram13_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[3]), .CLK(GLA), .E(awe8), .Q(
        ram8_4));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[2]), .CLK(GLA), .E(awe6), .Q(
        ram6_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIH0SJ[5]  (.A(ram12_5), .B(
        ram13_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_318));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIRLLC[5]  (.A(ram8_5), .B(
        ram9_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_291));
    NOR3C fifo_mem_q_awe15_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(N_59), 
        .C(N_66), .Y(awe15));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIQCFA1[0]  (.A(N_223), .B(N_232)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_241));
    NOR2B fifo_mem_q_awe19_0_a2_0 (.A(awe19_0_a2_0_0), .B(N_58), .Y(
        N_65));
    NOR3C full_out_RNO (.A(m12_0), .B(N_60), .C(N_36), .Y(full_out_2));
    XOR2 un1_counter_q_1_I_26 (.A(\counter_q[5]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_12_1[0] ), .Y(\un1_counter_q1[5] ));
    AO1 empty_out_RNO (.A(N_65_0), .B(N_45), .C(fiforsttx), .Y(
        empty_out_2));
    AND2 un1_counter_q_1_I_35 (.A(\counter_q[2]_net_1 ), .B(
        \counter_q[3]_net_1 ), .Y(\DWACT_ADD_CI_0_pog_array_1[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNI7A3J[2]  (.A(ram10_2), .B(
        ram11_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_297));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[6]), .CLK(GLA), .E(awe12), .Q(
        ram12_7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[2]), .CLK(GLA), .E(awe1), .Q(
        ram1_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIIF0F1[3]  (.A(N_316), .B(
        N_325), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_334));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIRFCG1[5]  (.A(N_363), .B(
        N_372), .S(\rd_pointer_q[1]_net_1 ), .Y(N_381));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNI587F7[0]  (.A(N_349), .B(
        N_376), .S(\rd_pointer_q[4]_net_1 ), .Y(\fifo_mem_q[8] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[5]), .CLK(GLA), .E(awe10), .Q(
        ram10_6));
    NOR3B fifo_mem_q_awe6_0_a2 (.A(N_59), .B(N_61), .C(
        \wr_pointer_q[0]_net_1 ), .Y(awe6));
    NOR3C fifo_mem_q_awe1_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(N_57), 
        .C(\un22_fifo_mem_d_2[19] ), .Y(awe1));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[0]  (.D(tx_fifo_last_in), .CLK(
        GLA), .E(awe8), .Q(ram8_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIVJCG1[6]  (.A(N_364), .B(
        N_373), .S(\rd_pointer_q[1]_net_1 ), .Y(N_382));
    XOR2 un1_counter_q_0_I_23 (.A(\DWACT_ADD_CI_0_partial_sum[2] ), .B(
        \DWACT_ADD_CI_0_g_array_1_2[0] ), .Y(\un1_counter_q0[2] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIN1SB1[7]  (.A(N_257), .B(N_266)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_275));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI3TP81[6]  (.A(N_229), .B(N_238)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_247));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[3]), .CLK(GLA), .E(awe10), .Q(
        ram10_4));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[0]  (.D(tx_fifo_last_in), 
        .CLK(GLA), .E(awe15), .Q(ram15_0));
    AND2 un1_counter_q_0_I_6 (.A(\counter_q[2]_net_1 ), .B(N_56), .Y(
        \DWACT_ADD_CI_0_g_array_0_2[0] ));
    DFN1C0 \rd_pointer_q_0[1]  (.D(\rd_pointer_q_3[1] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\rd_pointer_q_0[1]_net_1 ));
    DFN1C0 \counter_q[5]  (.D(\counter_d[5] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\counter_q[5]_net_1 ));
    NOR2B un1_wr_pointer_q_I_26 (.A(\DWACT_ADD_CI_0_g_array_1_1[0] ), 
        .B(\DWACT_ADD_CI_0_pog_array_1_1[0] ), .Y(
        \DWACT_ADD_CI_0_g_array_2_1[0] ));
    NOR2A \wr_pointer_q_RNO[3]  (.A(I_21), .B(N_58_mux), .Y(
        \wr_pointer_q_3[3] ));
    VCC VCC_i (.Y(VCC));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[1]), .CLK(GLA), .E(awe3), .Q(
        ram3_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[7]), .CLK(GLA), .E(awe0), .Q(
        ram0_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[2]), .CLK(GLA), .E(awe7), .Q(
        ram7_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNIHVSR[2]  (.A(ram6_2), .B(
        ram7_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_261));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[2]), .CLK(GLA), .E(awe12), .Q(
        ram12_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIG0961[2]  (.A(N_288), .B(N_297)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_306));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[1]), .CLK(GLA), .E(awe4), .Q(
        ram4_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIV6DL[8]  (.A(ram16_8), .B(
        ram17_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_366));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNIH7CQ[6]  (.A(ram2_6), .B(
        ram3_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_238));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNIR9TR[7]  (.A(ram6_7), .B(
        ram7_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_266));
    NOR3C fifo_mem_q_awe9_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(N_57), 
        .C(N_62), .Y(awe9));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIO8961[4]  (.A(N_290), .B(N_299)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_308));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[1]), .CLK(GLA), .E(awe6), .Q(
        ram6_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNI9VBQ[2]  (.A(ram2_2), .B(
        ram3_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_234));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[2]), .CLK(GLA), .E(awe2), .Q(
        ram2_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[7]), .CLK(GLA), .E(awe19), .Q(
        ram19_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[0]  (.D(tx_fifo_last_in), 
        .CLK(GLA), .E(awe17), .Q(ram17_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIN6SJ[8]  (.A(ram12_8), .B(
        ram13_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_321));
    XOR2 un1_rd_pointer_q_I_21 (.A(\rd_pointer_q[3]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_12_0[0] ), .Y(I_21_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[1]), .CLK(GLA), .E(awe19), .Q(
        ram19_2));
    NOR2B un1_counter_q_1_I_27 (.A(\DWACT_ADD_CI_0_TMP[0] ), .B(
        \counter_q[1]_net_1 ), .Y(\DWACT_ADD_CI_0_g_array_1[0] ));
    AO1 un1_counter_q_0_I_30 (.A(\DWACT_ADD_CI_0_pog_array_0_2[0] ), 
        .B(\DWACT_ADD_CI_0_g_array_0_2[0] ), .C(
        \DWACT_ADD_CI_0_g_array_0_3[0] ), .Y(
        \DWACT_ADD_CI_0_g_array_1_1_0[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNI7RBG1[0]  (.A(N_358), .B(
        N_367), .S(\rd_pointer_q[1]_net_1 ), .Y(N_376));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[4]), .CLK(GLA), .E(awe12), .Q(
        ram12_5));
    XOR2 un1_counter_q_0_I_18 (.A(\counter_q[3]_net_1 ), .B(N_56), .Y(
        \DWACT_ADD_CI_0_partial_sum[3] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[5]), .CLK(GLA), .E(awe14), .Q(
        ram14_6));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[6]), .CLK(GLA), .E(awe16), .Q(
        ram16_7));
    AO1 un1_counter_q_0_I_29 (.A(\DWACT_ADD_CI_0_pog_array_0_3[0] ), 
        .B(\DWACT_ADD_CI_0_g_array_2_2[0] ), .C(
        \DWACT_ADD_CI_0_g_array_0_4[0] ), .Y(
        \DWACT_ADD_CI_0_g_array_12_1_0[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[1]), .CLK(GLA), .E(awe1), .Q(
        ram1_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIMJ0F1[4]  (.A(N_317), .B(
        N_326), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_335));
    NOR3B fifo_mem_q_awe10_0_a2 (.A(N_59), .B(N_62), .C(
        \wr_pointer_q[0]_net_1 ), .Y(awe10));
    DFN1C0 \rd_pointer_q[4]  (.D(\rd_pointer_q_3[4] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\rd_pointer_q[4]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[4]), .CLK(GLA), .E(awe5), .Q(
        ram5_5));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[3]), .CLK(GLA), .E(awe14), .Q(
        ram14_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNI630F1[0]  (.A(N_313), .B(
        N_322), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_331));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[3]), .CLK(GLA), .E(awe9), .Q(
        ram9_4));
    NOR2A fifo_mem_q_awe7_0_a2_0 (.A(\wr_pointer_q[2]_net_1 ), .B(
        \wr_pointer_q[3]_net_1 ), .Y(N_61));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIPR4B[8]  (.A(ram4_8), .B(
        ram5_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_258));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[6]), .CLK(GLA), .E(awe13), .Q(
        ram13_7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[0]), .CLK(GLA), .E(awe5), .Q(
        ram5_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIDSRJ[3]  (.A(ram12_3), .B(
        ram13_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_316));
    NOR3C fifo_mem_q_awe5_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(N_57), 
        .C(N_61), .Y(awe5));
    NOR2A \wr_pointer_q_RNO[0]  (.A(\DWACT_ADD_CI_0_partial_sum_0[0] ), 
        .B(N_58_mux), .Y(\wr_pointer_q_3[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNIDG3J[5]  (.A(ram10_5), .B(
        ram11_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_300));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIR5SB1[8]  (.A(N_258), .B(N_267)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_276));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[0]  (.D(tx_fifo_last_in), .CLK(
        GLA), .E(awe9), .Q(ram9_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNINHLC[3]  (.A(ram8_3), .B(
        ram9_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_289));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[6]), .CLK(GLA), .E(awe5), .Q(
        ram5_7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[1]), .CLK(GLA), .E(awe7), .Q(
        ram7_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[2]), .CLK(GLA), .E(awe16), .Q(
        ram16_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[7]), .CLK(GLA), .E(awe18), .Q(
        ram18_8));
    NOR3A \rd_pointer_q_RNI2Q7S2[1]  (.A(N_56), .B(fiforsttx), .C(
        \un1_data_out_dx[19] ), .Y(rd_pointer_d_1_sqmuxa_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIJ7CG1[3]  (.A(N_361), .B(
        N_370), .S(\rd_pointer_q[1]_net_1 ), .Y(N_379));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNI0H961[6]  (.A(N_292), .B(N_301)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_310));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[0]  (.D(tx_fifo_last_in), 
        .CLK(GLA), .E(awe10), .Q(ram10_0));
    XOR2 un1_counter_q_0_I_14 (.A(\counter_q[1]_net_1 ), .B(N_56), .Y(
        \DWACT_ADD_CI_0_pog_array_0[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNICS861[1]  (.A(N_287), .B(N_296)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_305));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[1]), .CLK(GLA), .E(awe18), .Q(
        ram18_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[2]), .CLK(GLA), .E(awe13), .Q(
        ram13_3));
    NOR2 \wr_pointer_q_RNIJOPA[3]  (.A(\wr_pointer_q[2]_net_1 ), .B(
        \wr_pointer_q[3]_net_1 ), .Y(\un22_fifo_mem_d_2[19] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[1]), .CLK(GLA), .E(awe2), .Q(
        ram2_2));
    DFN1C0 full_out (.D(full_out_2), .CLK(GLA), .CLR(COREABC_0_PRESETN)
        , .Q(tx_fifo_full));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNIHK3J[7]  (.A(ram10_7), .B(
        ram11_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_302));
    XOR2 un1_counter_q_0_I_21 (.A(\DWACT_ADD_CI_0_partial_sum[4] ), .B(
        \DWACT_ADD_CI_0_g_array_2_2[0] ), .Y(\un1_counter_q0[4] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIRH5R2[4]  (.A(N_245), .B(N_272)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_281));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[4]), .CLK(GLA), .E(awe16), .Q(
        ram16_5));
    XOR2 un1_counter_q_1_I_22 (.A(\counter_q[3]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_12[0] ), .Y(\un1_counter_q1[3] ));
    XOR2 un1_counter_q_0_I_15 (.A(\counter_q[2]_net_1 ), .B(N_56), .Y(
        \DWACT_ADD_CI_0_partial_sum[2] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[4]), .CLK(GLA), .E(awe13), .Q(
        ram13_5));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI3DRB1[2]  (.A(N_252), .B(N_261)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_270));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[7]), .CLK(GLA), .E(awe11), .Q(
        ram11_8));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNI2GLD7[7]  (.A(N_356), .B(
        N_383), .S(\rd_pointer_q[4]_net_1 ), .Y(tx_fifo_data_out[6]));
    NOR2 \counter_q_RNO[0]  (.A(N_51), .B(fiforsttx), .Y(
        \counter_d[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNIFTSR[1]  (.A(ram6_1), .B(
        ram7_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_260));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[7]), .CLK(GLA), .E(awe3), .Q(
        ram3_8));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNIF5CQ[5]  (.A(ram2_5), .B(
        ram3_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_237));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIVI5M[6]  (.A(ram18_6), .B(
        ram19_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_373));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[1]), .CLK(GLA), .E(awe11), .Q(
        ram11_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNI5RBQ[0]  (.A(ram2_0), .B(
        ram3_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_232));
    AO1 un1_counter_q_0_I_33 (.A(\DWACT_ADD_CI_0_pog_array_1_2[0] ), 
        .B(\DWACT_ADD_CI_0_g_array_1_2[0] ), .C(
        \DWACT_ADD_CI_0_g_array_1_1_0[0] ), .Y(
        \DWACT_ADD_CI_0_g_array_2_2[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNILGKK[5]  (.A(ram14_5), .B(
        ram15_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_327));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[7]), .CLK(GLA), .E(awe4), .Q(
        ram4_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[6]), .CLK(GLA), .E(awe19), .Q(
        ram19_7));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNIRMKK[8]  (.A(ram14_8), .B(
        ram15_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_330));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[2]), .CLK(GLA), .E(awe8), .Q(
        ram8_3));
    MX2C m44 (.A(\un1_counter_q0[2] ), .B(\un1_counter_q1[2] ), .S(
        tx_fifo_write), .Y(N_45));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[0]), .CLK(GLA), .E(awe12), .Q(
        ram12_1));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[0]  (.D(tx_fifo_last_in), 
        .CLK(GLA), .E(awe14), .Q(ram14_0));
    DFN1C0 \counter_q[3]  (.D(\counter_d[3] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\counter_q[3]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[7]), .CLK(GLA), .E(awe6), .Q(
        ram6_8));
    XOR2 un1_counter_q_1_I_23 (.A(\counter_q[2]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_1[0] ), .Y(\un1_counter_q1[2] ));
    NOR2A empty_out_RNI184Q7 (.A(\fifo_mem_q[8] ), .B(tx_fifo_empty), 
        .Y(tx_fifo_last_out));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIRG4R2[0]  (.A(N_241), .B(N_268)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_277));
    NOR3B fifo_mem_q_awe8_0_a2 (.A(N_57), .B(N_62), .C(
        \wr_pointer_q[0]_net_1 ), .Y(awe8));
    DFN1C0 \rd_pointer_q[3]  (.D(\rd_pointer_q_3[3] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\rd_pointer_q[3]_net_1 ));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIV8RB1[1]  (.A(N_251), .B(N_260)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_269));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[7]), .CLK(GLA), .E(awe15), .Q(
        ram15_8));
    NOR3B fifo_mem_q_awe0_0_a2 (.A(N_57), .B(\un22_fifo_mem_d_2[19] ), 
        .C(\wr_pointer_q[0]_net_1 ), .Y(awe0));
    XOR2 un1_wr_pointer_q_I_21 (.A(\wr_pointer_q[3]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_12_2[0] ), .Y(I_21));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNIDRSR[0]  (.A(ram6_0), .B(
        ram7_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_259));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[1]), .CLK(GLA), .E(awe15), .Q(
        ram15_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[7]), .CLK(GLA), .E(awe1), .Q(
        ram1_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[2]), .CLK(GLA), .E(awe19), .Q(
        ram19_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[3]), .CLK(GLA), .E(awe5), .Q(
        ram5_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIERKD7[6]  (.A(N_355), .B(
        N_382), .S(\rd_pointer_q[4]_net_1 ), .Y(tx_fifo_data_out[5]));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNI7TBQ[1]  (.A(ram2_1), .B(
        ram3_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_233));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[5]), .CLK(GLA), .E(awe0), .Q(
        ram0_6));
    NOR2B un1_wr_pointer_q_I_24 (.A(\DWACT_ADD_CI_0_g_array_1_1[0] ), 
        .B(\wr_pointer_q[2]_net_1 ), .Y(
        \DWACT_ADD_CI_0_g_array_12_2[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIR4RB1[0]  (.A(N_250), .B(N_259)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_268));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIS34Q2[5]  (.A(N_309), .B(
        N_336), .S(\rd_pointer_q[2]_net_1 ), .Y(N_345));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNI641F1[8]  (.A(N_321), .B(
        N_330), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_339));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIPJLC[4]  (.A(ram8_4), .B(
        ram9_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_290));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNIB6KK[0]  (.A(ram14_0), .B(
        ram15_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_322));
    AND2 un1_counter_q_1_I_1 (.A(\counter_q[0]_net_1 ), .B(
        counter_d_0_sqmuxa_1_1), .Y(\DWACT_ADD_CI_0_TMP[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIA70F1[1]  (.A(N_314), .B(
        N_323), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_332));
    MX2C m50 (.A(\DWACT_ADD_CI_0_partial_sum_1[0] ), .B(
        \DWACT_ADD_CI_0_partial_sum_2[0] ), .S(tx_fifo_write), .Y(N_51)
        );
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNINA5M[2]  (.A(ram18_2), .B(
        ram19_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_369));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[6]), .CLK(GLA), .E(awe18), .Q(
        ram18_7));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI7HJ9[3]  (.A(ram0_3), .B(
        ram1_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_226));
    NOR3C m10_e (.A(N_51), .B(N_48), .C(N_42), .Y(N_60));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI6PFA1[3]  (.A(N_226), .B(N_235)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_244));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[0]  (.D(tx_fifo_last_in), .CLK(
        GLA), .E(awe5), .Q(ram5_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNI363J[0]  (.A(ram10_0), .B(
        ram11_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_295));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[4]), .CLK(GLA), .E(awe19), .Q(
        ram19_5));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIBQRJ[2]  (.A(ram12_2), .B(
        ram13_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_315));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[7]), .CLK(GLA), .E(awe7), .Q(
        ram7_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[7]), .CLK(GLA), .E(awe17), .Q(
        ram17_8));
    NOR2A \wr_pointer_q_RNO[1]  (.A(I_18), .B(N_58_mux), .Y(
        \wr_pointer_q_3[1] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNINP4B[7]  (.A(ram4_7), .B(
        ram5_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_257));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI9JJ9[4]  (.A(ram0_4), .B(
        ram1_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_227));
    NOR3B fifo_mem_q_awe15_0_a2_2 (.A(N_58), .B(
        \wr_pointer_q[1]_net_1 ), .C(\wr_pointer_q[4]_net_1 ), .Y(N_59)
        );
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIL85M[1]  (.A(ram18_1), .B(
        ram19_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_368));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[1]), .CLK(GLA), .E(awe8), .Q(
        ram8_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[1]), .CLK(GLA), .E(awe17), .Q(
        ram17_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNICJ3Q2[3]  (.A(N_307), .B(
        N_334), .S(\rd_pointer_q[2]_net_1 ), .Y(N_343));
    NOR3A fifo_mem_q_awe12_0_a2_1 (.A(N_58), .B(
        \wr_pointer_q[4]_net_1 ), .C(\wr_pointer_q[1]_net_1 ), .Y(N_57)
        );
    NOR2B un1_wr_pointer_q_I_23 (.A(\DWACT_ADD_CI_0_TMP_1[0] ), .B(
        \wr_pointer_q[1]_net_1 ), .Y(\DWACT_ADD_CI_0_g_array_1_1[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIPC5M[3]  (.A(ram18_3), .B(
        ram19_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_370));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[0]), .CLK(GLA), .E(awe16), .Q(
        ram16_1));
    NOR2B un1_counter_q_1_I_29 (.A(\DWACT_ADD_CI_0_g_array_2[0] ), .B(
        \counter_q[4]_net_1 ), .Y(\DWACT_ADD_CI_0_g_array_12_1[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[7]), .CLK(GLA), .E(awe2), .Q(
        ram2_8));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIDF4B[2]  (.A(ram4_2), .B(
        ram5_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_252));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[2]), .CLK(GLA), .E(awe18), .Q(
        ram18_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[0]), .CLK(GLA), .E(awe13), .Q(
        ram13_1));
    XOR2 un1_wr_pointer_q_I_18 (.A(\wr_pointer_q[1]_net_1 ), .B(
        \DWACT_ADD_CI_0_TMP_1[0] ), .Y(I_18));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNI1L5M[7]  (.A(ram18_7), .B(
        ram19_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_374));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI1BJ9[0]  (.A(ram0_0), .B(
        ram1_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_223));
    NOR3B fifo_mem_q_awe4_0_a2 (.A(N_57), .B(N_61), .C(
        \wr_pointer_q[0]_net_1 ), .Y(awe4));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIHBLC[0]  (.A(ram8_0), .B(
        ram9_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_286));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[6]), .CLK(GLA), .E(awe11), .Q(
        ram11_7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[2]), .CLK(GLA), .E(awe9), .Q(
        ram9_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIR2DL[6]  (.A(ram16_6), .B(
        ram17_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_364));
    INV empty_out_RNISVSA (.A(tx_fifo_empty), .Y(tx_fifo_empty_i));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNILBCQ[8]  (.A(ram2_8), .B(
        ram3_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_240));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIDNJ9[6]  (.A(ram0_6), .B(
        ram1_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_229));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[4]), .CLK(GLA), .E(awe18), .Q(
        ram18_5));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[7]), .CLK(GLA), .E(awe10), .Q(
        ram10_8));
    AND2 un1_rd_pointer_q_I_28 (.A(\rd_pointer_q[2]_net_1 ), .B(
        \rd_pointer_q[3]_net_1 ), .Y(\DWACT_ADD_CI_0_pog_array_1_0[0] )
        );
    AND2 un1_wr_pointer_q_I_1 (.A(\wr_pointer_q[0]_net_1 ), .B(
        wr_pointer_d_1_sqmuxa_1), .Y(\DWACT_ADD_CI_0_TMP_1[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[2]), .CLK(GLA), .E(awe11), .Q(
        ram11_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[1]), .CLK(GLA), .E(awe10), .Q(
        ram10_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNIPKKK[7]  (.A(ram14_7), .B(
        ram15_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_329));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNI1SLC[8]  (.A(ram8_8), .B(
        ram9_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_294));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[6]), .CLK(GLA), .E(awe15), .Q(
        ram15_7));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNI583J[1]  (.A(ram10_1), .B(
        ram11_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_296));
    XOR2 un1_counter_q_1_I_21 (.A(\counter_q[4]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_2[0] ), .Y(\un1_counter_q1[4] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[4]), .CLK(GLA), .E(awe0), .Q(
        ram0_5));
    NOR2B full_out_RNIEA9P3 (.A(N_27_0), .B(N_58), .Y(
        wr_pointer_d_1_sqmuxa_1));
    NOR3B fifo_mem_q_awe2_0_a2 (.A(N_59), .B(\un22_fifo_mem_d_2[19] ), 
        .C(\wr_pointer_q[0]_net_1 ), .Y(awe2));
    XOR2 un1_rd_pointer_q_I_20 (.A(\rd_pointer_q[4]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_2_0[0] ), .Y(I_20_0));
    XOR2 un1_counter_q_0_I_16 (.A(\counter_q[1]_net_1 ), .B(N_56), .Y(
        \DWACT_ADD_CI_0_partial_sum[1] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIATFA1[4]  (.A(N_227), .B(N_236)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_245));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI6U3Q5[5]  (.A(N_282), .B(N_345)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_354));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[0]), .CLK(GLA), .E(awe0), .Q(
        ram0_1));
    MX2B full_out_RNIQ3N44 (.A(fiforsttx), .B(N_27_0), .S(N_58), .Y(
        N_58_mux));
    NOR2A empty_out_RNIO4OO1 (.A(tx_fifo_read), .B(tx_fifo_empty), .Y(
        N_56));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNIN5TR[5]  (.A(ram6_5), .B(
        ram7_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_264));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[4]), .CLK(GLA), .E(awe11), .Q(
        ram11_5));
    AO1 \rd_pointer_q_RNI2Q7S2_0[1]  (.A(N_56), .B(
        \un1_data_out_dx[19] ), .C(fiforsttx), .Y(N_56_mux));
    DFN1C0 \counter_q[0]  (.D(\counter_d[0] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\counter_q[0]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[5]), .CLK(GLA), .E(awe3), .Q(
        ram3_6));
    NOR2A \rd_pointer_q_RNO[0]  (.A(\DWACT_ADD_CI_0_partial_sum[0] ), 
        .B(N_56_mux), .Y(\rd_pointer_q_3[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[6]), .CLK(GLA), .E(awe0), .Q(
        ram0_7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[1]), .CLK(GLA), .E(awe9), .Q(
        ram9_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[2]), .CLK(GLA), .E(awe15), .Q(
        ram15_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIUR0F1[6]  (.A(N_319), .B(
        N_328), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_337));
    NOR3C fifo_mem_q_awe7_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(N_59), 
        .C(N_61), .Y(awe7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[5]), .CLK(GLA), .E(awe4), .Q(
        ram4_6));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIBLRB1[4]  (.A(N_254), .B(N_263)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_272));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[0]), .CLK(GLA), .E(awe19), .Q(
        ram19_1));
    DFN1C0 \wr_pointer_q[3]  (.D(\wr_pointer_q_3[3] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\wr_pointer_q[3]_net_1 ));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIE1GA1[5]  (.A(N_228), .B(N_237)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_246));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[6]), .CLK(GLA), .E(awe17), .Q(
        ram17_7));
    NOR2 \counter_q_RNO[5]  (.A(N_36), .B(fiforsttx), .Y(
        \counter_d[5] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIL4SJ[7]  (.A(ram12_7), .B(
        ram13_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_320));
    NOR3B fifo_mem_q_awe18_0_a2 (.A(\wr_pointer_q[1]_net_1 ), .B(N_65), 
        .C(\wr_pointer_q[0]_net_1 ), .Y(awe18));
    NOR2A full_out_RNI56RI2 (.A(tx_fifo_write), .B(tx_fifo_full), .Y(
        N_58));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI71Q81[7]  (.A(N_230), .B(N_239)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_248));
    NOR3C fifo_mem_q_awe13_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(N_57), 
        .C(N_66), .Y(awe13));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[7]), .CLK(GLA), .E(awe14), .Q(
        ram14_8));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNI4C4Q2[6]  (.A(N_310), .B(
        N_337), .S(\rd_pointer_q[2]_net_1 ), .Y(N_346));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[5]), .CLK(GLA), .E(awe6), .Q(
        ram6_6));
    NOR2B un1_counter_q_1_I_33 (.A(\DWACT_ADD_CI_0_g_array_1[0] ), .B(
        \DWACT_ADD_CI_0_pog_array_1[0] ), .Y(
        \DWACT_ADD_CI_0_g_array_2[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNI3N5M[8]  (.A(ram18_8), .B(
        ram19_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_375));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIJ2SJ[6]  (.A(ram12_6), .B(
        ram13_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_319));
    AO1 un1_counter_q_0_I_28 (.A(\DWACT_ADD_CI_0_pog_array_0_1[0] ), 
        .B(\DWACT_ADD_CI_0_g_array_1_2[0] ), .C(
        \DWACT_ADD_CI_0_g_array_0_2[0] ), .Y(
        \DWACT_ADD_CI_0_g_array_12_3[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[1]), .CLK(GLA), .E(awe14), .Q(
        ram14_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI5FJ9[2]  (.A(ram0_2), .B(
        ram1_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_225));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNI7SCG1[8]  (.A(N_366), .B(
        N_375), .S(\rd_pointer_q[1]_net_1 ), .Y(N_384));
    AND2 un1_rd_pointer_q_I_1 (.A(\rd_pointer_q[0]_net_1 ), .B(
        rd_pointer_d_1_sqmuxa_2), .Y(\DWACT_ADD_CI_0_TMP_0[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[4]), .CLK(GLA), .E(awe15), .Q(
        ram15_5));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[7]), .CLK(GLA), .E(awe8), .Q(
        ram8_8));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI77FO5[8]  (.A(N_285), .B(N_348)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_357));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[5]), .CLK(GLA), .E(awe1), .Q(
        ram1_6));
    DFN1C0 \rd_pointer_q[0]  (.D(\rd_pointer_q_3[0] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\rd_pointer_q_0[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIFMCL[0]  (.A(ram16_0), .B(
        ram17_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_358));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[2]), .CLK(GLA), .E(awe17), .Q(
        ram17_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIVPLC[7]  (.A(ram8_7), .B(
        ram9_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_293));
    XOR2 un1_counter_q_0_I_17 (.A(\counter_q[0]_net_1 ), .B(N_56), .Y(
        \DWACT_ADD_CI_0_partial_sum_1[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIEB0F1[2]  (.A(N_315), .B(
        N_324), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_333));
    DFN1C0 \rd_pointer_q[2]  (.D(\rd_pointer_q_3[2] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\rd_pointer_q[2]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[2]), .CLK(GLA), .E(awe5), .Q(
        ram5_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[5]), .CLK(GLA), .E(awe12), .Q(
        ram12_6));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[0]), .CLK(GLA), .E(awe18), .Q(
        ram18_1));
    NOR3C fifo_mem_q_awe11_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(N_59), 
        .C(N_62), .Y(awe11));
    DFN1C0 \wr_pointer_q[2]  (.D(\wr_pointer_q_3[2] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\wr_pointer_q[2]_net_1 ));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNINIKK[6]  (.A(ram14_6), .B(
        ram15_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_328));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[3]), .CLK(GLA), .E(awe12), .Q(
        ram12_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNIJ9CQ[7]  (.A(ram2_7), .B(
        ram3_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_239));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNIB1CQ[3]  (.A(ram2_3), .B(
        ram3_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_235));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[6]), .CLK(GLA), .E(awe10), .Q(
        ram10_7));
    XOR2 un1_wr_pointer_q_I_20 (.A(\wr_pointer_q[4]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_2_1[0] ), .Y(I_20));
    XOR2 un1_counter_q_0_I_10 (.A(\counter_q[2]_net_1 ), .B(N_56), .Y(
        \DWACT_ADD_CI_0_pog_array_0_1[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[5]), .CLK(GLA), .E(awe7), .Q(
        ram7_6));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[4]), .CLK(GLA), .E(awe17), .Q(
        ram17_5));
    XOR2 un1_counter_q_0_I_24 (.A(\DWACT_ADD_CI_0_partial_sum[1] ), .B(
        \DWACT_ADD_CI_0_TMP_2[0] ), .Y(\un1_counter_q0[1] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNITG5M[5]  (.A(ram18_5), .B(
        ram19_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_372));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIFPJ9[7]  (.A(ram0_7), .B(
        ram1_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_230));
    NOR2A full_out_RNO_0 (.A(\counter_d[2] ), .B(N_39), .Y(m12_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIJDLC[1]  (.A(ram8_1), .B(
        ram9_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_287));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNI7MRJ[0]  (.A(ram12_0), .B(
        ram13_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_313));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[5]), .CLK(GLA), .E(awe2), .Q(
        ram2_6));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNID3CQ[4]  (.A(ram2_4), .B(
        ram3_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_236));
    NOR2B un1_rd_pointer_q_I_26 (.A(\DWACT_ADD_CI_0_g_array_1_0[0] ), 
        .B(\DWACT_ADD_CI_0_pog_array_1_0[0] ), .Y(
        \DWACT_ADD_CI_0_g_array_2_0[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[4]), .CLK(GLA), .E(awe3), .Q(
        ram3_5));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNILQ9F7[4]  (.A(N_353), .B(
        N_380), .S(\rd_pointer_q[4]_net_1 ), .Y(tx_fifo_data_out[3]));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[3]), .CLK(GLA), .E(awe0), .Q(
        ram0_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNI3OCG1[7]  (.A(N_365), .B(
        N_374), .S(\rd_pointer_q[1]_net_1 ), .Y(N_383));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[2]), .CLK(GLA), .E(awe10), .Q(
        ram10_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[0]), .CLK(GLA), .E(awe11), .Q(
        ram11_1));
    NOR3B fifo_mem_q_awe14_0_a2 (.A(N_59), .B(N_66), .C(
        \wr_pointer_q[0]_net_1 ), .Y(awe14));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNILFLC[2]  (.A(ram8_2), .B(
        ram9_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_288));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[4]), .CLK(GLA), .E(awe4), .Q(
        ram4_5));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNIBE3J[4]  (.A(ram10_4), .B(
        ram11_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_299));
    DFN1C0 \rd_pointer_q[1]  (.D(\rd_pointer_q_3[1] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\rd_pointer_q[1]_net_1 ));
    MX2C m47 (.A(\un1_counter_q0[1] ), .B(\un1_counter_q1[1] ), .S(
        tx_fifo_write), .Y(N_48));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[0]), .CLK(GLA), .E(awe3), .Q(
        ram3_1));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[0]), .CLK(GLA), .E(awe4), .Q(
        ram4_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIQN0F1[5]  (.A(N_318), .B(
        N_327), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_336));
    NOR2B un1_rd_pointer_q_I_23 (.A(\DWACT_ADD_CI_0_TMP_0[0] ), .B(
        \rd_pointer_q[1]_net_1 ), .Y(\DWACT_ADD_CI_0_g_array_1_0[0] ));
    XOR2 un1_rd_pointer_q_I_22 (.A(\rd_pointer_q[2]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_1_0[0] ), .Y(I_22_0));
    NOR3C \rd_pointer_q_RNIUR1O[1]  (.A(un1_data_out_dx_19_1), .B(
        \rd_pointer_q[1]_net_1 ), .C(\rd_pointer_q[0]_net_1 ), .Y(
        \un1_data_out_dx[19] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[4]), .CLK(GLA), .E(awe6), .Q(
        ram6_5));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[0]  (.D(tx_fifo_last_in), .CLK(
        GLA), .E(awe0), .Q(ram0_0));
    NOR2B fifo_mem_q_awe19_0_a2_0_0 (.A(\wr_pointer_q[4]_net_1 ), .B(
        \un22_fifo_mem_d_2[19] ), .Y(awe19_0_a2_0_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[1]), .CLK(GLA), .E(awe5), .Q(
        ram5_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[6]), .CLK(GLA), .E(awe3), .Q(
        ram3_7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[8]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[7]), .CLK(GLA), .E(awe9), .Q(
        ram9_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[5]), .CLK(GLA), .E(awe16), .Q(
        ram16_6));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[6]), .CLK(GLA), .E(awe14), .Q(
        ram14_7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[0]), .CLK(GLA), .E(awe6), .Q(
        ram6_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNIS23Q2[1]  (.A(N_305), .B(
        N_332), .S(\rd_pointer_q[2]_net_1 ), .Y(N_341));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[4]), .CLK(GLA), .E(awe10), .Q(
        ram10_5));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[6]), .CLK(GLA), .E(awe4), .Q(
        ram4_7));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI3P4R2[1]  (.A(N_242), .B(N_269)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_278));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[3]), .CLK(GLA), .E(awe16), .Q(
        ram16_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIJQCL[2]  (.A(ram16_2), .B(
        ram17_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_360));
    AND2 un1_counter_q_0_I_8 (.A(\counter_q[4]_net_1 ), .B(N_56), .Y(
        \DWACT_ADD_CI_0_g_array_0_4[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[4]), .CLK(GLA), .E(awe1), .Q(
        ram1_5));
    NOR3C fifo_mem_q_awe3_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(N_59), 
        .C(\un22_fifo_mem_d_2[19] ), .Y(awe3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[0]), .CLK(GLA), .E(awe15), .Q(
        ram15_1));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[6]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[5]), .CLK(GLA), .E(awe13), .Q(
        ram13_6));
    MX2 \fifo_mem_q_fifo_mem_q_ram17__RNIDH8F7[2]  (.A(N_351), .B(
        N_378), .S(\rd_pointer_q[4]_net_1 ), .Y(tx_fifo_data_out[1]));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNIP7TR[6]  (.A(ram6_6), .B(
        ram7_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_265));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI76EO5[6]  (.A(N_283), .B(N_346)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_355));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[4]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[3]), .CLK(GLA), .E(awe13), .Q(
        ram13_4));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[6]), .CLK(GLA), .E(awe6), .Q(
        ram6_7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[0]), .CLK(GLA), .E(awe1), .Q(
        ram1_1));
    AOI1 \wr_pointer_q_RNI94E61[4]  (.A(un22_fifo_mem_d_19_0), .B(
        \un22_fifo_mem_d_2[19] ), .C(fiforsttx), .Y(N_27_0));
    NOR2 \counter_q_RNO[3]  (.A(N_42), .B(fiforsttx), .Y(
        \counter_d[3] ));
    NOR3C empty_out_RNO_0 (.A(N_60), .B(N_39), .C(N_36), .Y(N_65_0));
    NOR2A \wr_pointer_q_RNO[4]  (.A(I_20), .B(N_58_mux), .Y(
        \wr_pointer_q_3[4] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIJTRB1[6]  (.A(N_256), .B(N_265)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_274));
    MX2 \fifo_mem_q_fifo_mem_q_ram13__RNI4B3Q2[2]  (.A(N_306), .B(
        N_333), .S(\rd_pointer_q[2]_net_1 ), .Y(N_342));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIRE5M[4]  (.A(ram18_4), .B(
        ram19_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_371));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[3]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[2]), .CLK(GLA), .E(awe14), .Q(
        ram14_3));
    NOR2B un1_rd_pointer_q_I_24 (.A(\DWACT_ADD_CI_0_g_array_1_0[0] ), 
        .B(\rd_pointer_q[2]_net_1 ), .Y(
        \DWACT_ADD_CI_0_g_array_12_0[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIJL4B[5]  (.A(ram4_5), .B(
        ram5_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_255));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[0]  (.D(tx_fifo_last_in), 
        .CLK(GLA), .E(awe12), .Q(ram12_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[7]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[6]), .CLK(GLA), .E(awe1), .Q(
        ram1_7));
    XOR2 un1_counter_q_0_I_13 (.A(\counter_q[4]_net_1 ), .B(N_56), .Y(
        \DWACT_ADD_CI_0_pog_array_0_3[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[5]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[4]), .CLK(GLA), .E(awe7), .Q(
        ram7_5));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIB15R2[2]  (.A(N_243), .B(N_270)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_279));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIMC2Q5[2]  (.A(N_279), .B(N_342)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_351));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA[0]), .CLK(GLA), .E(awe7), .Q(
        ram7_1));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[0]), .CLK(GLA), .E(awe17), .Q(
        ram17_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNI9C3J[3]  (.A(ram10_3), .B(
        ram11_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_298));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNIHRJ9[8]  (.A(ram0_8), .B(
        ram1_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_231));
    MX2 \fifo_mem_q_fifo_mem_q_ram0__RNI42GP2[7]  (.A(N_248), .B(N_275)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_284));
    
endmodule


module spi_fifo_8s_20s_5_0(
       rx_fifo_data_in,
       rx_fifo_data_out,
       fifo_mem_q_0,
       rx_fifo_first_in,
       rx_fifo_read,
       rx_channel_overflow,
       rx_fifo_empty,
       rx_fifo_write,
       fiforstrx,
       COREABC_0_PRESETN,
       GLA
    );
input  [7:0] rx_fifo_data_in;
output [7:0] rx_fifo_data_out;
output fifo_mem_q_0;
input  rx_fifo_first_in;
input  rx_fifo_read;
output rx_channel_overflow;
output rx_fifo_empty;
input  rx_fifo_write;
input  fiforstrx;
input  COREABC_0_PRESETN;
input  GLA;

    wire \rd_pointer_q_0[1]_net_1 , \rd_pointer_q_3[1] , 
        \rd_pointer_q[0]_net_1 , \rd_pointer_q_0[0] , 
        \DWACT_ADD_CI_0_g_array_2[0] , \DWACT_ADD_CI_0_g_array_1[0] , 
        \DWACT_ADD_CI_0_pog_array_1[0] , 
        \DWACT_ADD_CI_0_g_array_2_0[0] , 
        \DWACT_ADD_CI_0_g_array_1_0[0] , 
        \DWACT_ADD_CI_0_pog_array_1_0[0] , 
        \DWACT_ADD_CI_0_g_array_2_1[0] , 
        \DWACT_ADD_CI_0_g_array_1_1[0] , 
        \DWACT_ADD_CI_0_pog_array_1_1[0] , \DWACT_ADD_CI_0_TMP[0] , 
        \counter_q[1]_net_1 , \DWACT_ADD_CI_0_g_array_12[0] , 
        \counter_q[2]_net_1 , \DWACT_ADD_CI_0_g_array_12_1[0] , 
        \counter_q[4]_net_1 , \DWACT_ADD_CI_0_TMP_0[0] , 
        \rd_pointer_q[1]_net_1 , \DWACT_ADD_CI_0_g_array_12_0[0] , 
        \rd_pointer_q[2]_net_1 , \DWACT_ADD_CI_0_TMP_1[0] , 
        \wr_pointer_q[1]_net_1 , \DWACT_ADD_CI_0_g_array_12_2[0] , 
        \wr_pointer_q[2]_net_1 , m12_0, \counter_d[2] , N_37, 
        awe18_0_a2_0, \wr_pointer_q[0]_net_1 , awe17_0_a2_0, 
        awe16_0_a2_0, awe19_0_a2_0_0, \wr_pointer_q[4]_net_1 , 
        \fifo_mem_d[0]_0_sqmuxa , un1_data_out_dx_19_2, 
        un1_data_out_dx_19_0, \rd_pointer_q[4]_net_1 , 
        \rd_pointer_q[3]_net_1 , un22_fifo_mem_d_19_0, awe17, N_65, 
        awe18, awe16, N_59, N_54, N_34, full_out_2, N_49, N_46, N_40, 
        \un22_fifo_mem_d[19] , \un22_fifo_mem_d_2[19] , 
        \rd_pointer_q_3[0] , \DWACT_ADD_CI_0_partial_sum[0] , N_52_mux, 
        I_18_2, \rd_pointer_q_3[2] , I_22_2, \rd_pointer_q_3[3] , 
        I_21_2, \rd_pointer_q_3[4] , I_20_2, \wr_pointer_q_3[0] , 
        \DWACT_ADD_CI_0_partial_sum_0[0] , N_29_0, \wr_pointer_q_3[1] , 
        I_18_1, \wr_pointer_q_3[2] , I_22_1, \wr_pointer_q_3[3] , 
        I_21_1, \wr_pointer_q_3[4] , I_20_1, N_223, ram0_0, ram1_0, 
        N_224, ram0_1, ram1_1, N_225, ram0_2, ram1_2, N_228, ram0_5, 
        ram1_5, N_229, ram0_6, ram1_6, N_231, ram0_8, ram1_8, N_232, 
        ram2_0, ram3_0, N_233, ram2_1, ram3_1, N_234, ram2_2, ram3_2, 
        N_237, ram2_5, ram3_5, N_238, ram2_6, ram3_6, N_240, ram2_8, 
        ram3_8, N_241, N_242, N_246, N_248, N_230, N_239, N_249, N_250, 
        ram4_0, ram5_0, N_251, ram4_1, ram5_1, N_252, ram4_2, ram5_2, 
        N_255, ram4_5, ram5_5, N_256, ram4_6, ram5_6, N_258, ram4_8, 
        ram5_8, N_259, ram6_0, ram7_0, N_260, ram6_1, ram7_1, N_261, 
        ram6_2, ram7_2, N_264, ram6_5, ram7_5, N_265, ram6_6, ram7_6, 
        N_267, ram6_8, ram7_8, N_268, N_269, N_273, N_275, N_257, 
        N_266, N_276, N_278, N_282, N_285, N_286, ram8_0, ram9_0, 
        N_287, ram8_1, ram9_1, N_288, ram8_2, ram9_2, N_291, ram8_5, 
        ram9_5, N_294, ram8_8, ram9_8, N_295, ram10_0, ram11_0, N_296, 
        ram10_1, ram11_1, N_297, ram10_2, ram11_2, N_300, ram10_5, 
        ram11_5, N_303, ram10_8, ram11_8, N_304, N_305, N_309, N_311, 
        N_293, N_302, N_312, N_313, ram12_0, ram13_0, N_314, ram12_1, 
        ram13_1, N_315, ram12_2, ram13_2, N_318, ram12_5, ram13_5, 
        N_321, ram12_8, ram13_8, N_322, ram14_0, ram15_0, N_323, 
        ram14_1, ram15_1, N_324, ram14_2, ram15_2, N_327, ram14_5, 
        ram15_5, N_330, ram14_8, ram15_8, N_331, N_332, N_336, N_338, 
        N_320, N_329, N_339, N_340, N_341, N_345, N_346, N_310, N_337, 
        N_348, N_349, N_277, N_350, N_355, N_283, N_357, N_359, 
        ram16_1, ram17_1, N_363, ram16_5, ram17_5, N_366, ram16_8, 
        ram17_8, N_368, ram18_1, ram19_1, N_372, ram18_5, ram19_5, 
        N_375, ram18_8, ram19_8, N_376, N_358, N_367, N_377, N_382, 
        N_364, N_373, N_384, N_354, N_381, awe15, N_59_0, N_66, awe14, 
        awe11, N_62, awe10, awe9, N_57, awe7, N_61, awe6, awe4, awe3, 
        awe1, awe0, \wr_pointer_q[3]_net_1 , N_43, \counter_d[4] , 
        \counter_d[1] , \counter_d[0] , \counter_d[5] , \counter_d[3] , 
        full_out_net_1, counter_d_0_sqmuxa_1_0, counter_d_0_sqmuxa_2, 
        N_23_0, wr_pointer_d_1_sqmuxa_1, \un1_counter_q0[5] , 
        \un1_counter_q1[5] , \un1_counter_q0[4] , \un1_counter_q1[4] , 
        \un1_counter_q0[3] , \un1_counter_q1[3] , \un1_counter_q0[2] , 
        \un1_counter_q1[2] , \un1_counter_q0[1] , \un1_counter_q1[1] , 
        \DWACT_ADD_CI_0_partial_sum_1[0] , 
        \DWACT_ADD_CI_0_partial_sum_2[0] , N_52, 
        rd_pointer_d_1_sqmuxa_2, empty_out_2, awe19, N_351, N_378, 
        N_360, N_369, ram18_6, ram19_6, N_371, ram18_4, ram19_4, 
        ram18_2, ram19_2, ram18_0, ram19_0, ram16_6, ram17_6, N_362, 
        ram16_4, ram17_4, ram16_0, ram17_0, N_279, N_342, N_344, N_308, 
        N_335, N_306, N_333, N_317, N_326, N_290, N_299, N_247, N_274, 
        N_281, N_245, N_272, N_243, N_270, N_254, N_263, N_227, N_236, 
        N_352, N_379, N_361, N_370, ram18_3, ram19_3, N_280, N_343, 
        N_307, N_334, N_316, N_325, ram14_3, ram15_3, ram12_3, ram13_3, 
        N_289, N_298, ram10_3, ram11_3, ram8_3, ram9_3, N_244, N_271, 
        N_253, N_262, ram6_3, ram7_3, ram4_3, ram5_3, N_226, N_235, 
        N_353, N_380, ram14_4, ram15_4, ram12_4, ram13_4, ram10_4, 
        ram11_4, ram8_4, ram9_4, ram6_4, ram7_4, ram4_4, ram5_4, 
        ram2_4, ram3_4, ram0_4, ram1_4, ram16_3, ram17_3, ram16_2, 
        ram17_2, awe2, ram2_3, ram3_3, ram0_3, ram1_3, N_356, N_284, 
        N_347, N_383, N_365, N_374, awe5, ram18_7, ram19_7, ram16_7, 
        ram17_7, ram14_7, ram15_7, ram12_7, ram13_7, ram10_7, ram11_7, 
        ram8_7, ram9_7, ram6_7, ram7_7, ram4_7, ram5_7, ram2_7, ram3_7, 
        ram0_7, ram1_7, awe12, awe8, awe13, N_319, N_328, ram14_6, 
        ram15_6, ram12_6, ram13_6, N_292, N_301, ram10_6, ram11_6, 
        ram8_6, ram9_6, \counter_q[0]_net_1 , \counter_q[3]_net_1 , 
        \counter_q[5]_net_1 , \DWACT_ADD_CI_0_pog_array_1_2[0] , 
        \DWACT_ADD_CI_0_pog_array_0_1[0] , 
        \DWACT_ADD_CI_0_pog_array_0_2[0] , 
        \DWACT_ADD_CI_0_g_array_2_2[0] , 
        \DWACT_ADD_CI_0_g_array_1_2[0] , 
        \DWACT_ADD_CI_0_g_array_1_1_0[0] , 
        \DWACT_ADD_CI_0_g_array_0_2[0] , 
        \DWACT_ADD_CI_0_g_array_0_3[0] , 
        \DWACT_ADD_CI_0_g_array_12_1_0[0] , 
        \DWACT_ADD_CI_0_pog_array_0_3[0] , 
        \DWACT_ADD_CI_0_g_array_0_4[0] , 
        \DWACT_ADD_CI_0_g_array_12_3[0] , 
        \DWACT_ADD_CI_0_pog_array_0[0] , \DWACT_ADD_CI_0_TMP_2[0] , 
        \DWACT_ADD_CI_0_g_array_0_1[0] , 
        \DWACT_ADD_CI_0_partial_sum[5] , 
        \DWACT_ADD_CI_0_partial_sum[1] , 
        \DWACT_ADD_CI_0_partial_sum[2] , 
        \DWACT_ADD_CI_0_partial_sum[3] , 
        \DWACT_ADD_CI_0_partial_sum[4] , GND, VCC;
    
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNI528J[4]  (.A(ram10_4), .B(
        ram11_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_299));
    AND2 un1_wr_pointer_q_I_28 (.A(\wr_pointer_q[2]_net_1 ), .B(
        \wr_pointer_q[3]_net_1 ), .Y(\DWACT_ADD_CI_0_pog_array_1_1[0] )
        );
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe2), .Q(ram2_5));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNIV6ST[2]  (.A(ram0_2), .B(
        ram1_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_225));
    MX2 \fifo_mem_q_fifo_mem_q_ram16__RNI9AH51[0]  (.A(ram16_0), .B(
        ram17_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_358));
    DFN1P0 empty_out (.D(empty_out_2), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .Q(rx_fifo_empty));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNID5UG[1]  (.A(ram8_1), .B(
        ram9_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_287));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe14), .Q(ram14_5));
    NOR2A fifo_mem_q_awe11_0_a2_0 (.A(\wr_pointer_q[3]_net_1 ), .B(
        \wr_pointer_q[2]_net_1 ), .Y(N_62));
    AO1 un1_counter_q_1_I_28 (.A(\DWACT_ADD_CI_0_pog_array_0_1[0] ), 
        .B(\DWACT_ADD_CI_0_g_array_1_2[0] ), .C(
        \DWACT_ADD_CI_0_g_array_0_2[0] ), .Y(
        \DWACT_ADD_CI_0_g_array_12_3[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe7), .Q(ram7_7));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI4T5I1[2]  (.A(N_252), .B(N_261)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_270));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe2), .Q(ram2_1));
    NOR2B fifo_mem_q_awe16_0_a2 (.A(awe16_0_a2_0), .B(N_65), .Y(awe16));
    XOR2 un1_rd_pointer_q_I_18 (.A(\rd_pointer_q[1]_net_1 ), .B(
        \DWACT_ADD_CI_0_TMP_0[0] ), .Y(I_18_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe8), .Q(ram8_6));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNID2PK[4]  (.A(ram14_4), .B(
        ram15_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_326));
    MX2 \fifo_mem_q_fifo_mem_q_ram12__RNI7G041[3]  (.A(ram12_3), .B(
        ram13_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_316));
    XOR2 un1_wr_pointer_q_I_16 (.A(\wr_pointer_q[0]_net_1 ), .B(
        wr_pointer_d_1_sqmuxa_1), .Y(\DWACT_ADD_CI_0_partial_sum_0[0] )
        );
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNIH4O72[5]  (.A(N_228), .B(N_237)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_246));
    MX2 \fifo_mem_q_fifo_mem_q_ram12__RNI5E041[2]  (.A(ram12_2), .B(
        ram13_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_315));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNIN3601[8]  (.A(ram6_8), .B(
        ram7_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_267));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe2), .Q(ram2_7));
    NOR2A empty_out_RNIVUKU2 (.A(rx_fifo_read), .B(rx_fifo_empty), .Y(
        N_52));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIHHDF[7]  (.A(ram4_7), .B(
        ram5_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_257));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe19), .Q(ram19_6));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe3), .Q(ram3_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNIT4ST[1]  (.A(ram0_1), .B(
        ram1_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_224));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNI9HST[7]  (.A(ram0_7), .B(
        ram1_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_230));
    AND2 un1_counter_q_1_I_8 (.A(\counter_q[4]_net_1 ), .B(
        counter_d_0_sqmuxa_2), .Y(\DWACT_ADD_CI_0_g_array_0_4[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe19), .Q(ram19_4));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe4), .Q(ram4_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram12__RNIDM041[6]  (.A(ram12_6), .B(
        ram13_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_319));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe16), .Q(ram16_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe10), .Q(ram10_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNITP7J[0]  (.A(ram10_0), .B(
        ram11_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_295));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNIFR501[4]  (.A(ram6_4), .B(
        ram7_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_263));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe6), .Q(ram6_4));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe13), .Q(ram13_0));
    XOR2 un1_counter_q_1_I_24 (.A(\DWACT_ADD_CI_0_partial_sum[1] ), .B(
        \DWACT_ADD_CI_0_TMP_2[0] ), .Y(\un1_counter_q1[1] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe3), .Q(ram3_0));
    NOR2 \counter_q_RNO[4]  (.A(N_37), .B(fiforstrx), .Y(
        \counter_d[4] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe5), .Q(ram5_8));
    AND2 un1_counter_q_0_I_35 (.A(\counter_q[2]_net_1 ), .B(
        \counter_q[3]_net_1 ), .Y(\DWACT_ADD_CI_0_pog_array_1[0] ));
    NOR2A \rd_pointer_q_RNO[4]  (.A(I_20_2), .B(N_52_mux), .Y(
        \rd_pointer_q_3[4] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe4), .Q(ram4_0));
    MX2C m45 (.A(\un1_counter_q0[1] ), .B(\un1_counter_q1[1] ), .S(
        rx_fifo_read), .Y(N_46));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIN3DF1[3]  (.A(N_289), .B(N_298)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_307));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNIL1601[7]  (.A(ram6_7), .B(
        ram7_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_266));
    XOR2 un1_counter_q_1_I_16 (.A(\counter_q[1]_net_1 ), .B(
        counter_d_0_sqmuxa_2), .Y(\DWACT_ADD_CI_0_partial_sum[1] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe1), .Q(ram1_4));
    DFN1C0 \counter_q[4]  (.D(\counter_d[4] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\counter_q[4]_net_1 ));
    XOR2 un1_counter_q_0_I_26 (.A(\counter_q[5]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_12_1[0] ), .Y(\un1_counter_q0[5] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe6), .Q(ram6_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe18), .Q(ram18_6));
    DFN1C0 \wr_pointer_q[4]  (.D(\wr_pointer_q_3[4] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\wr_pointer_q[4]_net_1 ));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNID1LU[7]  (.A(ram2_7), .B(
        ram3_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_239));
    DFN1C0 \counter_q[2]  (.D(\counter_d[2] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\counter_q[2]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe18), .Q(ram18_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNI4FCR1[3]  (.A(N_316), .B(
        N_325), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_334));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIJVCF1[2]  (.A(N_288), .B(N_297)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_306));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe0), .Q(ram0_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIFTVL3[1]  (.A(N_305), .B(N_332)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_341));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNI308J[3]  (.A(ram10_3), .B(
        ram11_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_298));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNIO2CR1[0]  (.A(N_313), .B(
        N_322), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_331));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNITV354[0]  (.A(N_241), .B(N_268)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_277));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe1), .Q(ram1_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIC7EU1[1]  (.A(N_359), .B(
        N_368), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_377));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNI1KN72[1]  (.A(N_224), .B(N_233)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_242));
    NOR2B fifo_mem_q_awe17_0_a2 (.A(awe17_0_a2_0), .B(N_65), .Y(awe17));
    NOR2A \rd_pointer_q_RNO[3]  (.A(I_21_2), .B(N_52_mux), .Y(
        \rd_pointer_q_3[3] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe7), .Q(ram7_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNICNCR1[5]  (.A(N_318), .B(
        N_327), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_336));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe9), .Q(ram9_6));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNIS6CR1[1]  (.A(N_314), .B(
        N_323), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_332));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe14), .Q(ram14_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIPV272[8]  (.A(N_366), .B(
        N_375), .S(\rd_pointer_q[1]_net_1 ), .Y(N_384));
    NOR2 m2 (.A(N_43), .B(fiforstrx), .Y(\counter_d[2] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe8), .Q(ram8_5));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIDDDF[5]  (.A(ram4_5), .B(
        ram5_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_255));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNI9UOK[2]  (.A(ram14_2), .B(
        ram15_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_324));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIDG454[2]  (.A(N_243), .B(N_270)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_279));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNIBVKU[6]  (.A(ram2_6), .B(
        ram3_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_238));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe8), .Q(ram8_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNIL8O72[6]  (.A(N_229), .B(N_238)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_247));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe2), .Q(ram2_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNI5ON72[2]  (.A(N_225), .B(N_234)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_243));
    NOR3C fifo_mem_q_awe19_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(
        \wr_pointer_q[1]_net_1 ), .C(N_65), .Y(awe19));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI59554[5]  (.A(N_246), .B(N_273)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_282));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe11), .Q(ram11_6));
    NOR2A fifo_mem_q_awe17_0_a2_0 (.A(\wr_pointer_q[0]_net_1 ), .B(
        \wr_pointer_q[1]_net_1 ), .Y(awe17_0_a2_0));
    MX2C m42 (.A(\un1_counter_q0[2] ), .B(\un1_counter_q1[2] ), .S(
        rx_fifo_read), .Y(N_43));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe7), .Q(ram7_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe11), .Q(ram11_4));
    DFN1C0 \wr_pointer_q[1]  (.D(\wr_pointer_q_3[1] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\wr_pointer_q[1]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe19), .Q(ram19_0));
    NOR3C \wr_pointer_q_RNI46D31[4]  (.A(\wr_pointer_q[0]_net_1 ), .B(
        \wr_pointer_q[1]_net_1 ), .C(\wr_pointer_q[4]_net_1 ), .Y(
        un22_fifo_mem_d_19_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIR7DF1[4]  (.A(N_290), .B(N_299)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_308));
    XOR2 un1_counter_q_1_I_17 (.A(\counter_q[0]_net_1 ), .B(
        counter_d_0_sqmuxa_2), .Y(\DWACT_ADD_CI_0_partial_sum_2[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe8), .Q(ram8_7));
    XOR2 un1_wr_pointer_q_I_22 (.A(\wr_pointer_q[2]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_1_1[0] ), .Y(I_22_1));
    NOR2A \rd_pointer_q_RNIBPDM[4]  (.A(\rd_pointer_q[4]_net_1 ), .B(
        \rd_pointer_q[3]_net_1 ), .Y(un1_data_out_dx_19_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIH9UG[3]  (.A(ram8_3), .B(
        ram9_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_289));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe12), .Q(ram12_8));
    NOR2B un1_counter_q_0_I_27 (.A(\DWACT_ADD_CI_0_TMP[0] ), .B(
        \counter_q[1]_net_1 ), .Y(\DWACT_ADD_CI_0_g_array_1[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIJF1GA[3]  (.A(N_352), .B(
        N_379), .S(\rd_pointer_q[4]_net_1 ), .Y(rx_fifo_data_out[2]));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe2), .Q(ram2_0));
    XOR2 un1_rd_pointer_q_I_16 (.A(\rd_pointer_q[0]_net_1 ), .B(
        rd_pointer_d_1_sqmuxa_2), .Y(\DWACT_ADD_CI_0_partial_sum[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIFFDF[6]  (.A(ram4_6), .B(
        ram5_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_256));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe12), .Q(ram12_2));
    XOR2 un1_counter_q_1_I_10 (.A(\counter_q[2]_net_1 ), .B(
        counter_d_0_sqmuxa_2), .Y(\DWACT_ADD_CI_0_pog_array_0_1[0] ));
    MX2C m33 (.A(\un1_counter_q0[5] ), .B(\un1_counter_q1[5] ), .S(
        rx_fifo_read), .Y(N_34));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNISK5I1[0]  (.A(N_250), .B(N_259)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_268));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNILR272[7]  (.A(N_365), .B(
        N_374), .S(\rd_pointer_q[1]_net_1 ), .Y(N_383));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe0), .Q(ram0_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe15), .Q(ram15_6));
    DFN1C0 \counter_q[1]  (.D(\counter_d[1] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\counter_q[1]_net_1 ));
    DFN1C0 \wr_pointer_q[0]  (.D(\wr_pointer_q_3[0] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\wr_pointer_q[0]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe15), .Q(ram15_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNI7SOK[1]  (.A(ram14_1), .B(
        ram15_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_323));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNILDUG[5]  (.A(ram8_5), .B(
        ram9_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_291));
    NOR3B fifo_mem_q_awe12_0_a2 (.A(N_57), .B(N_66), .C(
        \wr_pointer_q[0]_net_1 ), .Y(awe12));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIB60GA[1]  (.A(N_350), .B(
        N_377), .S(\rd_pointer_q[4]_net_1 ), .Y(rx_fifo_data_out[0]));
    AND2 un1_counter_q_0_I_1 (.A(\counter_q[0]_net_1 ), .B(
        counter_d_0_sqmuxa_1_0), .Y(\DWACT_ADD_CI_0_TMP[0] ));
    GND GND_i (.Y(GND));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIVBDF1[5]  (.A(N_291), .B(N_300)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_309));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe18), .Q(ram18_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram16__RNIHIH51[4]  (.A(ram16_4), .B(
        ram17_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_362));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNIKVCR1[7]  (.A(N_320), .B(
        N_329), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_338));
    NOR2A fifo_mem_q_awe18_0_a2_0 (.A(\wr_pointer_q[1]_net_1 ), .B(
        \wr_pointer_q[0]_net_1 ), .Y(awe18_0_a2_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI816I1[3]  (.A(N_253), .B(N_262)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_271));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe9), .Q(ram9_5));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe17), .Q(ram17_6));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIB3UG[0]  (.A(ram8_0), .B(
        ram9_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_286));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIP4E68[7]  (.A(N_284), .B(N_347)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_356));
    NOR2A \rd_pointer_q_RNO[2]  (.A(I_22_2), .B(N_52_mux), .Y(
        \rd_pointer_q_3[2] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNI19ST[3]  (.A(ram0_3), .B(
        ram1_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_226));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe17), .Q(ram17_4));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe9), .Q(ram9_1));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe16), .Q(ram16_8));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNIVR7J[1]  (.A(ram10_1), .B(
        ram11_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_296));
    NOR2B full_out_RNIGLTB (.A(full_out_net_1), .B(rx_fifo_write), .Y(
        rx_channel_overflow));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIFRCF1[1]  (.A(N_287), .B(N_296)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_305));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe3), .Q(ram3_3));
    NOR2B fifo_mem_q_awe15_0_a2_1 (.A(\wr_pointer_q[3]_net_1 ), .B(
        \wr_pointer_q[2]_net_1 ), .Y(N_66));
    XOR2 un1_counter_q_0_I_22 (.A(\counter_q[3]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_12[0] ), .Y(\un1_counter_q0[3] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe4), .Q(ram4_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe16), .Q(ram16_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIN50M3[2]  (.A(N_306), .B(N_333)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_342));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe13), .Q(ram13_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe5), .Q(ram5_6));
    NOR2 \counter_q_RNO[1]  (.A(N_46), .B(fiforstrx), .Y(
        \counter_d[1] ));
    NOR2A full_out_RNIGLTB_0 (.A(rx_fifo_write), .B(full_out_net_1), 
        .Y(\fifo_mem_d[0]_0_sqmuxa ));
    MX2 \fifo_mem_q_fifo_mem_q_ram16__RNIJKH51[5]  (.A(ram16_5), .B(
        ram17_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_363));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe11), .Q(ram11_0));
    NOR2A \wr_pointer_q_RNO[2]  (.A(I_22_1), .B(N_29_0), .Y(
        \wr_pointer_q_3[2] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe9), .Q(ram9_7));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIVE1M3[7]  (.A(N_311), .B(N_338)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_347));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe13), .Q(ram13_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe8), .Q(ram8_4));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe6), .Q(ram6_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI9JC68[4]  (.A(N_281), .B(N_344)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_353));
    MX2 \fifo_mem_q_fifo_mem_q_ram16__RNIPQH51[8]  (.A(ram16_8), .B(
        ram17_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_366));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNIHT501[5]  (.A(ram6_5), .B(
        ram7_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_264));
    MX2 \fifo_mem_q_fifo_mem_q_ram12__RNIFO041[7]  (.A(ram12_7), .B(
        ram13_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_320));
    NOR3C fifo_mem_q_awe15_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(
        N_59_0), .C(N_66), .Y(awe15));
    NOR2B fifo_mem_q_awe19_0_a2_0 (.A(awe19_0_a2_0_0), .B(
        \un22_fifo_mem_d_2[19] ), .Y(N_65));
    NOR3C full_out_RNO (.A(m12_0), .B(N_54), .C(N_34), .Y(full_out_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIP3D68[5]  (.A(N_282), .B(N_345)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_354));
    XOR2 un1_counter_q_1_I_26 (.A(\DWACT_ADD_CI_0_partial_sum[5] ), .B(
        \DWACT_ADD_CI_0_g_array_12_1_0[0] ), .Y(\un1_counter_q1[5] ));
    AO1 empty_out_RNO (.A(N_59), .B(N_43), .C(fiforstrx), .Y(
        empty_out_2));
    AND2 un1_counter_q_1_I_35 (.A(\DWACT_ADD_CI_0_pog_array_0_1[0] ), 
        .B(\DWACT_ADD_CI_0_pog_array_0_2[0] ), .Y(
        \DWACT_ADD_CI_0_pog_array_1_2[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNISL6I1[8]  (.A(N_258), .B(N_267)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_276));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNI742GA[4]  (.A(N_353), .B(
        N_380), .S(\rd_pointer_q[4]_net_1 ), .Y(rx_fifo_data_out[3]));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe12), .Q(ram12_7));
    XOR2 un1_counter_q_1_I_13 (.A(\counter_q[4]_net_1 ), .B(
        counter_d_0_sqmuxa_2), .Y(\DWACT_ADD_CI_0_pog_array_0_3[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNIR2ST[0]  (.A(ram0_0), .B(
        ram1_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_223));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe1), .Q(ram1_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIP6AM[6]  (.A(ram18_6), .B(
        ram19_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_373));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNIH6PK[6]  (.A(ram14_6), .B(
        ram15_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_328));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe10), .Q(ram10_6));
    NOR3B fifo_mem_q_awe6_0_a2 (.A(N_59_0), .B(N_61), .C(
        \wr_pointer_q[0]_net_1 ), .Y(awe6));
    NOR3C fifo_mem_q_awe1_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(N_57), 
        .C(\un22_fifo_mem_d_2[19] ), .Y(awe1));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe8), .Q(ram8_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIVQ0GA[2]  (.A(N_351), .B(
        N_378), .S(\rd_pointer_q[4]_net_1 ), .Y(rx_fifo_data_out[1]));
    XOR2 un1_counter_q_0_I_23 (.A(\counter_q[2]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_1[0] ), .Y(\un1_counter_q0[2] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNITGO72[8]  (.A(N_231), .B(N_240)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_249));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe10), .Q(ram10_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNINHVFA[0]  (.A(N_349), .B(
        N_376), .S(\rd_pointer_q[4]_net_1 ), .Y(fifo_mem_q_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe15), .Q(ram15_0));
    DFN1C0 \rd_pointer_q_0[1]  (.D(\rd_pointer_q_3[1] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\rd_pointer_q_0[1]_net_1 ));
    DFN1C0 \counter_q[5]  (.D(\counter_d[5] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\counter_q[5]_net_1 ));
    NOR2B un1_wr_pointer_q_I_26 (.A(\DWACT_ADD_CI_0_g_array_1_1[0] ), 
        .B(\DWACT_ADD_CI_0_pog_array_1_1[0] ), .Y(
        \DWACT_ADD_CI_0_g_array_2_1[0] ));
    NOR2A \wr_pointer_q_RNO[3]  (.A(I_21_1), .B(N_29_0), .Y(
        \wr_pointer_q_3[3] ));
    VCC VCC_i (.Y(VCC));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNI968J[6]  (.A(ram10_6), .B(
        ram11_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_301));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIT1654[8]  (.A(N_249), .B(N_276)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_285));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe3), .Q(ram3_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram16__RNIFGH51[3]  (.A(ram16_3), .B(
        ram17_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_361));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe0), .Q(ram0_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe7), .Q(ram7_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI9LE68[8]  (.A(N_285), .B(N_348)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_357));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe12), .Q(ram12_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe4), .Q(ram4_2));
    NOR2A full_out_RNIQ4NI (.A(\fifo_mem_d[0]_0_sqmuxa ), .B(fiforstrx)
        , .Y(counter_d_0_sqmuxa_1_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNIVIKU[0]  (.A(ram2_0), .B(
        ram3_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_232));
    NOR3C fifo_mem_q_awe9_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(N_57), 
        .C(N_62), .Y(awe9));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIPHUG[7]  (.A(ram8_7), .B(
        ram9_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_293));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNIBJST[8]  (.A(ram0_8), .B(
        ram1_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_231));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe6), .Q(ram6_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI77DF[2]  (.A(ram4_2), .B(
        ram5_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_252));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe2), .Q(ram2_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe19), .Q(ram19_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe17), .Q(ram17_0));
    XOR2 un1_rd_pointer_q_I_21 (.A(\rd_pointer_q[3]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_12_0[0] ), .Y(I_21_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNI7KDF1[7]  (.A(N_293), .B(N_302)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_311));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe19), .Q(ram19_2));
    AO1 un1_counter_q_1_I_27 (.A(\DWACT_ADD_CI_0_pog_array_0[0] ), .B(
        \DWACT_ADD_CI_0_TMP_2[0] ), .C(\DWACT_ADD_CI_0_g_array_0_1[0] )
        , .Y(\DWACT_ADD_CI_0_g_array_1_2[0] ));
    XOR2 un1_counter_q_1_I_19 (.A(\counter_q[5]_net_1 ), .B(
        counter_d_0_sqmuxa_2), .Y(\DWACT_ADD_CI_0_partial_sum[5] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIHU9M[2]  (.A(ram18_2), .B(
        ram19_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_369));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe12), .Q(ram12_5));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNI5QOK[0]  (.A(ram14_0), .B(
        ram15_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_322));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe14), .Q(ram14_6));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe16), .Q(ram16_7));
    NOR2B un1_counter_q_0_I_29 (.A(\DWACT_ADD_CI_0_g_array_2[0] ), .B(
        \counter_q[4]_net_1 ), .Y(\DWACT_ADD_CI_0_g_array_12_1[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe1), .Q(ram1_2));
    NOR3B fifo_mem_q_awe10_0_a2 (.A(N_59_0), .B(N_62), .C(
        \wr_pointer_q[0]_net_1 ), .Y(awe10));
    DFN1C0 \rd_pointer_q[4]  (.D(\rd_pointer_q_3[4] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\rd_pointer_q[4]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe5), .Q(ram5_5));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe14), .Q(ram14_4));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe9), .Q(ram9_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNIDA8J[8]  (.A(ram10_8), .B(
        ram11_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_303));
    NOR2A fifo_mem_q_awe7_0_a2_0 (.A(\wr_pointer_q[2]_net_1 ), .B(
        \wr_pointer_q[3]_net_1 ), .Y(N_61));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNI3GDF1[6]  (.A(N_292), .B(N_301)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_310));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe13), .Q(ram13_7));
    XOR2 un1_counter_q_1_I_20 (.A(\counter_q[4]_net_1 ), .B(
        counter_d_0_sqmuxa_2), .Y(\DWACT_ADD_CI_0_partial_sum[4] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe5), .Q(ram5_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIBNCF1[0]  (.A(N_286), .B(N_295)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_304));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNITAAM[8]  (.A(ram18_8), .B(
        ram19_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_375));
    NOR3C fifo_mem_q_awe5_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(N_57), 
        .C(N_61), .Y(awe5));
    NOR2A \wr_pointer_q_RNO[0]  (.A(\DWACT_ADD_CI_0_partial_sum_0[0] ), 
        .B(N_29_0), .Y(\wr_pointer_q_3[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI55DF[1]  (.A(ram4_1), .B(
        ram5_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_251));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNI7N1M3[8]  (.A(N_312), .B(N_339)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_348));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNIO3DR1[8]  (.A(N_321), .B(
        N_330), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_339));
    MX2 \fifo_mem_q_fifo_mem_q_ram12__RNIBK041[5]  (.A(ram12_5), .B(
        ram13_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_318));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe9), .Q(ram9_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe5), .Q(ram5_7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe7), .Q(ram7_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe16), .Q(ram16_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNIF3LU[8]  (.A(ram2_8), .B(
        ram3_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_240));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe18), .Q(ram18_8));
    MX2 \fifo_mem_q_fifo_mem_q_ram12__RNI9I041[4]  (.A(ram12_4), .B(
        ram13_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_317));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe10), .Q(ram10_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIRO2GA[5]  (.A(N_354), .B(
        N_381), .S(\rd_pointer_q[4]_net_1 ), .Y(rx_fifo_data_out[4]));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe18), .Q(ram18_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe13), .Q(ram13_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNITFN72[0]  (.A(N_223), .B(N_232)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_241));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIL2AM[4]  (.A(ram18_4), .B(
        ram19_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_371));
    XOR2 un1_counter_q_1_I_11 (.A(\counter_q[3]_net_1 ), .B(
        counter_d_0_sqmuxa_2), .Y(\DWACT_ADD_CI_0_pog_array_0_2[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe2), .Q(ram2_2));
    DFN1C0 full_out (.D(full_out_2), .CLK(GLA), .CLR(COREABC_0_PRESETN)
        , .Q(full_out_net_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI9KD68[6]  (.A(N_283), .B(N_346)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_355));
    XOR2 un1_counter_q_0_I_21 (.A(\counter_q[4]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_2[0] ), .Y(\un1_counter_q0[4] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNILO454[3]  (.A(N_244), .B(N_271)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_280));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe16), .Q(ram16_5));
    XOR2 un1_counter_q_1_I_22 (.A(\DWACT_ADD_CI_0_partial_sum[3] ), .B(
        \DWACT_ADD_CI_0_g_array_12_3[0] ), .Y(\un1_counter_q1[3] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIRJUG[8]  (.A(ram8_8), .B(
        ram9_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_294));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIBBDF[4]  (.A(ram4_4), .B(
        ram5_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_254));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe13), .Q(ram13_5));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIP1B68[1]  (.A(N_278), .B(N_341)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_350));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe11), .Q(ram11_8));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNI8JCR1[4]  (.A(N_317), .B(
        N_326), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_335));
    NOR2 \counter_q_RNO[0]  (.A(N_49), .B(fiforstrx), .Y(
        \counter_d[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe3), .Q(ram3_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe11), .Q(ram11_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIHN272[6]  (.A(N_364), .B(
        N_373), .S(\rd_pointer_q[1]_net_1 ), .Y(N_382));
    NOR2B un1_counter_q_0_I_33 (.A(\DWACT_ADD_CI_0_g_array_1[0] ), .B(
        \DWACT_ADD_CI_0_pog_array_1[0] ), .Y(
        \DWACT_ADD_CI_0_g_array_2[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI33DF[0]  (.A(ram4_0), .B(
        ram5_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_250));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe4), .Q(ram4_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe19), .Q(ram19_7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe8), .Q(ram8_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe12), .Q(ram12_1));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe14), .Q(ram14_0));
    DFN1C0 \counter_q[3]  (.D(\counter_d[3] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\counter_q[3]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe6), .Q(ram6_8));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIN4AM[5]  (.A(ram18_5), .B(
        ram19_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_372));
    XOR2 un1_counter_q_1_I_23 (.A(\DWACT_ADD_CI_0_partial_sum[2] ), .B(
        \DWACT_ADD_CI_0_g_array_1_2[0] ), .Y(\un1_counter_q1[2] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNI5DST[5]  (.A(ram0_5), .B(
        ram1_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_228));
    NOR3B fifo_mem_q_awe8_0_a2 (.A(N_57), .B(N_62), .C(
        \wr_pointer_q[0]_net_1 ), .Y(awe8));
    DFN1C0 \rd_pointer_q[3]  (.D(\rd_pointer_q_3[3] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\rd_pointer_q[3]_net_1 ));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNI9TKU[5]  (.A(ram2_5), .B(
        ram3_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_237));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNI09NOA[6]  (.A(N_355), .B(
        N_382), .S(\rd_pointer_q[4]_net_1 ), .Y(rx_fifo_data_out[5]));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe15), .Q(ram15_8));
    NOR3B fifo_mem_q_awe0_0_a2 (.A(N_57), .B(\un22_fifo_mem_d_2[19] ), 
        .C(\wr_pointer_q[0]_net_1 ), .Y(awe0));
    XOR2 un1_wr_pointer_q_I_21 (.A(\wr_pointer_q[3]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_12_2[0] ), .Y(I_21_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram12__RNI1A041[0]  (.A(ram12_0), .B(
        ram13_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_313));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe15), .Q(ram15_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe1), .Q(ram1_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe19), .Q(ram19_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe5), .Q(ram5_4));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe0), .Q(ram0_6));
    NOR2B un1_wr_pointer_q_I_24 (.A(\DWACT_ADD_CI_0_g_array_1_1[0] ), 
        .B(\wr_pointer_q[2]_net_1 ), .Y(
        \DWACT_ADD_CI_0_g_array_12_2[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI9HA68[0]  (.A(N_277), .B(N_340)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_349));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI0P5I1[1]  (.A(N_251), .B(N_260)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_269));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNI1U7J[2]  (.A(ram10_2), .B(
        ram11_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_297));
    AND2 un1_counter_q_1_I_1 (.A(\counter_q[0]_net_1 ), .B(
        counter_d_0_sqmuxa_2), .Y(\DWACT_ADD_CI_0_TMP_2[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe18), .Q(ram18_7));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIDQ9M[0]  (.A(ram18_0), .B(
        ram19_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_367));
    NOR3C m10_e (.A(N_49), .B(N_46), .C(N_40), .Y(N_54));
    NOR2 empty_out_RNIC46L (.A(rx_fifo_empty), .B(rx_fifo_write), .Y(
        counter_d_0_sqmuxa_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe5), .Q(ram5_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNID0O72[4]  (.A(N_227), .B(N_236)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_245));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe19), .Q(ram19_5));
    MX2 \fifo_mem_q_fifo_mem_q_ram16__RNIBCH51[1]  (.A(ram16_1), .B(
        ram17_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_359));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe7), .Q(ram7_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe17), .Q(ram17_8));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNIF4PK[5]  (.A(ram14_5), .B(
        ram15_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_327));
    NOR2A \wr_pointer_q_RNO[1]  (.A(I_18_1), .B(N_29_0), .Y(
        \wr_pointer_q_3[1] ));
    MX2C m39 (.A(\un1_counter_q0[3] ), .B(\un1_counter_q1[3] ), .S(
        rx_fifo_read), .Y(N_40));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIP2C68[3]  (.A(N_280), .B(N_343)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_352));
    NOR3B fifo_mem_q_awe15_0_a2_2 (.A(\fifo_mem_d[0]_0_sqmuxa ), .B(
        \wr_pointer_q[1]_net_1 ), .C(\wr_pointer_q[4]_net_1 ), .Y(
        N_59_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe8), .Q(ram8_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNIPCO72[7]  (.A(N_230), .B(N_239)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_248));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe17), .Q(ram17_2));
    NOR3A fifo_mem_q_awe12_0_a2_1 (.A(\fifo_mem_d[0]_0_sqmuxa ), .B(
        \wr_pointer_q[4]_net_1 ), .C(\wr_pointer_q[1]_net_1 ), .Y(N_57)
        );
    NOR2B un1_wr_pointer_q_I_23 (.A(\DWACT_ADD_CI_0_TMP_1[0] ), .B(
        \wr_pointer_q[1]_net_1 ), .Y(\DWACT_ADD_CI_0_g_array_1_1[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI58454[1]  (.A(N_242), .B(N_269)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_278));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe16), .Q(ram16_1));
    AO1 un1_counter_q_1_I_29 (.A(\DWACT_ADD_CI_0_pog_array_0_3[0] ), 
        .B(\DWACT_ADD_CI_0_g_array_2_2[0] ), .C(
        \DWACT_ADD_CI_0_g_array_0_4[0] ), .Y(
        \DWACT_ADD_CI_0_g_array_12_1_0[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIBODF1[8]  (.A(N_294), .B(N_303)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_312));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe2), .Q(ram2_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe18), .Q(ram18_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNIGRCR1[6]  (.A(N_319), .B(
        N_328), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_337));
    AO1 un1_counter_q_1_I_30 (.A(\DWACT_ADD_CI_0_pog_array_0_2[0] ), 
        .B(\DWACT_ADD_CI_0_g_array_0_2[0] ), .C(
        \DWACT_ADD_CI_0_g_array_0_3[0] ), .Y(
        \DWACT_ADD_CI_0_g_array_1_1_0[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe13), .Q(ram13_1));
    XOR2 un1_wr_pointer_q_I_18 (.A(\wr_pointer_q[1]_net_1 ), .B(
        \DWACT_ADD_CI_0_TMP_1[0] ), .Y(I_18_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIR8AM[7]  (.A(ram18_7), .B(
        ram19_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_374));
    NOR3B fifo_mem_q_awe4_0_a2 (.A(N_57), .B(N_61), .C(
        \wr_pointer_q[0]_net_1 ), .Y(awe4));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe11), .Q(ram11_7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe9), .Q(ram9_3));
    NOR3B \rd_pointer_q_RNIIERC1[2]  (.A(un1_data_out_dx_19_0), .B(
        \rd_pointer_q[1]_net_1 ), .C(\rd_pointer_q[2]_net_1 ), .Y(
        un1_data_out_dx_19_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIJBUG[4]  (.A(ram8_4), .B(
        ram9_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_290));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNI3NKU[2]  (.A(ram2_2), .B(
        ram3_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_234));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIOH6I1[7]  (.A(N_257), .B(N_266)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_275));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe18), .Q(ram18_5));
    NOR2 \wr_pointer_q_RNIFGJN[3]  (.A(\wr_pointer_q[3]_net_1 ), .B(
        \wr_pointer_q[2]_net_1 ), .Y(\un22_fifo_mem_d_2[19] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIJ0AM[3]  (.A(ram18_3), .B(
        ram19_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_370));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe10), .Q(ram10_8));
    AND2 un1_rd_pointer_q_I_28 (.A(\rd_pointer_q[2]_net_1 ), .B(
        \rd_pointer_q[3]_net_1 ), .Y(\DWACT_ADD_CI_0_pog_array_1_0[0] )
        );
    MX2C m36 (.A(\un1_counter_q0[4] ), .B(\un1_counter_q1[4] ), .S(
        rx_fifo_read), .Y(N_37));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNINFUG[6]  (.A(ram8_6), .B(
        ram9_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_292));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNI5PKU[3]  (.A(ram2_3), .B(
        ram3_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_235));
    AND2 un1_wr_pointer_q_I_1 (.A(\wr_pointer_q[0]_net_1 ), .B(
        wr_pointer_d_1_sqmuxa_1), .Y(\DWACT_ADD_CI_0_TMP_1[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNI7J501[0]  (.A(ram6_0), .B(
        ram7_0), .S(\rd_pointer_q[0]_net_1 ), .Y(N_259));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe11), .Q(ram11_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe10), .Q(ram10_2));
    AO1 full_out_RNIDRND2 (.A(\un22_fifo_mem_d[19] ), .B(
        \fifo_mem_d[0]_0_sqmuxa ), .C(fiforstrx), .Y(N_29_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe15), .Q(ram15_7));
    XOR2 un1_counter_q_1_I_21 (.A(\DWACT_ADD_CI_0_partial_sum[4] ), .B(
        \DWACT_ADD_CI_0_g_array_2_2[0] ), .Y(\un1_counter_q1[4] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe0), .Q(ram0_5));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNI7LVL3[0]  (.A(N_304), .B(N_331)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_340));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNIDP501[3]  (.A(ram6_3), .B(
        ram7_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_262));
    NOR3B fifo_mem_q_awe2_0_a2 (.A(N_59_0), .B(\un22_fifo_mem_d_2[19] )
        , .C(\wr_pointer_q[0]_net_1 ), .Y(awe2));
    XOR2 un1_rd_pointer_q_I_20 (.A(\rd_pointer_q[4]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_2_0[0] ), .Y(I_20_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIJJDF[8]  (.A(ram4_8), .B(
        ram5_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_258));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIG96I1[5]  (.A(N_255), .B(N_264)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_273));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIOJEU1[4]  (.A(N_362), .B(
        N_371), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_380));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe0), .Q(ram0_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIN61M3[6]  (.A(N_310), .B(N_337)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_346));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNI7M0M3[4]  (.A(N_308), .B(N_335)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_344));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI9IB68[2]  (.A(N_279), .B(N_342)
        , .S(\rd_pointer_q[3]_net_1 ), .Y(N_351));
    MX2 \fifo_mem_q_fifo_mem_q_ram16__RNIDEH51[2]  (.A(ram16_2), .B(
        ram17_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_360));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe11), .Q(ram11_5));
    DFN1C0 \counter_q[0]  (.D(\counter_d[0] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\counter_q[0]_net_1 ));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIC56I1[4]  (.A(N_254), .B(N_263)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_272));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe3), .Q(ram3_6));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIGBEU1[2]  (.A(N_360), .B(
        N_369), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_378));
    NOR2A \rd_pointer_q_RNO[0]  (.A(\DWACT_ADD_CI_0_partial_sum[0] ), 
        .B(N_52_mux), .Y(\rd_pointer_q_3[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram12__RNIHQ041[8]  (.A(ram12_8), .B(
        ram13_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_321));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe0), .Q(ram0_7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe9), .Q(ram9_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe15), .Q(ram15_3));
    NOR3C fifo_mem_q_awe7_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(N_59_0)
        , .C(N_61), .Y(awe7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe4), .Q(ram4_6));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram19_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe19), .Q(ram19_1));
    DFN1C0 \wr_pointer_q[3]  (.D(\wr_pointer_q_3[3] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\wr_pointer_q[3]_net_1 ));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIKTNOA[7]  (.A(N_356), .B(
        N_383), .S(\rd_pointer_q[4]_net_1 ), .Y(rx_fifo_data_out[6]));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe17), .Q(ram17_7));
    NOR2 \counter_q_RNO[5]  (.A(N_34), .B(fiforstrx), .Y(
        \counter_d[5] ));
    NOR2B fifo_mem_q_awe18_0_a2 (.A(awe18_0_a2_0), .B(N_65), .Y(awe18));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNIJ8PK[7]  (.A(ram14_7), .B(
        ram15_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_329));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNIB0PK[3]  (.A(ram14_3), .B(
        ram15_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_325));
    NOR3C fifo_mem_q_awe13_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(N_57), 
        .C(N_66), .Y(awe13));
    XOR2 un1_counter_q_1_I_18 (.A(\counter_q[3]_net_1 ), .B(
        counter_d_0_sqmuxa_2), .Y(\DWACT_ADD_CI_0_partial_sum[3] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNI8IOOA[8]  (.A(N_357), .B(
        N_384), .S(\rd_pointer_q[4]_net_1 ), .Y(rx_fifo_data_out[7]));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe14), .Q(ram14_8));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe6), .Q(ram6_6));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIT0554[4]  (.A(N_245), .B(N_272)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_281));
    AO1 un1_counter_q_1_I_33 (.A(\DWACT_ADD_CI_0_pog_array_1_2[0] ), 
        .B(\DWACT_ADD_CI_0_g_array_1_2[0] ), .C(
        \DWACT_ADD_CI_0_g_array_1_1_0[0] ), .Y(
        \DWACT_ADD_CI_0_g_array_2_2[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram12__RNI3C041[1]  (.A(ram12_1), .B(
        ram13_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_314));
    NOR2B un1_counter_q_0_I_28 (.A(\DWACT_ADD_CI_0_g_array_1[0] ), .B(
        \counter_q[2]_net_1 ), .Y(\DWACT_ADD_CI_0_g_array_12[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe14), .Q(ram14_2));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNI7RKU[4]  (.A(ram2_4), .B(
        ram3_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_236));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIVD0M3[3]  (.A(N_307), .B(N_334)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_343));
    AND2 un1_rd_pointer_q_I_1 (.A(\rd_pointer_q[0]_net_1 ), .B(
        rd_pointer_d_1_sqmuxa_2), .Y(\DWACT_ADD_CI_0_TMP_0[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe15), .Q(ram15_5));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram8_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe8), .Q(ram8_8));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNI99DF[3]  (.A(ram4_3), .B(
        ram5_3), .S(\rd_pointer_q[0]_net_1 ), .Y(N_253));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe1), .Q(ram1_6));
    DFN1C0 \rd_pointer_q[0]  (.D(\rd_pointer_q_3[0] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\rd_pointer_q_0[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe17), .Q(ram17_3));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNILP554[7]  (.A(N_248), .B(N_275)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_284));
    XOR2 un1_counter_q_0_I_17 (.A(\counter_q[0]_net_1 ), .B(
        counter_d_0_sqmuxa_1_0), .Y(\DWACT_ADD_CI_0_partial_sum_1[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNIJV501[6]  (.A(ram6_6), .B(
        ram7_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_265));
    DFN1C0 \rd_pointer_q[2]  (.D(\rd_pointer_q_3[2] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\rd_pointer_q[2]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe5), .Q(ram5_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe12), .Q(ram12_6));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram18_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe18), .Q(ram18_1));
    NOR3C fifo_mem_q_awe11_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(
        N_59_0), .C(N_62), .Y(awe11));
    DFN1C0 \wr_pointer_q[2]  (.D(\wr_pointer_q_3[2] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\wr_pointer_q[2]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe12), .Q(ram12_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNILAPK[8]  (.A(ram14_8), .B(
        ram15_8), .S(\rd_pointer_q[0]_net_1 ), .Y(N_330));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe10), .Q(ram10_7));
    XOR2 un1_counter_q_1_I_14 (.A(\counter_q[1]_net_1 ), .B(
        counter_d_0_sqmuxa_2), .Y(\DWACT_ADD_CI_0_pog_array_0[0] ));
    XOR2 un1_wr_pointer_q_I_20 (.A(\wr_pointer_q[4]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_2_1[0] ), .Y(I_20_1));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe7), .Q(ram7_6));
    MX2 \fifo_mem_q_fifo_mem_q_ram16__RNINOH51[7]  (.A(ram16_7), .B(
        ram17_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_365));
    NOR2A \wr_pointer_q_RNIDRND2[4]  (.A(counter_d_0_sqmuxa_1_0), .B(
        \un22_fifo_mem_d[19] ), .Y(wr_pointer_d_1_sqmuxa_1));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe17), .Q(ram17_5));
    XOR2 un1_counter_q_0_I_24 (.A(\counter_q[1]_net_1 ), .B(
        \DWACT_ADD_CI_0_TMP[0] ), .Y(\un1_counter_q0[1] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNI748J[5]  (.A(ram10_5), .B(
        ram11_5), .S(\rd_pointer_q[0]_net_1 ), .Y(N_300));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIFU0M3[5]  (.A(N_309), .B(N_336)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_345));
    MX2 \fifo_mem_q_fifo_mem_q_ram8__RNIF7UG[2]  (.A(ram8_2), .B(
        ram9_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_288));
    NOR2A full_out_RNO_0 (.A(\counter_d[2] ), .B(N_37), .Y(m12_0));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNIBN501[2]  (.A(ram6_2), .B(
        ram7_2), .S(\rd_pointer_q[0]_net_1 ), .Y(N_261));
    NOR2B \wr_pointer_q_RNIJM0R1[4]  (.A(un22_fifo_mem_d_19_0), .B(
        \un22_fifo_mem_d_2[19] ), .Y(\un22_fifo_mem_d[19] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram2_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe2), .Q(ram2_6));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNI9SN72[3]  (.A(N_226), .B(N_235)
        , .S(\rd_pointer_q[1]_net_1 ), .Y(N_244));
    XOR2 un1_counter_q_1_I_15 (.A(\counter_q[2]_net_1 ), .B(
        counter_d_0_sqmuxa_2), .Y(\DWACT_ADD_CI_0_partial_sum[2] ));
    NOR2B un1_rd_pointer_q_I_26 (.A(\DWACT_ADD_CI_0_g_array_1_0[0] ), 
        .B(\DWACT_ADD_CI_0_pog_array_1_0[0] ), .Y(
        \DWACT_ADD_CI_0_g_array_2_0[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe3), .Q(ram3_5));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe0), .Q(ram0_4));
    MX2 \fifo_mem_q_fifo_mem_q_ram6__RNI9L501[1]  (.A(ram6_1), .B(
        ram7_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_260));
    MX2 \fifo_mem_q_fifo_mem_q_ram10__RNIB88J[7]  (.A(ram10_7), .B(
        ram11_7), .S(\rd_pointer_q[0]_net_1 ), .Y(N_302));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe10), .Q(ram10_3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram11_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe11), .Q(ram11_1));
    NOR3B fifo_mem_q_awe14_0_a2 (.A(N_59_0), .B(N_66), .C(
        \wr_pointer_q[0]_net_1 ), .Y(awe14));
    NOR2A empty_out_RNI9E8OA (.A(I_18_2), .B(N_52_mux), .Y(
        \rd_pointer_q_3[1] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe4), .Q(ram4_5));
    AND2 un1_counter_q_1_I_9 (.A(\counter_q[3]_net_1 ), .B(
        counter_d_0_sqmuxa_2), .Y(\DWACT_ADD_CI_0_g_array_0_3[0] ));
    DFN1C0 \rd_pointer_q[1]  (.D(\rd_pointer_q_3[1] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\rd_pointer_q[1]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe3), .Q(ram3_1));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe4), .Q(ram4_1));
    NOR2B un1_rd_pointer_q_I_23 (.A(\DWACT_ADD_CI_0_TMP_0[0] ), .B(
        \rd_pointer_q[1]_net_1 ), .Y(\DWACT_ADD_CI_0_g_array_1_0[0] ));
    XOR2 un1_rd_pointer_q_I_22 (.A(\rd_pointer_q[2]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_1_0[0] ), .Y(I_22_2));
    NOR2B empty_out_RNITLGT4 (.A(N_23_0), .B(N_52), .Y(
        rd_pointer_d_1_sqmuxa_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe6), .Q(ram6_5));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram0_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe0), .Q(ram0_0));
    NOR2B fifo_mem_q_awe19_0_a2_0_0 (.A(\wr_pointer_q[4]_net_1 ), .B(
        \fifo_mem_d[0]_0_sqmuxa ), .Y(awe19_0_a2_0_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram5_[2]  (.D(rx_fifo_data_in[1]), 
        .CLK(GLA), .E(awe5), .Q(ram5_2));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram3_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe3), .Q(ram3_7));
    CLKINT \rd_pointer_q_RNI2P6B[0]  (.A(\rd_pointer_q_0[0] ), .Y(
        \rd_pointer_q[0]_net_1 ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram9_[8]  (.D(rx_fifo_data_in[7]), 
        .CLK(GLA), .E(awe9), .Q(ram9_8));
    MX2 \fifo_mem_q_fifo_mem_q_ram16__RNILMH51[6]  (.A(ram16_6), .B(
        ram17_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_364));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe16), .Q(ram16_6));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe14), .Q(ram14_7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe6), .Q(ram6_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram2__RNI1LKU[1]  (.A(ram2_1), .B(
        ram3_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_233));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram10_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe10), .Q(ram10_5));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram4_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe4), .Q(ram4_7));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNISNEU1[5]  (.A(N_363), .B(
        N_372), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_381));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram16_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe16), .Q(ram16_4));
    NOR2 fifo_mem_q_awe16_0_a2_0 (.A(\wr_pointer_q[1]_net_1 ), .B(
        \wr_pointer_q[0]_net_1 ), .Y(awe16_0_a2_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe1), .Q(ram1_5));
    NOR3C fifo_mem_q_awe3_0_a2 (.A(\wr_pointer_q[0]_net_1 ), .B(N_59_0)
        , .C(\un22_fifo_mem_d_2[19] ), .Y(awe3));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram15_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe15), .Q(ram15_1));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[6]  (.D(rx_fifo_data_in[5]), 
        .CLK(GLA), .E(awe13), .Q(ram13_6));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNI83EU1[0]  (.A(N_358), .B(
        N_367), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_376));
    AND2 un1_counter_q_1_I_6 (.A(\counter_q[2]_net_1 ), .B(
        counter_d_0_sqmuxa_2), .Y(\DWACT_ADD_CI_0_g_array_0_2[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIKFEU1[3]  (.A(N_361), .B(
        N_370), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_379));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram13_[4]  (.D(rx_fifo_data_in[3]), 
        .CLK(GLA), .E(awe13), .Q(ram13_4));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram6_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe6), .Q(ram6_7));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe1), .Q(ram1_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram18__RNIFS9M[1]  (.A(ram18_1), .B(
        ram19_1), .S(\rd_pointer_q[0]_net_1 ), .Y(N_368));
    NOR2 \counter_q_RNO[3]  (.A(N_40), .B(fiforstrx), .Y(
        \counter_d[3] ));
    NOR3C empty_out_RNO_0 (.A(N_54), .B(N_37), .C(N_34), .Y(N_59));
    NOR2A \wr_pointer_q_RNO[4]  (.A(I_20_1), .B(N_29_0), .Y(
        \wr_pointer_q_3[4] ));
    MX2B empty_out_RNI75A45 (.A(fiforstrx), .B(N_23_0), .S(N_52), .Y(
        N_52_mux));
    AOI1 \rd_pointer_q_RNIUMRU1[2]  (.A(un1_data_out_dx_19_2), .B(
        \rd_pointer_q[0]_net_1 ), .C(fiforstrx), .Y(N_23_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram14_[3]  (.D(rx_fifo_data_in[2]), 
        .CLK(GLA), .E(awe14), .Q(ram14_3));
    NOR2B un1_rd_pointer_q_I_24 (.A(\DWACT_ADD_CI_0_g_array_1_0[0] ), 
        .B(\rd_pointer_q[2]_net_1 ), .Y(
        \DWACT_ADD_CI_0_g_array_12_0[0] ));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram12_[0]  (.D(rx_fifo_first_in), 
        .CLK(GLA), .E(awe12), .Q(ram12_0));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram1_[7]  (.D(rx_fifo_data_in[6]), 
        .CLK(GLA), .E(awe1), .Q(ram1_7));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNI7FST[6]  (.A(ram0_6), .B(
        ram1_6), .S(\rd_pointer_q[0]_net_1 ), .Y(N_229));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[5]  (.D(rx_fifo_data_in[4]), 
        .CLK(GLA), .E(awe7), .Q(ram7_5));
    MX2 \fifo_mem_q_fifo_mem_q_ram14__RNI0BCR1[2]  (.A(N_315), .B(
        N_324), .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_333));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIDH554[6]  (.A(N_247), .B(N_274)
        , .S(\rd_pointer_q[2]_net_1 ), .Y(N_283));
    AND2 un1_counter_q_1_I_5 (.A(\counter_q[1]_net_1 ), .B(
        counter_d_0_sqmuxa_2), .Y(\DWACT_ADD_CI_0_g_array_0_1[0] ));
    MX2 \fifo_mem_q_fifo_mem_q_ram1__RNI3BST[4]  (.A(ram0_4), .B(
        ram1_4), .S(\rd_pointer_q[0]_net_1 ), .Y(N_227));
    MX2C m48 (.A(\DWACT_ADD_CI_0_partial_sum_1[0] ), .B(
        \DWACT_ADD_CI_0_partial_sum_2[0] ), .S(rx_fifo_read), .Y(N_49));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram7_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe7), .Q(ram7_1));
    MX2 \fifo_mem_q_fifo_mem_q_ram4__RNIKD6I1[6]  (.A(N_256), .B(N_265)
        , .S(\rd_pointer_q_0[1]_net_1 ), .Y(N_274));
    DFN1E1 \fifo_mem_q_fifo_mem_q_ram17_[1]  (.D(rx_fifo_data_in[0]), 
        .CLK(GLA), .E(awe17), .Q(ram17_1));
    
endmodule


module spi_rf_8s_4s_0(
       CoreAPB3_0_APBmslave0_PWDATA_0,
       SPISS_2_0,
       clk_div_val,
       CoreAPB3_0_APBmslave0_PWDATA,
       rx_fifo_data_out,
       CoreAPB3_0_APBmslave0_PRDATA,
       CoreAPB3_0_APBmslave0_PADDR_2,
       CoreAPB3_0_APBmslave0_PADDR_3,
       CoreAPB3_0_APBmslave0_PADDR_0_d0,
       CoreAPB3_0_APBmslave0_PADDR_0,
       CoreAPB3_0_APBmslave0_PADDR_1_0,
       cfg_cmdsize,
       cfg_ssel_0,
       fifo_mem_q_0,
       fiforsttx,
       COREABC_0_PRESETN,
       GLA,
       fiforstrx,
       tx_fifo_full,
       un1_PADDR,
       rx_fifo_read,
       tx_fifo_write,
       CoreAPB3_0_APBmslave0_PWRITE,
       master_ssel_out,
       cfg_frameurun,
       cfg_enable,
       rx_pktend,
       rx_cmdsize,
       SYNC3_stxp_dataerr_i_0,
       SYNC2_stxp_dataerr,
       rx_channel_overflow,
       rx_done_i_0,
       tx_done,
       N_15,
       N_15_0,
       N_57,
       CoreAPB3_0_APBmslave0_PENABLE,
       N_58,
       N_62,
       SPIMODE,
       rx_fifo_empty,
       active
    );
input  [7:0] CoreAPB3_0_APBmslave0_PWDATA_0;
output SPISS_2_0;
output [7:0] clk_div_val;
input  [7:0] CoreAPB3_0_APBmslave0_PWDATA;
input  [7:0] rx_fifo_data_out;
output [7:0] CoreAPB3_0_APBmslave0_PRDATA;
input  CoreAPB3_0_APBmslave0_PADDR_2;
input  CoreAPB3_0_APBmslave0_PADDR_3;
input  CoreAPB3_0_APBmslave0_PADDR_0_d0;
input  [4:2] CoreAPB3_0_APBmslave0_PADDR_0;
input  CoreAPB3_0_APBmslave0_PADDR_1_0;
output [2:0] cfg_cmdsize;
output cfg_ssel_0;
input  fifo_mem_q_0;
output fiforsttx;
input  COREABC_0_PRESETN;
input  GLA;
output fiforstrx;
input  tx_fifo_full;
input  un1_PADDR;
input  rx_fifo_read;
input  tx_fifo_write;
input  CoreAPB3_0_APBmslave0_PWRITE;
input  master_ssel_out;
output cfg_frameurun;
output cfg_enable;
input  rx_pktend;
input  rx_cmdsize;
input  SYNC3_stxp_dataerr_i_0;
input  SYNC2_stxp_dataerr;
input  rx_channel_overflow;
input  rx_done_i_0;
input  tx_done;
input  N_15;
input  N_15_0;
input  N_57;
input  CoreAPB3_0_APBmslave0_PENABLE;
input  N_58;
output N_62;
output SPIMODE;
input  rx_fifo_empty;
input  active;

    wire \rdata_iv_4[0] , \rdata_iv_1[0] , \rdata_iv_0[0] , 
        \rdata_iv_2[0] , \int_raw[0]_net_1 , rdata15, \control1_m[0] , 
        control17, \int_masked_m[0] , control110, \cfg_ssel_m[0] , 
        \rdata_iv_4[6] , \int_masked_m[6] , \control2_m[6] , 
        \rdata_iv_2[6] , \rdata_iv_3[6] , \cfg_ssel_m[6] , 
        \CLK_DIV_m[6] , ssel_m, \int_raw[6]_net_1 , \control1_m[6] , 
        \rdata_iv_4[7] , \int_masked_m[7] , \control2_m[7] , 
        \rdata_iv_2[7] , \rdata_iv_3[7] , rdata16, \rdata_iv_0[7] , 
        \int_raw[7]_net_1 , \control1_m[7] , \cfg_ssel[7]_net_1 , 
        control19, \CLK_DIV_m[7] , \rdata_iv_4[4] , \control2_m[4] , 
        \int_masked_m[4] , \rdata_iv_2[4] , \rdata_iv_3[4] , 
        \cfg_ssel_m[4] , \CLK_DIV_m[4] , \int_raw_m_0[2] , 
        \control1[4]_net_1 , control15, \int_raw_m[4] , 
        \rdata_iv_4[2] , \int_masked_m[2] , \control2_m[3] , 
        \rdata_iv_2[2] , \rdata_iv_3[2] , \rdata_iv_0[2] , 
        \int_raw[2]_net_1 , \control1_m[2] , \cfg_ssel[2]_net_1 , 
        \CLK_DIV_m[2] , \rdata_iv_4[5] , \int_masked_m[5] , 
        \control2_m[5] , \rdata_iv_2[5] , \rdata_iv_3[5] , 
        \int_raw[3]_net_1 , \rdata_iv_0[5] , \int_raw[5]_net_1 , 
        \control1_m[5] , \cfg_ssel[5]_net_1 , \CLK_DIV_m[5] , 
        \rdata_0_iv_3[1] , \cfg_ssel_m[1] , \CLK_DIV_m[1] , 
        \rdata_0_iv_1[1] , \rdata_0_iv_2[1] , \int_raw_m[1] , 
        \status_byte_m[1] , \rdata_0_iv_3[3] , \cfg_ssel_m[3] , 
        \CLK_DIV_m[3] , \rdata_0_iv_1[3] , \rdata_0_iv_2[3] , 
        tx_fifo_full_m_net_1, \control1[3]_net_1 , \int_masked_m[3] , 
        \status_byte_m_0_a2_0[1] , \sticky[0]_net_1 , 
        \sticky[1]_net_1 , control110_0_a2_0_net_1, 
        \control1[5]_net_1 , N_126, N_120, N_125, N_66, clr_rxfifo_5, 
        N_128, clr_txfifo_5, \control2[5]_net_1 , \control2[4]_net_1 , 
        \int_raw[4]_net_1 , \control2[6]_net_1 , \control2[7]_net_1 , 
        N_113, N_124, N_117, first_frame_m_net_1, \int_raw_36[2] , 
        N_87, \int_raw_39[3] , N_18, \int_raw_42[4] , N_85, 
        \int_raw_45[5] , N_84, \prdata_regs[0] , \prdata_regs[4] , 
        \prdata_regs[5] , \prdata_regs[7] , \control1[2]_net_1 , 
        \cfg_ssel[4]_net_1 , \cfg_ssel[6]_net_1 , \control1[7]_net_1 , 
        N_127, N_61, N_64, N_118, N_122, N_119, N_123, N_22, N_67, 
        N_24, N_28, N_30, N_32, N_34, N_44, N_46, N_48, N_52, 
        \int_raw[1]_net_1 , \prdata_regs[1] , \prdata_regs[2] , 
        \prdata_regs[3] , \cfg_ssel[1]_net_1 , N_82, \int_raw_51[7] , 
        \prdata_regs[6] , N_83, \int_raw_48[6] , \cfg_ssel[3]_net_1 , 
        N_26, GND, VCC;
    
    OA1B \int_raw_RNO[0]  (.A(tx_done), .B(\int_raw[0]_net_1 ), .C(
        N_113), .Y(N_48));
    OR3 \CLK_DIV_RNIAOIB2[6]  (.A(\cfg_ssel_m[6] ), .B(\CLK_DIV_m[6] ), 
        .C(ssel_m), .Y(\rdata_iv_3[6] ));
    MX2 \int_raw_RNIR9A7J[7]  (.A(\prdata_regs[7] ), .B(
        rx_fifo_data_out[7]), .S(un1_PADDR), .Y(
        CoreAPB3_0_APBmslave0_PRDATA[7]));
    AO1 \cfg_ssel_RNIR37J3[7]  (.A(active), .B(rdata16), .C(
        \rdata_iv_0[7] ), .Y(\rdata_iv_3[7] ));
    NOR2B \control2_RNIQDUM[3]  (.A(cfg_cmdsize[2]), .B(control17), .Y(
        \control2_m[3] ));
    NOR2B \int_raw_RNO_0[5]  (.A(N_124), .B(
        CoreAPB3_0_APBmslave0_PWDATA[5]), .Y(N_84));
    NOR3A control17_0_a2 (.A(CoreAPB3_0_APBmslave0_PADDR_0[3]), .B(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .C(N_64), .Y(control17));
    AO1 \control2_RNIGQA12[2]  (.A(cfg_cmdsize[1]), .B(control17), .C(
        \status_byte_m[1] ), .Y(\rdata_0_iv_1[1] ));
    OA1B \int_raw_RNIJ4708[7]  (.A(\rdata_iv_3[7] ), .B(
        \rdata_iv_4[7] ), .C(N_62), .Y(\prdata_regs[7] ));
    DFN1E1P0 \CLK_DIV[2]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[2]), .CLK(
        GLA), .PRE(COREABC_0_PRESETN), .E(N_120), .Q(clk_div_val[2]));
    NOR2B \control2_RNIREUM[4]  (.A(\control2[4]_net_1 ), .B(control17)
        , .Y(\control2_m[4] ));
    NOR2B control110_0_a2 (.A(control110_0_a2_0_net_1), .B(N_15), .Y(
        control110));
    NOR2B \CLK_DIV_RNI6A2K[6]  (.A(clk_div_val[6]), .B(control110), .Y(
        \CLK_DIV_m[6] ));
    OR3 \int_raw_RNINVTI2[7]  (.A(\int_masked_m[7] ), .B(
        \control2_m[7] ), .C(\rdata_iv_2[7] ), .Y(\rdata_iv_4[7] ));
    NOR2B \cfg_ssel_RNIDUKT[3]  (.A(\cfg_ssel[3]_net_1 ), .B(control19)
        , .Y(\cfg_ssel_m[3] ));
    NOR2B un1_CLK_DIV_1_sqmuxa_2_i_a2 (.A(N_122), .B(N_127), .Y(N_118));
    DFN1E1C0 \control1[5]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[5]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_118), .Q(
        \control1[5]_net_1 ));
    MX2 \control2_RNO[1]  (.A(CoreAPB3_0_APBmslave0_PWDATA_0[0]), .B(
        cfg_cmdsize[0]), .S(N_67), .Y(N_34));
    DFN1C0 clr_txfifo (.D(clr_txfifo_5), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(fiforsttx));
    NOR2A rdata15_0_a2 (.A(N_128), .B(CoreAPB3_0_APBmslave0_PADDR_0_d0)
        , .Y(rdata15));
    NOR3B clr_txfifo_RNO (.A(N_128), .B(
        CoreAPB3_0_APBmslave0_PWDATA[1]), .C(N_66), .Y(clr_txfifo_5));
    NOR2B \int_raw_RNIPPNE[1]  (.A(\int_raw[1]_net_1 ), .B(rdata15), 
        .Y(\int_raw_m[1] ));
    DFN1C0 clr_rxfifo (.D(clr_rxfifo_5), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(fiforstrx));
    AO1 \cfg_ssel_RNIE3NH1[2]  (.A(\cfg_ssel[2]_net_1 ), .B(control19), 
        .C(\CLK_DIV_m[2] ), .Y(\rdata_iv_0[2] ));
    DFN1C0 \control2[3]  (.D(N_30), .CLK(GLA), .CLR(COREABC_0_PRESETN), 
        .Q(cfg_cmdsize[2]));
    NOR2B \cfg_ssel_RNIBSKT[1]  (.A(\cfg_ssel[1]_net_1 ), .B(control19)
        , .Y(\cfg_ssel_m[1] ));
    MX2 \control2_RNO[5]  (.A(CoreAPB3_0_APBmslave0_PWDATA_0[5]), .B(
        \control2[5]_net_1 ), .S(N_67), .Y(N_26));
    NOR2B \int_raw_RNO_0[4]  (.A(N_124), .B(
        CoreAPB3_0_APBmslave0_PWDATA[4]), .Y(N_85));
    OA1C \sticky_RNO[1]  (.A(rx_done_i_0), .B(\sticky[1]_net_1 ), .C(
        rx_fifo_read), .Y(N_46));
    NOR2B \control1_RNITERL[7]  (.A(\control1[7]_net_1 ), .B(control15)
        , .Y(\control1_m[7] ));
    DFN1C0 \control2[1]  (.D(N_34), .CLK(GLA), .CLR(COREABC_0_PRESETN), 
        .Q(cfg_cmdsize[0]));
    OA1B \sticky_RNO[0]  (.A(tx_done), .B(\sticky[0]_net_1 ), .C(
        tx_fifo_write), .Y(N_44));
    AO1A \int_raw_RNO[2]  (.A(N_87), .B(\int_raw[2]_net_1 ), .C(
        rx_channel_overflow), .Y(\int_raw_36[2] ));
    NOR2A control110_0_a2_0 (.A(CoreAPB3_0_APBmslave0_PADDR_2), .B(
        CoreAPB3_0_APBmslave0_PADDR_3), .Y(N_125));
    AO1 \int_raw_RNII4J41[2]  (.A(\int_raw[2]_net_1 ), .B(rdata15), .C(
        \control1_m[2] ), .Y(\rdata_iv_2[2] ));
    NOR2B \CLK_DIV_RNI372K[3]  (.A(clk_div_val[3]), .B(control110), .Y(
        \CLK_DIV_m[3] ));
    NOR3C \int_raw_RNIRSBN[6]  (.A(\int_raw[6]_net_1 ), .B(
        \control2[6]_net_1 ), .C(N_126), .Y(\int_masked_m[6] ));
    NOR2B \control2_RNISFUM[5]  (.A(\control2[5]_net_1 ), .B(control17)
        , .Y(\control2_m[5] ));
    NOR3C \control1_RNIKJ8M[4]  (.A(\int_raw[2]_net_1 ), .B(
        \control1[4]_net_1 ), .C(N_126), .Y(\int_masked_m[2] ));
    DFN1C0 \sticky[0]  (.D(N_44), .CLK(GLA), .CLR(COREABC_0_PRESETN), 
        .Q(\sticky[0]_net_1 ));
    AO1 \cfg_ssel_RNIODNH1[7]  (.A(\cfg_ssel[7]_net_1 ), .B(control19), 
        .C(\CLK_DIV_m[7] ), .Y(\rdata_iv_0[7] ));
    NOR2B \int_raw_RNO_0[2]  (.A(N_124), .B(
        CoreAPB3_0_APBmslave0_PWDATA[2]), .Y(N_87));
    OA1C \int_raw_RNO[1]  (.A(rx_done_i_0), .B(\int_raw[1]_net_1 ), .C(
        N_117), .Y(N_52));
    NOR2B \int_raw_27_i_a2_0[7]  (.A(N_123), .B(N_122), .Y(N_124));
    NOR2B rdata16_0_a2 (.A(N_127), .B(N_125), .Y(rdata16));
    NOR2B \control1_RNIRCRL[5]  (.A(\control1[5]_net_1 ), .B(control15)
        , .Y(\control1_m[5] ));
    OA1B \int_raw_RNIR4UN5[3]  (.A(\rdata_0_iv_2[3] ), .B(
        \rdata_0_iv_3[3] ), .C(N_62), .Y(\prdata_regs[3] ));
    MX2 \control2_RNO[6]  (.A(CoreAPB3_0_APBmslave0_PWDATA_0[6]), .B(
        \control2[6]_net_1 ), .S(N_67), .Y(N_24));
    NOR2B \int_raw_RNISSNE[4]  (.A(\int_raw[4]_net_1 ), .B(rdata15), 
        .Y(\int_raw_m[4] ));
    GND GND_i (.Y(GND));
    NOR3 control15_0_a2_0 (.A(CoreAPB3_0_APBmslave0_PADDR_0[4]), .B(
        CoreAPB3_0_APBmslave0_PADDR_0_d0), .C(
        CoreAPB3_0_APBmslave0_PADDR_1_0), .Y(N_127));
    MX2 \control2_RNO[2]  (.A(CoreAPB3_0_APBmslave0_PWDATA_0[1]), .B(
        cfg_cmdsize[1]), .S(N_67), .Y(N_32));
    DFN1E1C0 \control1[6]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[6]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_118), .Q(
        cfg_frameurun));
    AO1 \int_raw_RNISEJ41[7]  (.A(\int_raw[7]_net_1 ), .B(rdata15), .C(
        \control1_m[7] ), .Y(\rdata_iv_2[7] ));
    NOR3C \int_raw_RNINOBN[4]  (.A(\control2[4]_net_1 ), .B(
        \int_raw[4]_net_1 ), .C(N_126), .Y(\int_masked_m[4] ));
    NOR2B \CLK_DIV_RNI262K[2]  (.A(clk_div_val[2]), .B(control110), .Y(
        \CLK_DIV_m[2] ));
    MX2 \int_raw_RNIS72PH[2]  (.A(\prdata_regs[2] ), .B(
        rx_fifo_data_out[2]), .S(un1_PADDR), .Y(
        CoreAPB3_0_APBmslave0_PRDATA[2]));
    DFN1E1C0 \cfg_ssel[2]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[2]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_119), .Q(
        \cfg_ssel[2]_net_1 ));
    MX2 \int_raw_RNIH4LVH[6]  (.A(\prdata_regs[6] ), .B(
        rx_fifo_data_out[6]), .S(un1_PADDR), .Y(
        CoreAPB3_0_APBmslave0_PRDATA[6]));
    DFN1E1C0 \cfg_ssel[1]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[1]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_119), .Q(
        \cfg_ssel[1]_net_1 ));
    NOR2B control19_0_a2 (.A(N_123), .B(N_125), .Y(control19));
    NOR3 \int_masked_m_0_a2_0[0]  (.A(CoreAPB3_0_APBmslave0_PADDR_1_0), 
        .B(N_64), .C(CoreAPB3_0_APBmslave0_PADDR_0_d0), .Y(N_126));
    DFN1E1C0 \control1[0]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[0]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_118), .Q(cfg_enable));
    NOR3C \int_raw_RNIPQBN[5]  (.A(\control2[5]_net_1 ), .B(
        \int_raw[5]_net_1 ), .C(N_126), .Y(\int_masked_m[5] ));
    NOR3B clr_rxfifo_RNO (.A(N_128), .B(
        CoreAPB3_0_APBmslave0_PWDATA[0]), .C(N_66), .Y(clr_rxfifo_5));
    MX2 \control2_RNO[3]  (.A(CoreAPB3_0_APBmslave0_PWDATA_0[2]), .B(
        cfg_cmdsize[2]), .S(N_67), .Y(N_30));
    VCC VCC_i (.Y(VCC));
    MX2 \control2_RNO[4]  (.A(CoreAPB3_0_APBmslave0_PWDATA_0[4]), .B(
        \control2[4]_net_1 ), .S(N_67), .Y(N_28));
    DFN1C0 \control2[6]  (.D(N_24), .CLK(GLA), .CLR(COREABC_0_PRESETN), 
        .Q(\control2[6]_net_1 ));
    OR3 \int_raw_RNI1SG34[0]  (.A(\rdata_iv_1[0] ), .B(\rdata_iv_0[0] )
        , .C(\rdata_iv_2[0] ), .Y(\rdata_iv_4[0] ));
    DFN1E1C0 \CLK_DIV[1]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[1]), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(N_120), .Q(clk_div_val[1]));
    AO1 \int_raw_RNIE0J41[0]  (.A(\int_raw[0]_net_1 ), .B(rdata15), .C(
        \control1_m[0] ), .Y(\rdata_iv_2[0] ));
    AO1 \cfg_ssel_RNIK9NH1[5]  (.A(\cfg_ssel[5]_net_1 ), .B(control19), 
        .C(\CLK_DIV_m[5] ), .Y(\rdata_iv_0[5] ));
    DFN1E1C0 \cfg_ssel[3]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[3]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_119), .Q(
        \cfg_ssel[3]_net_1 ));
    DFN1C0 \control2[5]  (.D(N_26), .CLK(GLA), .CLR(COREABC_0_PRESETN), 
        .Q(\control2[5]_net_1 ));
    NOR3A un1_CLK_DIV_1_sqmuxa_i_a2 (.A(N_125), .B(N_15_0), .C(N_66), 
        .Y(N_120));
    DFN1E1C0 \cfg_ssel[7]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[7]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_119), .Q(
        \cfg_ssel[7]_net_1 ));
    NOR2B \control2_RNITGUM[6]  (.A(\control2[6]_net_1 ), .B(control17)
        , .Y(\control2_m[6] ));
    OR3A control17_0_o2_0 (.A(CoreAPB3_0_APBmslave0_PADDR_0[4]), .B(
        CoreAPB3_0_APBmslave0_PADDR_2), .C(
        CoreAPB3_0_APBmslave0_PADDR_3), .Y(N_64));
    NOR2B \int_raw_RNO_0[6]  (.A(N_124), .B(
        CoreAPB3_0_APBmslave0_PWDATA[6]), .Y(N_83));
    OA1B \int_raw_RNIJ9LAH[0]  (.A(first_frame_m_net_1), .B(
        \rdata_iv_4[0] ), .C(N_62), .Y(\prdata_regs[0] ));
    MX2 \control2_RNO[7]  (.A(CoreAPB3_0_APBmslave0_PWDATA_0[7]), .B(
        \control2[7]_net_1 ), .S(N_67), .Y(N_22));
    NOR2B \CLK_DIV_RNI7B2K[7]  (.A(clk_div_val[7]), .B(control110), .Y(
        \CLK_DIV_m[7] ));
    NOR2B \sticky_RNINQ1S[0]  (.A(\sticky[0]_net_1 ), .B(
        \sticky[1]_net_1 ), .Y(\status_byte_m_0_a2_0[1] ));
    AO1 \int_raw_RNIF5F02[3]  (.A(\int_raw[3]_net_1 ), .B(rdata16), .C(
        \rdata_iv_0[5] ), .Y(\rdata_iv_3[5] ));
    DFN1E1C0 \CLK_DIV[3]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[3]), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(N_120), .Q(clk_div_val[3]));
    NOR3B \int_raw_RNO_0[0]  (.A(N_124), .B(
        CoreAPB3_0_APBmslave0_PWDATA[0]), .C(tx_done), .Y(N_113));
    MX2 \int_raw_RNIU209S[0]  (.A(\prdata_regs[0] ), .B(
        rx_fifo_data_out[0]), .S(un1_PADDR), .Y(
        CoreAPB3_0_APBmslave0_PRDATA[0]));
    OR3C prdata_1_i_o2 (.A(N_58), .B(CoreAPB3_0_APBmslave0_PENABLE), 
        .C(N_57), .Y(N_62));
    OA1B \int_raw_RNILJED6[2]  (.A(\rdata_iv_3[4] ), .B(
        \rdata_iv_4[4] ), .C(N_62), .Y(\prdata_regs[4] ));
    OR3 \int_raw_RNIDLTI2[5]  (.A(\int_masked_m[5] ), .B(
        \control2_m[5] ), .C(\rdata_iv_2[5] ), .Y(\rdata_iv_4[5] ));
    DFN1C0 \control2[4]  (.D(N_28), .CLK(GLA), .CLR(COREABC_0_PRESETN), 
        .Q(\control2[4]_net_1 ));
    NOR3C \int_raw_RNITUBN[7]  (.A(\int_raw[7]_net_1 ), .B(
        \control2[7]_net_1 ), .C(N_126), .Y(\int_masked_m[7] ));
    DFN1C0 \int_raw[2]  (.D(\int_raw_36[2] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\int_raw[2]_net_1 ));
    OA1B \control1_RNIDVMH6[1]  (.A(\rdata_0_iv_2[1] ), .B(
        \rdata_0_iv_3[1] ), .C(N_62), .Y(\prdata_regs[1] ));
    DFN1C0 \control2[2]  (.D(N_32), .CLK(GLA), .CLR(COREABC_0_PRESETN), 
        .Q(cfg_cmdsize[1]));
    DFN1E1C0 \CLK_DIV[5]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[5]), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(N_120), .Q(clk_div_val[5]));
    OR3B clr_txfifo_5_0_o2 (.A(CoreAPB3_0_APBmslave0_PWRITE), .B(
        CoreAPB3_0_APBmslave0_PADDR_0_d0), .C(N_62), .Y(N_66));
    MX2 \int_raw_RNITNGKH[3]  (.A(\prdata_regs[5] ), .B(
        rx_fifo_data_out[5]), .S(un1_PADDR), .Y(
        CoreAPB3_0_APBmslave0_PRDATA[5]));
    NOR2B \control1_RNIO9RL[2]  (.A(\control1[2]_net_1 ), .B(control15)
        , .Y(\control1_m[2] ));
    NOR2B \cfg_ssel_RNIARKT[0]  (.A(cfg_ssel_0), .B(control19), .Y(
        \cfg_ssel_m[0] ));
    NOR2B \CLK_DIV_RNI482K[4]  (.A(clk_div_val[4]), .B(control110), .Y(
        \CLK_DIV_m[4] ));
    DFN1E1C0 \control1[7]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[7]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_118), .Q(
        \control1[7]_net_1 ));
    NOR2B \cfg_ssel_RNIG1LT[6]  (.A(\cfg_ssel[6]_net_1 ), .B(control19)
        , .Y(\cfg_ssel_m[6] ));
    AO1A \int_raw_RNO[4]  (.A(N_85), .B(\int_raw[4]_net_1 ), .C(
        rx_cmdsize), .Y(\int_raw_42[4] ));
    AO1 \int_raw_RNIOAJ41[5]  (.A(\int_raw[5]_net_1 ), .B(rdata15), .C(
        \control1_m[5] ), .Y(\rdata_iv_2[5] ));
    AO1A \int_raw_RNO[5]  (.A(N_84), .B(\int_raw[5]_net_1 ), .C(
        rx_pktend), .Y(\int_raw_45[5] ));
    AO1C \int_raw_RNO[7]  (.A(N_82), .B(\int_raw[7]_net_1 ), .C(
        tx_fifo_full), .Y(\int_raw_51[7] ));
    AO1 \int_raw_RNIRT001[3]  (.A(\int_raw[3]_net_1 ), .B(rdata15), .C(
        tx_fifo_full_m_net_1), .Y(\rdata_0_iv_2[3] ));
    NOR2B \cfg_ssel_RNIEVKT[4]  (.A(\cfg_ssel[4]_net_1 ), .B(control19)
        , .Y(\cfg_ssel_m[4] ));
    DFN1E1C0 \cfg_ssel[6]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[6]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_119), .Q(
        \cfg_ssel[6]_net_1 ));
    DFN1C0 \int_raw[6]  (.D(\int_raw_48[6] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\int_raw[6]_net_1 ));
    AO1 \control1_RNIG2J41[1]  (.A(control15), .B(SPIMODE), .C(
        \int_raw_m[1] ), .Y(\rdata_0_iv_2[1] ));
    NOR2B \CLK_DIV_RNI152K[1]  (.A(clk_div_val[1]), .B(control110), .Y(
        \CLK_DIV_m[1] ));
    NOR3C \int_raw_RNO_0[1]  (.A(N_124), .B(rx_done_i_0), .C(
        CoreAPB3_0_APBmslave0_PWDATA[1]), .Y(N_117));
    OR3 \int_raw_RNI06QH2[2]  (.A(\int_masked_m[2] ), .B(
        \control2_m[3] ), .C(\rdata_iv_2[2] ), .Y(\rdata_iv_4[2] ));
    NOR2B \sticky_RNINDCA1[0]  (.A(\status_byte_m_0_a2_0[1] ), .B(
        rdata16), .Y(\status_byte_m[1] ));
    DFN1C0 \sticky[1]  (.D(N_46), .CLK(GLA), .CLR(COREABC_0_PRESETN), 
        .Q(\sticky[1]_net_1 ));
    DFN1C0 \int_raw[5]  (.D(\int_raw_45[5] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\int_raw[5]_net_1 ));
    NOR3A un1_CLK_DIV_1_sqmuxa_2_i_a2_0 (.A(
        CoreAPB3_0_APBmslave0_PWRITE), .B(N_62), .C(N_61), .Y(N_122));
    AO1 \int_raw_RNIQCJ41[6]  (.A(\int_raw[6]_net_1 ), .B(rdata15), .C(
        \control1_m[6] ), .Y(\rdata_iv_2[6] ));
    NOR2B tx_fifo_full_m (.A(tx_fifo_full), .B(rdata16), .Y(
        tx_fifo_full_m_net_1));
    DFN1C0 \int_raw[1]  (.D(N_52), .CLK(GLA), .CLR(COREABC_0_PRESETN), 
        .Q(\int_raw[1]_net_1 ));
    DFN1E1C0 \cfg_ssel[5]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[5]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_119), .Q(
        \cfg_ssel[5]_net_1 ));
    NOR3B control110_0_a2_0_0 (.A(CoreAPB3_0_APBmslave0_PADDR_2), .B(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .C(
        CoreAPB3_0_APBmslave0_PADDR_3), .Y(control110_0_a2_0_net_1));
    DFN1P0 \int_raw[7]  (.D(\int_raw_51[7] ), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .Q(\int_raw[7]_net_1 ));
    OR3 \int_raw_RNI8GTI2[4]  (.A(\control2_m[4] ), .B(
        \int_masked_m[4] ), .C(\rdata_iv_2[4] ), .Y(\rdata_iv_4[4] ));
    NOR2A rdata15_0_a2_0 (.A(CoreAPB3_0_APBmslave0_PADDR_1_0), .B(N_64)
        , .Y(N_128));
    AO1C \int_raw_RNO[6]  (.A(N_83), .B(\int_raw[6]_net_1 ), .C(
        rx_fifo_empty), .Y(\int_raw_48[6] ));
    DFN1E1C0 \control1[3]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[3]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_118), .Q(
        \control1[3]_net_1 ));
    DFN1C0 \int_raw[4]  (.D(\int_raw_42[4] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\int_raw[4]_net_1 ));
    AO1B \int_raw_RNO[3]  (.A(SYNC2_stxp_dataerr), .B(
        SYNC3_stxp_dataerr_i_0), .C(N_18), .Y(\int_raw_39[3] ));
    NOR3B first_frame_m (.A(rdata16), .B(fifo_mem_q_0), .C(
        rx_fifo_empty), .Y(first_frame_m_net_1));
    AO1 \CLK_DIV_RNIAVMH1[0]  (.A(clk_div_val[0]), .B(control110), .C(
        \cfg_ssel_m[0] ), .Y(\rdata_iv_0[0] ));
    AO1 \control1_RNIM8J41[4]  (.A(\control1[4]_net_1 ), .B(control15), 
        .C(\int_raw_m[4] ), .Y(\rdata_iv_2[4] ));
    DFN1E1C0 \CLK_DIV[0]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[0]), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(N_120), .Q(clk_div_val[0]));
    AO1 \cfg_ssel_RNI8UPE2[2]  (.A(rx_fifo_empty), .B(rdata16), .C(
        \rdata_iv_0[2] ), .Y(\rdata_iv_3[2] ));
    MX2 \int_raw_RNIGVRBH[2]  (.A(\prdata_regs[4] ), .B(
        rx_fifo_data_out[4]), .S(un1_PADDR), .Y(
        CoreAPB3_0_APBmslave0_PRDATA[4]));
    DFN1E1C0 \cfg_ssel[0]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[0]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_119), .Q(cfg_ssel_0));
    OR2 control15_0_o2 (.A(CoreAPB3_0_APBmslave0_PADDR_3), .B(
        CoreAPB3_0_APBmslave0_PADDR_2), .Y(N_61));
    OR3 \control2_6_i_o2[7]  (.A(CoreAPB3_0_APBmslave0_PADDR_0[2]), .B(
        N_64), .C(N_66), .Y(N_67));
    NOR2B \control1_RNISDRL[6]  (.A(cfg_frameurun), .B(control15), .Y(
        \control1_m[6] ));
    DFN1E1C0 \CLK_DIV[4]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[4]), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(N_120), .Q(clk_div_val[4]));
    DFN1E1C0 \CLK_DIV[6]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[6]), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(N_120), .Q(clk_div_val[6]));
    OR3 \int_raw_RNIC2F02[2]  (.A(\cfg_ssel_m[4] ), .B(\CLK_DIV_m[4] ), 
        .C(\int_raw_m_0[2] ), .Y(\rdata_iv_3[4] ));
    MX2 \control1_RNICD2GH[1]  (.A(\prdata_regs[1] ), .B(
        rx_fifo_data_out[1]), .S(un1_PADDR), .Y(
        CoreAPB3_0_APBmslave0_PRDATA[1]));
    OA1B \int_raw_RNITRED6[3]  (.A(\rdata_iv_3[5] ), .B(
        \rdata_iv_4[5] ), .C(N_62), .Y(\prdata_regs[5] ));
    OR3 \int_raw_RNIIQTI2[6]  (.A(\int_masked_m[6] ), .B(
        \control2_m[6] ), .C(\rdata_iv_2[6] ), .Y(\rdata_iv_4[6] ));
    NOR3A control19_0_a2_0 (.A(CoreAPB3_0_APBmslave0_PADDR_1_0), .B(
        CoreAPB3_0_APBmslave0_PADDR_0[4]), .C(
        CoreAPB3_0_APBmslave0_PADDR_0_d0), .Y(N_123));
    DFN1E1C0 \CLK_DIV[7]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[7]), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(N_120), .Q(clk_div_val[7]));
    DFN1C0 \control2[7]  (.D(N_22), .CLK(GLA), .CLR(COREABC_0_PRESETN), 
        .Q(\control2[7]_net_1 ));
    NOR3C \control1_RNIHG8M[3]  (.A(\control1[3]_net_1 ), .B(
        \int_raw[0]_net_1 ), .C(N_126), .Y(\int_masked_m[0] ));
    NOR2B \int_raw_RNO_0[7]  (.A(N_124), .B(
        CoreAPB3_0_APBmslave0_PWDATA[7]), .Y(N_82));
    NOR3C \control1_RNIML8M[5]  (.A(\int_raw[3]_net_1 ), .B(
        \control1[5]_net_1 ), .C(N_126), .Y(\int_masked_m[3] ));
    DFN1E1C0 \control1[2]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[2]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_118), .Q(
        \control1[2]_net_1 ));
    OA1B \int_raw_RNI95MQ6[2]  (.A(\rdata_iv_3[2] ), .B(
        \rdata_iv_4[2] ), .C(N_62), .Y(\prdata_regs[2] ));
    DFN1C0 \int_raw[0]  (.D(N_48), .CLK(GLA), .CLR(COREABC_0_PRESETN), 
        .Q(\int_raw[0]_net_1 ));
    AO1B \int_raw_RNO_0[3]  (.A(N_124), .B(
        CoreAPB3_0_APBmslave0_PWDATA[3]), .C(\int_raw[3]_net_1 ), .Y(
        N_18));
    NOR2B \control1_RNIM7RL[0]  (.A(cfg_enable), .B(control15), .Y(
        \control1_m[0] ));
    NOR2B \control2_RNIUHUM[7]  (.A(\control2[7]_net_1 ), .B(control17)
        , .Y(\control2_m[7] ));
    NOR2B \int_raw_RNIQQNE[2]  (.A(\int_raw[2]_net_1 ), .B(rdata16), 
        .Y(\int_raw_m_0[2] ));
    OA1B \int_raw_RNITJIO6[6]  (.A(\rdata_iv_3[6] ), .B(
        \rdata_iv_4[6] ), .C(N_62), .Y(\prdata_regs[6] ));
    NOR3B un1_CLK_DIV_1_sqmuxa_1_i_a2 (.A(CoreAPB3_0_APBmslave0_PWRITE)
        , .B(control19), .C(N_62), .Y(N_119));
    OR3 \CLK_DIV_RNIV5RT2[3]  (.A(\cfg_ssel_m[3] ), .B(\CLK_DIV_m[3] ), 
        .C(\rdata_0_iv_1[3] ), .Y(\rdata_0_iv_3[3] ));
    AO1 \control1_RNIF04C1[3]  (.A(\control1[3]_net_1 ), .B(control15), 
        .C(\int_masked_m[3] ), .Y(\rdata_0_iv_1[3] ));
    OR2B \control1_RNIDA1F[0]  (.A(cfg_enable), .B(SPIMODE), .Y(
        SPISS_2_0));
    DFN1E1C0 \cfg_ssel[4]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[4]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_119), .Q(
        \cfg_ssel[4]_net_1 ));
    OA1A \control1_RNIKCRP[1]  (.A(SPIMODE), .B(master_ssel_out), .C(
        rdata16), .Y(ssel_m));
    DFN1E1C0 \control1[1]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[1]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_118), .Q(SPIMODE));
    NOR2B \CLK_DIV_RNI592K[5]  (.A(clk_div_val[5]), .B(control110), .Y(
        \CLK_DIV_m[5] ));
    DFN1E1C0 \control1[4]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[4]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(N_118), .Q(
        \control1[4]_net_1 ));
    OR3 \CLK_DIV_RNISR1J3[1]  (.A(\cfg_ssel_m[1] ), .B(\CLK_DIV_m[1] ), 
        .C(\rdata_0_iv_1[1] ), .Y(\rdata_0_iv_3[1] ));
    AO1 \control2_RNI9S6D1[1]  (.A(cfg_cmdsize[0]), .B(control17), .C(
        \int_masked_m[0] ), .Y(\rdata_iv_1[0] ));
    MX2 \int_raw_RNI2SAMG[3]  (.A(\prdata_regs[3] ), .B(
        rx_fifo_data_out[3]), .S(un1_PADDR), .Y(
        CoreAPB3_0_APBmslave0_PRDATA[3]));
    DFN1C0 \int_raw[3]  (.D(\int_raw_39[3] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\int_raw[3]_net_1 ));
    NOR2A control15_0_a2 (.A(N_127), .B(N_61), .Y(control15));
    
endmodule


module spi_control_8s(
       CoreAPB3_0_APBmslave0_PADDR,
       CoreAPB3_0_APBmslave0_PADDR_0_0,
       CoreAPB3_0_APBmslave0_PADDR_1_0,
       N_15,
       tx_fifo_last_in,
       rx_fifo_read,
       tx_fifo_write,
       un1_PADDR,
       N_62,
       CoreAPB3_0_APBmslave0_PWRITE
    );
input  [6:3] CoreAPB3_0_APBmslave0_PADDR;
input  CoreAPB3_0_APBmslave0_PADDR_0_0;
input  CoreAPB3_0_APBmslave0_PADDR_1_0;
output N_15;
output tx_fifo_last_in;
output rx_fifo_read;
output tx_fifo_write;
output un1_PADDR;
input  N_62;
input  CoreAPB3_0_APBmslave0_PWRITE;

    wire tx_fifo_last_0_a2_1_net_1, rx_fifo_read_0_a2_1_net_1, 
        tx_fifo_write_0_a2_0_net_1, rx_fifo_read_0_a2_1_0_net_1, 
        un1_PADDR_1_net_1, N_18, GND, VCC;
    
    NOR2A rx_fifo_read_0_a2_1 (.A(rx_fifo_read_0_a2_1_0_net_1), .B(
        N_62), .Y(N_18));
    NOR2B rx_fifo_read_0_a2 (.A(rx_fifo_read_0_a2_1_net_1), .B(N_18), 
        .Y(rx_fifo_read));
    NOR3A un1_PADDR_inst_1 (.A(un1_PADDR_1_net_1), .B(
        CoreAPB3_0_APBmslave0_PADDR_0_0), .C(
        CoreAPB3_0_APBmslave0_PADDR_1_0), .Y(un1_PADDR));
    XA1 tx_fifo_write_0_a2_0 (.A(CoreAPB3_0_APBmslave0_PADDR_1_0), .B(
        CoreAPB3_0_APBmslave0_PADDR[5]), .C(
        CoreAPB3_0_APBmslave0_PWRITE), .Y(tx_fifo_write_0_a2_0_net_1));
    NOR2B tx_fifo_write_0_a2 (.A(tx_fifo_write_0_a2_0_net_1), .B(N_18), 
        .Y(tx_fifo_write));
    NOR3B tx_fifo_last_0_a2_1 (.A(CoreAPB3_0_APBmslave0_PADDR[5]), .B(
        CoreAPB3_0_APBmslave0_PWRITE), .C(
        CoreAPB3_0_APBmslave0_PADDR_1_0), .Y(tx_fifo_last_0_a2_1_net_1)
        );
    VCC VCC_i (.Y(VCC));
    NOR3A rx_fifo_read_0_a2_1_0 (.A(CoreAPB3_0_APBmslave0_PADDR[3]), 
        .B(CoreAPB3_0_APBmslave0_PADDR_0_0), .C(
        CoreAPB3_0_APBmslave0_PADDR[6]), .Y(
        rx_fifo_read_0_a2_1_0_net_1));
    NOR2B tx_fifo_last_0_a2 (.A(tx_fifo_last_0_a2_1_net_1), .B(N_18), 
        .Y(tx_fifo_last_in));
    NOR2A rx_fifo_read_0_a2_2 (.A(CoreAPB3_0_APBmslave0_PADDR[3]), .B(
        CoreAPB3_0_APBmslave0_PADDR[4]), .Y(N_15));
    GND GND_i (.Y(GND));
    NOR3A un1_PADDR_1 (.A(CoreAPB3_0_APBmslave0_PADDR[3]), .B(
        CoreAPB3_0_APBmslave0_PADDR[5]), .C(
        CoreAPB3_0_APBmslave0_PADDR[6]), .Y(un1_PADDR_1_net_1));
    NOR3 rx_fifo_read_0_a2_1_1 (.A(CoreAPB3_0_APBmslave0_PADDR_1_0), 
        .B(CoreAPB3_0_APBmslave0_PADDR[5]), .C(
        CoreAPB3_0_APBmslave0_PWRITE), .Y(rx_fifo_read_0_a2_1_net_1));
    
endmodule


module spi_8s_8s_20s_4s_0_1_1_0s(
       CoreAPB3_0_APBmslave0_PADDR,
       CoreAPB3_0_APBmslave0_PADDR_1_0,
       CoreAPB3_0_APBmslave0_PADDR_0,
       CoreAPB3_0_APBmslave0_PRDATA,
       CoreAPB3_0_APBmslave0_PWDATA,
       CoreAPB3_0_APBmslave0_PWDATA_0,
       SPISS_c,
       SPISDO_c,
       SPISDI_c,
       SPISCLKO_c,
       N_58,
       CoreAPB3_0_APBmslave0_PENABLE,
       N_57,
       N_15_0,
       CoreAPB3_0_APBmslave0_PWRITE,
       GLA,
       COREABC_0_PRESETN
    );
input  [6:3] CoreAPB3_0_APBmslave0_PADDR;
input  CoreAPB3_0_APBmslave0_PADDR_1_0;
input  [4:2] CoreAPB3_0_APBmslave0_PADDR_0;
output [7:0] CoreAPB3_0_APBmslave0_PRDATA;
input  [7:0] CoreAPB3_0_APBmslave0_PWDATA;
input  [7:0] CoreAPB3_0_APBmslave0_PWDATA_0;
output SPISS_c;
output SPISDO_c;
input  SPISDI_c;
output SPISCLKO_c;
input  N_58;
input  CoreAPB3_0_APBmslave0_PENABLE;
input  N_57;
input  N_15_0;
input  CoreAPB3_0_APBmslave0_PWRITE;
input  GLA;
input  COREABC_0_PRESETN;

    wire \SPISS_2[0] , \clk_div_val[0] , \clk_div_val[1] , 
        \clk_div_val[2] , \clk_div_val[3] , \clk_div_val[4] , 
        \clk_div_val[5] , \clk_div_val[6] , \clk_div_val[7] , 
        \rx_fifo_data_out[0] , \rx_fifo_data_out[1] , 
        \rx_fifo_data_out[2] , \rx_fifo_data_out[3] , 
        \rx_fifo_data_out[4] , \rx_fifo_data_out[5] , 
        \rx_fifo_data_out[6] , \rx_fifo_data_out[7] , \cfg_cmdsize[0] , 
        \cfg_cmdsize[1] , \cfg_cmdsize[2] , \cfg_ssel[0] , 
        \fifo_mem_q[8] , fiforsttx, fiforstrx, tx_fifo_full, un1_PADDR, 
        rx_fifo_read, tx_fifo_write, master_ssel_out, cfg_frameurun, 
        cfg_enable, rx_pktend, rx_cmdsize, SYNC3_stxp_dataerr_i_0, 
        SYNC2_stxp_dataerr, rx_channel_overflow, rx_done_i_0, tx_done, 
        N_15, N_62, SPIMODE, rx_fifo_empty, active, tx_fifo_last_in, 
        \tx_fifo_data_out[0] , \tx_fifo_data_out[1] , 
        \tx_fifo_data_out[2] , \tx_fifo_data_out[3] , 
        \tx_fifo_data_out[4] , \tx_fifo_data_out[5] , 
        \tx_fifo_data_out[6] , \tx_fifo_data_out[7] , tx_fifo_last_out, 
        tx_fifo_read, tx_fifo_empty, tx_fifo_empty_i, 
        \rx_fifo_data_in[0] , \rx_fifo_data_in[1] , 
        \rx_fifo_data_in[2] , \rx_fifo_data_in[3] , 
        \rx_fifo_data_in[4] , \rx_fifo_data_in[5] , 
        \rx_fifo_data_in[6] , \rx_fifo_data_in[7] , rx_fifo_first_in, 
        rx_fifo_write, GND, VCC;
    
    spi_chanctrl_Z4 UCC (.rx_fifo_data_in({\rx_fifo_data_in[7] , 
        \rx_fifo_data_in[6] , \rx_fifo_data_in[5] , 
        \rx_fifo_data_in[4] , \rx_fifo_data_in[3] , 
        \rx_fifo_data_in[2] , \rx_fifo_data_in[1] , 
        \rx_fifo_data_in[0] }), .clk_div_val({\clk_div_val[7] , 
        \clk_div_val[6] , \clk_div_val[5] , \clk_div_val[4] , 
        \clk_div_val[3] , \clk_div_val[2] , \clk_div_val[1] , 
        \clk_div_val[0] }), .tx_fifo_data_out({\tx_fifo_data_out[7] , 
        \tx_fifo_data_out[6] , \tx_fifo_data_out[5] , 
        \tx_fifo_data_out[4] , \tx_fifo_data_out[3] , 
        \tx_fifo_data_out[2] , \tx_fifo_data_out[1] , 
        \tx_fifo_data_out[0] }), .cfg_cmdsize({\cfg_cmdsize[2] , 
        \cfg_cmdsize[1] , \cfg_cmdsize[0] }), .cfg_ssel_0(
        \cfg_ssel[0] ), .SPISS_2_0(\SPISS_2[0] ), .rx_fifo_first_in(
        rx_fifo_first_in), .rx_cmdsize(rx_cmdsize), .rx_pktend(
        rx_pktend), .rx_done_i_0(rx_done_i_0), .tx_fifo_empty_i(
        tx_fifo_empty_i), .SYNC3_stxp_dataerr_i_0(
        SYNC3_stxp_dataerr_i_0), .SPISCLKO_c(SPISCLKO_c), .GLA(GLA), 
        .cfg_frameurun(cfg_frameurun), .tx_fifo_read(tx_fifo_read), 
        .tx_fifo_last_out(tx_fifo_last_out), .SPISDI_c(SPISDI_c), 
        .cfg_enable(cfg_enable), .tx_done(tx_done), .SPISDO_c(SPISDO_c)
        , .SPIMODE(SPIMODE), .active(active), .master_ssel_out(
        master_ssel_out), .SPISS_c(SPISS_c), .rx_fifo_write(
        rx_fifo_write), .tx_fifo_empty(tx_fifo_empty), 
        .SYNC2_stxp_dataerr(SYNC2_stxp_dataerr), .COREABC_0_PRESETN(
        COREABC_0_PRESETN));
    VCC VCC_i (.Y(VCC));
    spi_fifo_8s_20s_5_1 UTXF (.CoreAPB3_0_APBmslave0_PWDATA({
        CoreAPB3_0_APBmslave0_PWDATA[7], 
        CoreAPB3_0_APBmslave0_PWDATA[6], 
        CoreAPB3_0_APBmslave0_PWDATA[5], 
        CoreAPB3_0_APBmslave0_PWDATA[4], 
        CoreAPB3_0_APBmslave0_PWDATA[3], 
        CoreAPB3_0_APBmslave0_PWDATA[2], 
        CoreAPB3_0_APBmslave0_PWDATA[1], 
        CoreAPB3_0_APBmslave0_PWDATA[0]}), 
        .CoreAPB3_0_APBmslave0_PWDATA_0({
        CoreAPB3_0_APBmslave0_PWDATA_0[7], 
        CoreAPB3_0_APBmslave0_PWDATA_0[6], 
        CoreAPB3_0_APBmslave0_PWDATA_0[5], 
        CoreAPB3_0_APBmslave0_PWDATA_0[4], 
        CoreAPB3_0_APBmslave0_PWDATA_0[3], 
        CoreAPB3_0_APBmslave0_PWDATA_0[2], 
        CoreAPB3_0_APBmslave0_PWDATA_0[1], 
        CoreAPB3_0_APBmslave0_PWDATA_0[0]}), .tx_fifo_data_out({
        \tx_fifo_data_out[7] , \tx_fifo_data_out[6] , 
        \tx_fifo_data_out[5] , \tx_fifo_data_out[4] , 
        \tx_fifo_data_out[3] , \tx_fifo_data_out[2] , 
        \tx_fifo_data_out[1] , \tx_fifo_data_out[0] }), 
        .tx_fifo_last_in(tx_fifo_last_in), .tx_fifo_last_out(
        tx_fifo_last_out), .tx_fifo_write(tx_fifo_write), 
        .tx_fifo_read(tx_fifo_read), .tx_fifo_full(tx_fifo_full), 
        .fiforsttx(fiforsttx), .tx_fifo_empty(tx_fifo_empty), 
        .tx_fifo_empty_i(tx_fifo_empty_i), .COREABC_0_PRESETN(
        COREABC_0_PRESETN), .GLA(GLA));
    spi_fifo_8s_20s_5_0 URXF (.rx_fifo_data_in({\rx_fifo_data_in[7] , 
        \rx_fifo_data_in[6] , \rx_fifo_data_in[5] , 
        \rx_fifo_data_in[4] , \rx_fifo_data_in[3] , 
        \rx_fifo_data_in[2] , \rx_fifo_data_in[1] , 
        \rx_fifo_data_in[0] }), .rx_fifo_data_out({
        \rx_fifo_data_out[7] , \rx_fifo_data_out[6] , 
        \rx_fifo_data_out[5] , \rx_fifo_data_out[4] , 
        \rx_fifo_data_out[3] , \rx_fifo_data_out[2] , 
        \rx_fifo_data_out[1] , \rx_fifo_data_out[0] }), .fifo_mem_q_0(
        \fifo_mem_q[8] ), .rx_fifo_first_in(rx_fifo_first_in), 
        .rx_fifo_read(rx_fifo_read), .rx_channel_overflow(
        rx_channel_overflow), .rx_fifo_empty(rx_fifo_empty), 
        .rx_fifo_write(rx_fifo_write), .fiforstrx(fiforstrx), 
        .COREABC_0_PRESETN(COREABC_0_PRESETN), .GLA(GLA));
    spi_rf_8s_4s_0 URF (.CoreAPB3_0_APBmslave0_PWDATA_0({
        CoreAPB3_0_APBmslave0_PWDATA_0[7], 
        CoreAPB3_0_APBmslave0_PWDATA_0[6], 
        CoreAPB3_0_APBmslave0_PWDATA_0[5], 
        CoreAPB3_0_APBmslave0_PWDATA_0[4], 
        CoreAPB3_0_APBmslave0_PWDATA_0[3], 
        CoreAPB3_0_APBmslave0_PWDATA_0[2], 
        CoreAPB3_0_APBmslave0_PWDATA_0[1], 
        CoreAPB3_0_APBmslave0_PWDATA_0[0]}), .SPISS_2_0(\SPISS_2[0] ), 
        .clk_div_val({\clk_div_val[7] , \clk_div_val[6] , 
        \clk_div_val[5] , \clk_div_val[4] , \clk_div_val[3] , 
        \clk_div_val[2] , \clk_div_val[1] , \clk_div_val[0] }), 
        .CoreAPB3_0_APBmslave0_PWDATA({CoreAPB3_0_APBmslave0_PWDATA[7], 
        CoreAPB3_0_APBmslave0_PWDATA[6], 
        CoreAPB3_0_APBmslave0_PWDATA[5], 
        CoreAPB3_0_APBmslave0_PWDATA[4], 
        CoreAPB3_0_APBmslave0_PWDATA[3], 
        CoreAPB3_0_APBmslave0_PWDATA[2], 
        CoreAPB3_0_APBmslave0_PWDATA[1], 
        CoreAPB3_0_APBmslave0_PWDATA[0]}), .rx_fifo_data_out({
        \rx_fifo_data_out[7] , \rx_fifo_data_out[6] , 
        \rx_fifo_data_out[5] , \rx_fifo_data_out[4] , 
        \rx_fifo_data_out[3] , \rx_fifo_data_out[2] , 
        \rx_fifo_data_out[1] , \rx_fifo_data_out[0] }), 
        .CoreAPB3_0_APBmslave0_PRDATA({CoreAPB3_0_APBmslave0_PRDATA[7], 
        CoreAPB3_0_APBmslave0_PRDATA[6], 
        CoreAPB3_0_APBmslave0_PRDATA[5], 
        CoreAPB3_0_APBmslave0_PRDATA[4], 
        CoreAPB3_0_APBmslave0_PRDATA[3], 
        CoreAPB3_0_APBmslave0_PRDATA[2], 
        CoreAPB3_0_APBmslave0_PRDATA[1], 
        CoreAPB3_0_APBmslave0_PRDATA[0]}), 
        .CoreAPB3_0_APBmslave0_PADDR_2(CoreAPB3_0_APBmslave0_PADDR[5]), 
        .CoreAPB3_0_APBmslave0_PADDR_3(CoreAPB3_0_APBmslave0_PADDR[6]), 
        .CoreAPB3_0_APBmslave0_PADDR_0_d0(
        CoreAPB3_0_APBmslave0_PADDR[3]), 
        .CoreAPB3_0_APBmslave0_PADDR_0({
        CoreAPB3_0_APBmslave0_PADDR_0[4], 
        CoreAPB3_0_APBmslave0_PADDR_0[3], 
        CoreAPB3_0_APBmslave0_PADDR_0[2]}), 
        .CoreAPB3_0_APBmslave0_PADDR_1_0(
        CoreAPB3_0_APBmslave0_PADDR_1_0), .cfg_cmdsize({
        \cfg_cmdsize[2] , \cfg_cmdsize[1] , \cfg_cmdsize[0] }), 
        .cfg_ssel_0(\cfg_ssel[0] ), .fifo_mem_q_0(\fifo_mem_q[8] ), 
        .fiforsttx(fiforsttx), .COREABC_0_PRESETN(COREABC_0_PRESETN), 
        .GLA(GLA), .fiforstrx(fiforstrx), .tx_fifo_full(tx_fifo_full), 
        .un1_PADDR(un1_PADDR), .rx_fifo_read(rx_fifo_read), 
        .tx_fifo_write(tx_fifo_write), .CoreAPB3_0_APBmslave0_PWRITE(
        CoreAPB3_0_APBmslave0_PWRITE), .master_ssel_out(
        master_ssel_out), .cfg_frameurun(cfg_frameurun), .cfg_enable(
        cfg_enable), .rx_pktend(rx_pktend), .rx_cmdsize(rx_cmdsize), 
        .SYNC3_stxp_dataerr_i_0(SYNC3_stxp_dataerr_i_0), 
        .SYNC2_stxp_dataerr(SYNC2_stxp_dataerr), .rx_channel_overflow(
        rx_channel_overflow), .rx_done_i_0(rx_done_i_0), .tx_done(
        tx_done), .N_15(N_15), .N_15_0(N_15_0), .N_57(N_57), 
        .CoreAPB3_0_APBmslave0_PENABLE(CoreAPB3_0_APBmslave0_PENABLE), 
        .N_58(N_58), .N_62(N_62), .SPIMODE(SPIMODE), .rx_fifo_empty(
        rx_fifo_empty), .active(active));
    spi_control_8s UCON (.CoreAPB3_0_APBmslave0_PADDR({
        CoreAPB3_0_APBmslave0_PADDR[6], CoreAPB3_0_APBmslave0_PADDR[5], 
        CoreAPB3_0_APBmslave0_PADDR[4], CoreAPB3_0_APBmslave0_PADDR[3]})
        , .CoreAPB3_0_APBmslave0_PADDR_0_0(
        CoreAPB3_0_APBmslave0_PADDR_0[4]), 
        .CoreAPB3_0_APBmslave0_PADDR_1_0(
        CoreAPB3_0_APBmslave0_PADDR_1_0), .N_15(N_15), 
        .tx_fifo_last_in(tx_fifo_last_in), .rx_fifo_read(rx_fifo_read), 
        .tx_fifo_write(tx_fifo_write), .un1_PADDR(un1_PADDR), .N_62(
        N_62), .CoreAPB3_0_APBmslave0_PWRITE(
        CoreAPB3_0_APBmslave0_PWRITE));
    GND GND_i (.Y(GND));
    
endmodule


module CORESPI_Z5(
       CoreAPB3_0_APBmslave0_PWDATA_0,
       CoreAPB3_0_APBmslave0_PWDATA,
       CoreAPB3_0_APBmslave0_PRDATA,
       CoreAPB3_0_APBmslave0_PADDR_0,
       CoreAPB3_0_APBmslave0_PADDR_1_0,
       CoreAPB3_0_APBmslave0_PADDR,
       COREABC_0_PRESETN,
       GLA,
       CoreAPB3_0_APBmslave0_PWRITE,
       N_15_0,
       N_57,
       CoreAPB3_0_APBmslave0_PENABLE,
       N_58,
       SPISCLKO_c,
       SPISDI_c,
       SPISDO_c,
       SPISS_c
    );
input  [7:0] CoreAPB3_0_APBmslave0_PWDATA_0;
input  [7:0] CoreAPB3_0_APBmslave0_PWDATA;
output [7:0] CoreAPB3_0_APBmslave0_PRDATA;
input  [4:2] CoreAPB3_0_APBmslave0_PADDR_0;
input  CoreAPB3_0_APBmslave0_PADDR_1_0;
input  [6:3] CoreAPB3_0_APBmslave0_PADDR;
input  COREABC_0_PRESETN;
input  GLA;
input  CoreAPB3_0_APBmslave0_PWRITE;
input  N_15_0;
input  N_57;
input  CoreAPB3_0_APBmslave0_PENABLE;
input  N_58;
output SPISCLKO_c;
input  SPISDI_c;
output SPISDO_c;
output SPISS_c;

    wire GND, VCC;
    
    spi_8s_8s_20s_4s_0_1_1_0s USPI (.CoreAPB3_0_APBmslave0_PADDR({
        CoreAPB3_0_APBmslave0_PADDR[6], CoreAPB3_0_APBmslave0_PADDR[5], 
        CoreAPB3_0_APBmslave0_PADDR[4], CoreAPB3_0_APBmslave0_PADDR[3]})
        , .CoreAPB3_0_APBmslave0_PADDR_1_0(
        CoreAPB3_0_APBmslave0_PADDR_1_0), 
        .CoreAPB3_0_APBmslave0_PADDR_0({
        CoreAPB3_0_APBmslave0_PADDR_0[4], 
        CoreAPB3_0_APBmslave0_PADDR_0[3], 
        CoreAPB3_0_APBmslave0_PADDR_0[2]}), 
        .CoreAPB3_0_APBmslave0_PRDATA({CoreAPB3_0_APBmslave0_PRDATA[7], 
        CoreAPB3_0_APBmslave0_PRDATA[6], 
        CoreAPB3_0_APBmslave0_PRDATA[5], 
        CoreAPB3_0_APBmslave0_PRDATA[4], 
        CoreAPB3_0_APBmslave0_PRDATA[3], 
        CoreAPB3_0_APBmslave0_PRDATA[2], 
        CoreAPB3_0_APBmslave0_PRDATA[1], 
        CoreAPB3_0_APBmslave0_PRDATA[0]}), 
        .CoreAPB3_0_APBmslave0_PWDATA({CoreAPB3_0_APBmslave0_PWDATA[7], 
        CoreAPB3_0_APBmslave0_PWDATA[6], 
        CoreAPB3_0_APBmslave0_PWDATA[5], 
        CoreAPB3_0_APBmslave0_PWDATA[4], 
        CoreAPB3_0_APBmslave0_PWDATA[3], 
        CoreAPB3_0_APBmslave0_PWDATA[2], 
        CoreAPB3_0_APBmslave0_PWDATA[1], 
        CoreAPB3_0_APBmslave0_PWDATA[0]}), 
        .CoreAPB3_0_APBmslave0_PWDATA_0({
        CoreAPB3_0_APBmslave0_PWDATA_0[7], 
        CoreAPB3_0_APBmslave0_PWDATA_0[6], 
        CoreAPB3_0_APBmslave0_PWDATA_0[5], 
        CoreAPB3_0_APBmslave0_PWDATA_0[4], 
        CoreAPB3_0_APBmslave0_PWDATA_0[3], 
        CoreAPB3_0_APBmslave0_PWDATA_0[2], 
        CoreAPB3_0_APBmslave0_PWDATA_0[1], 
        CoreAPB3_0_APBmslave0_PWDATA_0[0]}), .SPISS_c(SPISS_c), 
        .SPISDO_c(SPISDO_c), .SPISDI_c(SPISDI_c), .SPISCLKO_c(
        SPISCLKO_c), .N_58(N_58), .CoreAPB3_0_APBmslave0_PENABLE(
        CoreAPB3_0_APBmslave0_PENABLE), .N_57(N_57), .N_15_0(N_15_0), 
        .CoreAPB3_0_APBmslave0_PWRITE(CoreAPB3_0_APBmslave0_PWRITE), 
        .GLA(GLA), .COREABC_0_PRESETN(COREABC_0_PRESETN));
    VCC VCC_i (.Y(VCC));
    GND GND_i (.Y(GND));
    
endmodule


module INFRAME_FIFO1(
       INFRAME_FIFO1_0_Q,
       INREG_CH1_0_Q,
       fifo_apb_bridge_0_FIFO_RE,
       INFRAME_FIFO1_0_EMPTY,
       INFRAME_FIFO1_0_EMPTY_i,
       WEP,
       CLKINT_0_Y,
       COREABC_0_PRESETN,
       GLA
    );
output [35:0] INFRAME_FIFO1_0_Q;
input  [31:0] INREG_CH1_0_Q;
input  fifo_apb_bridge_0_FIFO_RE;
output INFRAME_FIFO1_0_EMPTY;
output INFRAME_FIFO1_0_EMPTY_i;
input  WEP;
input  CLKINT_0_Y;
input  COREABC_0_PRESETN;
input  GLA;

    wire READ_RESET_P_2, DFN1C0_1_Q, READ_RESET_P_1, READ_RESET_P_0, 
        DVLDI_0, AND2A_0_Y, WRITE_RESET_P_0, DFN1C0_10_Q, G_49_5, 
        \RBINSYNCSHIFT[8] , \WBINNXTSHIFT[8] , N_1, G_49_4, G_49_2, 
        N_1_4, N_1_2, \RBINSYNCSHIFT[3] , \WBINNXTSHIFT[3] , G_49_1, 
        \RBINSYNCSHIFT[2] , \WBINNXTSHIFT[2] , G_49_0, 
        \WBINNXTSHIFT[1] , G_39_4, N_1_8, G_44_1, G_31_0, AO1_3_Y, 
        G_44_0, XOR2_32_Y, AND2_33_Y, AND2_10_Y, G_6_0, XOR2_41_Y, 
        AND2_32_Y, AND2_7_Y, G_43_1, XOR2_44_Y, G_43_0, XOR2_0_Y, 
        G_5_0, G_36_0, XOR2_46_Y, AND2_6_Y, AND2_3_Y, \RGRYSYNC[8] , 
        G_39_0, G_39_3, \RGRYSYNC[7] , \RGRYSYNC[6] , XNOR3_4_Y, 
        \RGRYSYNC[1] , \RGRYSYNC[2] , G_35_0, XOR2_9_Y, G_23_1, 
        NAND2_0_Y, \MEM_WADDR[0] , XOR2_19_Y, AND2_20_Y, AO1_15_Y, 
        AO1_12_Y, FULLINT, N_1_5, N_1_13, AO1_1_Y, \WBINNXTSHIFT[0] , 
        XOR2_42_Y, \WBINNXTSHIFT[6] , XOR2_52_Y, \WBINNXTSHIFT[5] , 
        XOR2_48_Y, AO1_5_Y, \WBINNXTSHIFT[7] , XOR2_25_Y, AO1_9_Y, 
        XOR2_33_Y, AO1_17_Y, \WBINNXTSHIFT[4] , XOR2_6_Y, XOR2_16_Y, 
        \RBINSYNCSHIFT[0] , \RBINSYNCSHIFT[7] , \RBINSYNCSHIFT[4] , 
        \RBINSYNCSHIFT[5] , \RBINSYNCSHIFT[6] , XOR2_20_Y, XOR2_24_Y, 
        XOR2_18_Y, XOR2_31_Y, XOR2_10_Y, XOR2_29_Y, XOR2_37_Y, 
        XOR2_17_Y, XOR2_43_Y, AND2_29_Y, MEMORYWE, \WGRYSYNC[5] , 
        READ_RESET_P, DFN1C0_16_Q, AND2_25_Y, \MEM_RADDR[1] , 
        INFRAME_FIFO1_GND, XNOR3_2_Y, \WGRYSYNC[8] , \WGRYSYNC[7] , 
        \WGRYSYNC[6] , XNOR2_8_Y, \RBINNXTSHIFT[3] , 
        \WBINSYNCSHIFT[3] , XOR2_36_Y, \MEM_RADDR[6] , AO1_21_Y, 
        AO1_20_Y, AND2_0_Y, \RBINNXTSHIFT[2] , XOR2_50_Y, AO1_10_Y, 
        \QXI[29] , DVLDI, \MEM_WADDR[8] , \RGRYSYNC[5] , \RGRYSYNC[4] , 
        \RGRYSYNC[3] , \QXI[0] , \QXI[1] , \QXI[2] , \QXI[3] , 
        \QXI[4] , \QXI[5] , \QXI[6] , \QXI[7] , \QXI[8] , \QXI[9] , 
        \QXI[10] , \QXI[11] , \QXI[12] , \QXI[13] , \QXI[14] , 
        \QXI[15] , \QXI[16] , \QXI[17] , \MEM_RADDR[0] , 
        \MEM_RADDR[2] , \MEM_RADDR[3] , \MEM_RADDR[4] , \MEM_RADDR[5] , 
        \MEM_RADDR[7] , MEMRENEG, INFRAME_FIFO1_VCC, \MEM_WADDR[1] , 
        \MEM_WADDR[2] , \MEM_WADDR[3] , \MEM_WADDR[4] , \MEM_WADDR[5] , 
        \MEM_WADDR[6] , \MEM_WADDR[7] , MEMWENEG, DFN1C0_17_Q, 
        NAND2_1_Y, XNOR3_17_Y, \RGRYSYNC[0] , \WGRY[4] , WRITE_RESET_P, 
        \RGRY[0] , XOR2_7_Y, AND3_4_Y, XNOR2_6_Y, XNOR2_3_Y, XNOR2_7_Y, 
        \QXI[22] , \WBINSYNCSHIFT[4] , \WGRYSYNC[4] , 
        \RBINNXTSHIFT[0] , XOR2_15_Y, \QXI[18] , \QXI[19] , \QXI[20] , 
        \QXI[21] , \QXI[23] , \QXI[24] , \QXI[25] , \QXI[26] , 
        \QXI[27] , \QXI[28] , \QXI[30] , \QXI[31] , \QXI[32] , 
        \QXI[33] , \QXI[34] , \QXI[35] , XOR2_28_Y, \RBINNXTSHIFT[4] , 
        DFN1C0_13_Q, \WGRY[6] , \WBINSYNCSHIFT[7] , \RBINNXTSHIFT[1] , 
        XOR2_34_Y, AND2_41_Y, XNOR3_16_Y, \WGRYSYNC[2] , \WGRYSYNC[1] , 
        XNOR3_6_Y, XNOR3_3_Y, XNOR3_9_Y, XOR2_51_Y, XOR3_1_Y, XOR2_3_Y, 
        XOR2_39_Y, \RBINNXTSHIFT[6] , \RBINNXTSHIFT[7] , XOR3_2_Y, 
        \RGRY[3] , XNOR2_16_Y, XNOR2_5_Y, \RBINNXTSHIFT[5] , 
        \WBINSYNCSHIFT[5] , \WGRY[8] , XOR2_30_Y, AND2_42_Y, 
        XNOR2_11_Y, XNOR2_13_Y, XNOR3_12_Y, DFN1C0_5_Q, AO1_19_Y, 
        AND2_18_Y, AO1_18_Y, \WGRY[7] , \WBINSYNCSHIFT[2] , 
        \WGRYSYNC[3] , DFN1C0_18_Q, DFN1C0_19_Q, XOR3_3_Y, XNOR3_1_Y, 
        AO1_13_Y, XOR2_5_Y, AND2_2_Y, \WBINSYNCSHIFT[1] , XNOR3_13_Y, 
        XOR2_13_Y, MEMORYRE, DFN1C0_3_Q, EMPTYINT, \WGRY[1] , 
        XOR2_35_Y, DFN1C0_4_Q, AO1_23_Y, XOR2_2_Y, AND2_23_Y, 
        \RGRY[7] , XOR2_11_Y, \WBINSYNCSHIFT[0] , XNOR3_14_Y, 
        XNOR3_19_Y, XNOR3_5_Y, XNOR3_10_Y, \RGRY[5] , XOR2_49_Y, 
        DFN1C0_8_Q, \WGRY[0] , XOR3_0_Y, DFN1C0_0_Q, DFN1C0_15_Q, 
        AO1_0_Y, XOR2_4_Y, AND2_12_Y, \WGRY[2] , AND2_5_Y, AO1_7_Y, 
        \RGRY[6] , XNOR3_0_Y, FULL, AO1_6_Y, AND2_34_Y, AO1_11_Y, 
        AND2_16_Y, XNOR2_15_Y, \RBINNXTSHIFT[8] , READDOMAIN_WMSB, 
        DFN1C0_7_Q, XOR2_14_Y, XOR2_27_Y, DFN1C0_2_Q, \RGRY[4] , 
        XOR2_45_Y, \WGRY[3] , XNOR3_18_Y, XOR2_23_Y, XOR2_1_Y, 
        AND2_30_Y, \WGRYSYNC[0] , DFN1C0_6_Q, XNOR3_11_Y, \WGRY[5] , 
        \RGRY[8] , XOR2_38_Y, XNOR3_8_Y, AND3_5_Y, AND3_3_Y, 
        \MEM_RADDR[8] , \WBINSYNCSHIFT[6] , DFN1C0_9_Q, \RGRY[1] , 
        XOR2_21_Y, DFN1C0_12_Q, \RGRY[2] , DFN1C0_14_Q, XOR2_47_Y, 
        DFN1C0_11_Q, AND2_11_Y;
    
    XNOR3 XNOR3_14 (.A(\WGRYSYNC[8] ), .B(\WGRYSYNC[7] ), .C(
        \WGRYSYNC[6] ), .Y(XNOR3_14_Y));
    DFN1E1C0 \DFN1E1C0_Q[27]  (.D(\QXI[27] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[27]));
    XNOR3 XNOR3_5 (.A(\WGRYSYNC[2] ), .B(\WGRYSYNC[1] ), .C(
        \WGRYSYNC[0] ), .Y(XNOR3_5_Y));
    DFN1C0 \DFN1C0_RGRYSYNC[4]  (.D(DFN1C0_2_Q), .CLK(CLKINT_0_Y), 
        .CLR(WRITE_RESET_P_0), .Q(\RGRYSYNC[4] ));
    AND2 AND2_2 (.A(\MEM_RADDR[4] ), .B(INFRAME_FIFO1_GND), .Y(
        AND2_2_Y));
    DFN1E1C0 \DFN1E1C0_Q[23]  (.D(\QXI[23] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[23]));
    XOR3 \XOR3_WBINSYNCSHIFT[6]  (.A(\WGRYSYNC[8] ), .B(\WGRYSYNC[7] ), 
        .C(\WGRYSYNC[6] ), .Y(\WBINSYNCSHIFT[6] ));
    XNOR2 XNOR2_13 (.A(\RBINNXTSHIFT[7] ), .B(\WBINSYNCSHIFT[7] ), .Y(
        XNOR2_13_Y));
    INV DFN1P0_EMPTY_RNIA9J4 (.A(INFRAME_FIFO1_0_EMPTY), .Y(
        INFRAME_FIFO1_0_EMPTY_i));
    AO1 AO1_11 (.A(AND2_16_Y), .B(AO1_7_Y), .C(AO1_23_Y), .Y(AO1_11_Y));
    XOR2 \DFN1C0_WGRY[4]_RNO  (.A(\WBINNXTSHIFT[5] ), .B(
        \WBINNXTSHIFT[4] ), .Y(XOR2_31_Y));
    AND2 AND2_11 (.A(\MEM_RADDR[5] ), .B(INFRAME_FIFO1_GND), .Y(
        AND2_11_Y));
    DFN1C0 DFN1C0_FULL (.D(FULLINT), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P), .Q(FULL));
    DFN1C0 DFN1C0_17 (.D(\RGRY[8] ), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P_0), .Q(DFN1C0_17_Q));
    XOR2 XOR2_19 (.A(\MEM_WADDR[1] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_19_Y));
    XOR2 XOR2_23 (.A(\MEM_RADDR[3] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_23_Y));
    XOR2 XOR2_1 (.A(\MEM_RADDR[3] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_1_Y));
    DFN1E1C0 \DFN1E1C0_Q[1]  (.D(\QXI[1] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[1]));
    XNOR3 XNOR3_13 (.A(\WGRYSYNC[5] ), .B(\WGRYSYNC[4] ), .C(
        \WGRYSYNC[3] ), .Y(XNOR3_13_Y));
    NOR3C XOR2_19_RNI2ISI (.A(NAND2_0_Y), .B(\MEM_WADDR[0] ), .C(
        XOR2_19_Y), .Y(G_23_1));
    DFN1C0 \DFN1C0_RGRYSYNC[3]  (.D(DFN1C0_12_Q), .CLK(CLKINT_0_Y), 
        .CLR(WRITE_RESET_P_0), .Q(\RGRYSYNC[3] ));
    XA1B DFN1C0_FULL_RNO_0 (.A(\RBINSYNCSHIFT[8] ), .B(
        \WBINNXTSHIFT[8] ), .C(N_1), .Y(G_49_5));
    DFN1E1C0 \DFN1E1C0_Q[4]  (.D(\QXI[4] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[4]));
    DFN1E1C0 \DFN1E1C0_Q[7]  (.D(\QXI[7] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[7]));
    XOR2 XOR2_47 (.A(\MEM_RADDR[8] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_47_Y));
    XOR2 XOR2_38 (.A(\RBINNXTSHIFT[8] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_38_Y));
    XOR2 \XOR2_RBINNXTSHIFT[0]  (.A(\MEM_RADDR[0] ), .B(MEMORYRE), .Y(
        \RBINNXTSHIFT[0] ));
    BUFF BUFF_READDOMAIN_WMSB (.A(\WGRYSYNC[8] ), .Y(READDOMAIN_WMSB));
    AO1 AO1_7 (.A(XOR2_15_Y), .B(AND2_2_Y), .C(AND2_11_Y), .Y(AO1_7_Y));
    DFN1C0 DFN1C0_9 (.D(\RGRY[5] ), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P_0), .Q(DFN1C0_9_Q));
    DFN1C0 \DFN1C0_WGRY[6]  (.D(XOR2_24_Y), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P), .Q(\WGRY[6] ));
    AND2 AND2_18 (.A(XOR2_4_Y), .B(XOR2_1_Y), .Y(AND2_18_Y));
    DFN1C0 DFN1C0_WRITE_RESET_P (.D(DFN1C0_10_Q), .CLK(CLKINT_0_Y), 
        .CLR(COREABC_0_PRESETN), .Q(WRITE_RESET_P));
    XOR2 XOR2_45 (.A(\RBINNXTSHIFT[4] ), .B(\RBINNXTSHIFT[5] ), .Y(
        XOR2_45_Y));
    DFN1C0 \DFN1C0_RGRYSYNC[7]  (.D(DFN1C0_11_Q), .CLK(CLKINT_0_Y), 
        .CLR(WRITE_RESET_P_0), .Q(\RGRYSYNC[7] ));
    DFN1C0 DFN1C0_11 (.D(\RGRY[7] ), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P_0), .Q(DFN1C0_11_Q));
    AO1 AND2_6_RNIQSUF1 (.A(XOR2_9_Y), .B(AO1_1_Y), .C(AND2_6_Y), .Y(
        AO1_17_Y));
    DFN1C0 DFN1C0_0 (.D(\RGRY[1] ), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P_0), .Q(DFN1C0_0_Q));
    DFN1C0 \DFN1C0_MEM_WADDR[0]  (.D(\WBINNXTSHIFT[0] ), .CLK(
        CLKINT_0_Y), .CLR(WRITE_RESET_P), .Q(\MEM_WADDR[0] ));
    DFN1C0 \DFN1C0_MEM_WADDR[3]  (.D(\WBINNXTSHIFT[3] ), .CLK(
        CLKINT_0_Y), .CLR(WRITE_RESET_P), .Q(\MEM_WADDR[3] ));
    DFN1C0 \DFN1C0_MEM_RADDR[1]  (.D(\RBINNXTSHIFT[1] ), .CLK(GLA), 
        .CLR(READ_RESET_P_2), .Q(\MEM_RADDR[1] ));
    AND2 AND2_10 (.A(\MEM_WADDR[7] ), .B(INFRAME_FIFO1_GND), .Y(
        AND2_10_Y));
    DFN1C0 \DFN1C0_RGRYSYNC[6]  (.D(DFN1C0_14_Q), .CLK(CLKINT_0_Y), 
        .CLR(WRITE_RESET_P_0), .Q(\RGRYSYNC[6] ));
    AND2 AND2_7 (.A(\MEM_WADDR[5] ), .B(INFRAME_FIFO1_GND), .Y(
        AND2_7_Y));
    DFN1C0 \DFN1C0_WGRY[5]  (.D(XOR2_18_Y), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P), .Q(\WGRY[5] ));
    AND2 AND2_12 (.A(\MEM_RADDR[2] ), .B(INFRAME_FIFO1_GND), .Y(
        AND2_12_Y));
    XOR2 XOR2_52 (.A(\MEM_WADDR[6] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_52_Y));
    DFN1C0 \DFN1C0_MEM_WADDR[4]  (.D(\WBINNXTSHIFT[4] ), .CLK(
        CLKINT_0_Y), .CLR(WRITE_RESET_P), .Q(\MEM_WADDR[4] ));
    XNOR3 \XNOR3_WBINSYNCSHIFT[2]  (.A(\WGRYSYNC[2] ), .B(XOR3_2_Y), 
        .C(XNOR3_11_Y), .Y(\WBINSYNCSHIFT[2] ));
    DFN1C0 \DFN1C0_WGRY[7]  (.D(XOR2_29_Y), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P), .Q(\WGRY[7] ));
    DFN1C0 DFN1C0_READ_RESET_P (.D(DFN1C0_1_Q), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(READ_RESET_P));
    AND2 AND2_EMPTYINT (.A(AND3_5_Y), .B(XNOR2_15_Y), .Y(EMPTYINT));
    XNOR2 \XNOR2_RBINSYNCSHIFT[5]  (.A(\RGRYSYNC[5] ), .B(XNOR3_18_Y), 
        .Y(\RBINSYNCSHIFT[5] ));
    XOR2 XOR2_21 (.A(\MEM_RADDR[4] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_21_Y));
    DFN1E1C0 \DFN1E1C0_Q[25]  (.D(\QXI[25] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[25]));
    DFN1E1C0 \DFN1E1C0_Q[24]  (.D(\QXI[24] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[24]));
    XOR2 \XOR2_RBINNXTSHIFT[8]  (.A(XOR2_47_Y), .B(AO1_6_Y), .Y(
        \RBINNXTSHIFT[8] ));
    XNOR3 XNOR3_9 (.A(\RGRYSYNC[5] ), .B(\RGRYSYNC[4] ), .C(
        \RGRYSYNC[3] ), .Y(XNOR3_9_Y));
    XNOR3 XNOR3_8 (.A(\WGRYSYNC[8] ), .B(\WGRYSYNC[7] ), .C(
        \WGRYSYNC[6] ), .Y(XNOR3_8_Y));
    XOR2 XOR2_16 (.A(\MEM_WADDR[2] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_16_Y));
    DFN1C0 DFN1C0_4 (.D(\RGRY[2] ), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P_0), .Q(DFN1C0_4_Q));
    DFN1C0 DFN1C0_14 (.D(\RGRY[6] ), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P_0), .Q(DFN1C0_14_Q));
    BUFF \BUFF_RBINSYNCSHIFT[8]  (.A(\RGRYSYNC[8] ), .Y(
        \RBINSYNCSHIFT[8] ));
    AND3 AND3_3 (.A(XNOR2_8_Y), .B(XNOR2_16_Y), .C(XNOR2_5_Y), .Y(
        AND3_3_Y));
    INV MEMWEBUBBLE (.A(MEMORYWE), .Y(MEMWENEG));
    AND2 AND2_6 (.A(\MEM_WADDR[2] ), .B(INFRAME_FIFO1_GND), .Y(
        AND2_6_Y));
    XOR2 \DFN1C0_WGRY[1]_RNO  (.A(\WBINNXTSHIFT[2] ), .B(
        \WBINNXTSHIFT[1] ), .Y(XOR2_17_Y));
    DFN1C0 \DFN1C0_MEM_RADDR[2]  (.D(\RBINNXTSHIFT[2] ), .CLK(GLA), 
        .CLR(READ_RESET_P_2), .Q(\MEM_RADDR[2] ));
    DFN1C0 \DFN1C0_RGRY[2]  (.D(XOR2_27_Y), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\RGRY[2] ));
    XOR2 XOR2_33 (.A(\MEM_WADDR[3] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_33_Y));
    XOR2 XOR2_49 (.A(\RBINNXTSHIFT[5] ), .B(\RBINNXTSHIFT[6] ), .Y(
        XOR2_49_Y));
    XOR2 XOR2_6_RNI5QQV1 (.A(XOR2_6_Y), .B(AO1_12_Y), .Y(
        \WBINNXTSHIFT[4] ));
    XOR2 XOR2_4 (.A(\MEM_RADDR[2] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_4_Y));
    XNOR2 \XNOR2_WBINSYNCSHIFT[3]  (.A(XOR3_0_Y), .B(XNOR3_10_Y), .Y(
        \WBINSYNCSHIFT[3] ));
    XOR2 \DFN1C0_WGRY[0]_RNO  (.A(\WBINNXTSHIFT[1] ), .B(
        \WBINNXTSHIFT[0] ), .Y(XOR2_20_Y));
    XOR3 DFN1C0_FULL_RNO_9 (.A(\RGRYSYNC[8] ), .B(G_39_0), .C(G_39_3), 
        .Y(G_39_4));
    GND GND_i (.Y(INFRAME_FIFO1_GND));
    DFN1C0 DFN1C0_15 (.D(\WGRY[8] ), .CLK(GLA), .CLR(READ_RESET_P_2), 
        .Q(DFN1C0_15_Q));
    DFN1C0 DFN1C0_12 (.D(\RGRY[3] ), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P_0), .Q(DFN1C0_12_Q));
    XNOR3 XNOR3_19 (.A(\WGRYSYNC[5] ), .B(\WGRYSYNC[4] ), .C(
        \WGRYSYNC[3] ), .Y(XNOR3_19_Y));
    AO1 AND2_3_RNIUPJB (.A(XOR2_46_Y), .B(AND2_6_Y), .C(AND2_3_Y), .Y(
        G_36_0));
    XOR2 DFN1C0_FULL_RNO_5 (.A(\WBINNXTSHIFT[4] ), .B(
        \RBINSYNCSHIFT[4] ), .Y(N_1_4));
    XOR2 \XOR2_RBINNXTSHIFT[4]  (.A(XOR2_21_Y), .B(AO1_19_Y), .Y(
        \RBINNXTSHIFT[4] ));
    DFN1E1C0 \DFN1E1C0_Q[18]  (.D(\QXI[18] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[18]));
    DFN1C0 \DFN1C0_RGRY[1]  (.D(XOR2_14_Y), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\RGRY[1] ));
    DFN1C0 \DFN1C0_MEM_WADDR[8]  (.D(\WBINNXTSHIFT[8] ), .CLK(
        CLKINT_0_Y), .CLR(WRITE_RESET_P), .Q(\MEM_WADDR[8] ));
    DFN1C0 \DFN1C0_RGRYSYNC[5]  (.D(DFN1C0_9_Q), .CLK(CLKINT_0_Y), 
        .CLR(WRITE_RESET_P_0), .Q(\RGRYSYNC[5] ));
    DFN1E1C0 \DFN1E1C0_Q[6]  (.D(\QXI[6] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[6]));
    DFN1C0 \DFN1C0_WGRY[3]  (.D(XOR2_37_Y), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P), .Q(\WGRY[3] ));
    AO1 XOR2_44_RNIJ4P52 (.A(XOR2_44_Y), .B(AO1_12_Y), .C(AND2_32_Y), 
        .Y(AO1_5_Y));
    XOR2 \XOR2_RBINNXTSHIFT[6]  (.A(XOR2_51_Y), .B(AO1_20_Y), .Y(
        \RBINNXTSHIFT[6] ));
    XOR2 XOR2_30 (.A(\WBINNXTSHIFT[8] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_30_Y));
    NOR3C NAND2_0_RNIEC0S (.A(NAND2_0_Y), .B(\MEM_WADDR[0] ), .C(WEP), 
        .Y(AND2_20_Y));
    AO1 AND2_7_RNIC50F (.A(XOR2_41_Y), .B(AND2_32_Y), .C(AND2_7_Y), .Y(
        G_6_0));
    AX1C NAND2_0_RNIEC0S_0 (.A(NAND2_0_Y), .B(WEP), .C(\MEM_WADDR[0] ), 
        .Y(\WBINNXTSHIFT[0] ));
    INV MEMREBUBBLE (.A(MEMORYRE), .Y(MEMRENEG));
    DFN1C0 \DFN1C0_MEM_WADDR[7]  (.D(\WBINNXTSHIFT[7] ), .CLK(
        CLKINT_0_Y), .CLR(WRITE_RESET_P), .Q(\MEM_WADDR[7] ));
    AND2 AND2_29 (.A(\MEM_WADDR[1] ), .B(INFRAME_FIFO1_GND), .Y(
        AND2_29_Y));
    XOR2 \DFN1C0_WGRY[2]_RNO  (.A(\WBINNXTSHIFT[3] ), .B(
        \WBINNXTSHIFT[2] ), .Y(XOR2_10_Y));
    DFN1C0 \DFN1C0_MEM_RADDR[4]  (.D(\RBINNXTSHIFT[4] ), .CLK(GLA), 
        .CLR(READ_RESET_P_2), .Q(\MEM_RADDR[4] ));
    XOR2 XOR2_34 (.A(\MEM_RADDR[1] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_34_Y));
    XA1A DFN1C0_FULL_RNO_7 (.A(\RBINSYNCSHIFT[2] ), .B(
        \WBINNXTSHIFT[2] ), .C(G_49_0), .Y(G_49_1));
    AND2 AND2_3 (.A(\MEM_WADDR[3] ), .B(INFRAME_FIFO1_GND), .Y(
        AND2_3_Y));
    AND2 AND2_30 (.A(\MEM_RADDR[3] ), .B(INFRAME_FIFO1_GND), .Y(
        AND2_30_Y));
    XNOR2 XNOR2_6 (.A(\RBINNXTSHIFT[0] ), .B(\WBINSYNCSHIFT[0] ), .Y(
        XNOR2_6_Y));
    XOR2 \DFN1C0_WGRY[7]_RNO  (.A(\WBINNXTSHIFT[8] ), .B(
        \WBINNXTSHIFT[7] ), .Y(XOR2_29_Y));
    AND2 AND2_32 (.A(\MEM_WADDR[4] ), .B(INFRAME_FIFO1_GND), .Y(
        AND2_32_Y));
    DFN1C0 \DFN1C0_MEM_RADDR[5]  (.D(\RBINNXTSHIFT[5] ), .CLK(GLA), 
        .CLR(READ_RESET_P_2), .Q(\MEM_RADDR[5] ));
    XOR2 XOR2_46 (.A(\MEM_WADDR[3] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_46_Y));
    NOR3C XOR2_32_RNI8S1A2 (.A(G_43_1), .B(G_43_0), .C(AO1_12_Y), .Y(
        N_1_13));
    XNOR2 XNOR2_11 (.A(\RBINNXTSHIFT[6] ), .B(\WBINSYNCSHIFT[6] ), .Y(
        XNOR2_11_Y));
    DFN1C0 \DFN1C0_WGRY[0]  (.D(XOR2_20_Y), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P), .Q(\WGRY[0] ));
    DFN1C0 \DFN1C0_MEM_RADDR[8]  (.D(\RBINNXTSHIFT[8] ), .CLK(GLA), 
        .CLR(READ_RESET_P_2), .Q(\MEM_RADDR[8] ));
    XOR2 XOR2_9 (.A(\MEM_WADDR[2] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_9_Y));
    VCC VCC_i (.Y(INFRAME_FIFO1_VCC));
    AND3 AND3_5 (.A(AND2_42_Y), .B(AND3_4_Y), .C(AND3_3_Y), .Y(
        AND3_5_Y));
    XNOR2 \XNOR2_WBINSYNCSHIFT[5]  (.A(\WGRYSYNC[5] ), .B(XNOR3_8_Y), 
        .Y(\WBINSYNCSHIFT[5] ));
    AND2 AND2_23 (.A(\MEM_RADDR[7] ), .B(INFRAME_FIFO1_GND), .Y(
        AND2_23_Y));
    DFN1C0 \DFN1C0_WGRYSYNC[1]  (.D(DFN1C0_6_Q), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\WGRYSYNC[1] ));
    XOR2 XOR2_5 (.A(\MEM_RADDR[4] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_5_Y));
    DFN1C0 \DFN1C0_RGRY[8]  (.D(XOR2_38_Y), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\RGRY[8] ));
    DFN1C0 DFN1C0_16 (.D(\WGRY[5] ), .CLK(GLA), .CLR(READ_RESET_P_2), 
        .Q(DFN1C0_16_Q));
    XNOR3 XNOR3_11 (.A(\WGRYSYNC[5] ), .B(\WGRYSYNC[4] ), .C(
        \WGRYSYNC[3] ), .Y(XNOR3_11_Y));
    DFN1C0 DFN1C0_6 (.D(\WGRY[1] ), .CLK(GLA), .CLR(READ_RESET_P_2), 
        .Q(DFN1C0_6_Q));
    DFN1E1C0 \DFN1E1C0_Q[0]  (.D(\QXI[0] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[0]));
    DFN1C0 \DFN1C0_MEM_RADDR[6]  (.D(\RBINNXTSHIFT[6] ), .CLK(GLA), 
        .CLR(READ_RESET_P_2), .Q(\MEM_RADDR[6] ));
    DFN1E1C0 \DFN1E1C0_Q[16]  (.D(\QXI[16] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[16]));
    DFN1C0 DFN1C0_10 (.D(INFRAME_FIFO1_VCC), .CLK(CLKINT_0_Y), .CLR(
        COREABC_0_PRESETN), .Q(DFN1C0_10_Q));
    XOR2 XOR2_43_RNIIDDV (.A(XOR2_43_Y), .B(AND2_20_Y), .Y(
        \WBINNXTSHIFT[1] ));
    XOR2 XOR2_13 (.A(\MEM_RADDR[7] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_13_Y));
    DFN1C0 \DFN1C0_WGRYSYNC[2]  (.D(DFN1C0_7_Q), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\WGRYSYNC[2] ));
    DFN1C0 \DFN1C0_WGRYSYNC[0]  (.D(DFN1C0_8_Q), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\WGRYSYNC[0] ));
    DFN1C0 DFN1C0_READ_RESET_P_1 (.D(DFN1C0_1_Q), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(READ_RESET_P_1));
    AO1 AO1_18 (.A(XOR2_1_Y), .B(AND2_12_Y), .C(AND2_30_Y), .Y(
        AO1_18_Y));
    XOR2 XOR2_48 (.A(\MEM_WADDR[5] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_48_Y));
    XOR2 \XOR2_RBINNXTSHIFT[3]  (.A(XOR2_23_Y), .B(AO1_0_Y), .Y(
        \RBINNXTSHIFT[3] ));
    DFN1C0 DFN1C0_3 (.D(\WGRY[4] ), .CLK(GLA), .CLR(READ_RESET_P_1), 
        .Q(DFN1C0_3_Q));
    XNOR3 XNOR3_18 (.A(\RGRYSYNC[8] ), .B(\RGRYSYNC[7] ), .C(
        \RGRYSYNC[6] ), .Y(XNOR3_18_Y));
    DFN1C0 \DFN1C0_MEM_RADDR[7]  (.D(\RBINNXTSHIFT[7] ), .CLK(GLA), 
        .CLR(READ_RESET_P_2), .Q(\MEM_RADDR[7] ));
    AND2 AND2_16 (.A(XOR2_36_Y), .B(XOR2_2_Y), .Y(AND2_16_Y));
    NOR3B DFN1C0_FULL_RNO (.A(G_49_5), .B(G_49_4), .C(N_1_5), .Y(
        FULLINT));
    DFN1C0 DFN1C0_18 (.D(\WGRY[3] ), .CLK(GLA), .CLR(READ_RESET_P_2), 
        .Q(DFN1C0_18_Q));
    XNOR3 XNOR3_6 (.A(\WGRYSYNC[8] ), .B(\WGRYSYNC[7] ), .C(
        \WGRYSYNC[6] ), .Y(XNOR3_6_Y));
    DFN1C0 \DFN1C0_RGRY[4]  (.D(XOR2_45_Y), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\RGRY[4] ));
    DFN1C0 DFN1C0_2 (.D(\RGRY[4] ), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P_0), .Q(DFN1C0_2_Q));
    NOR2B XOR2_32_RNIFEB8_0 (.A(XOR2_0_Y), .B(XOR2_32_Y), .Y(G_43_0));
    DFN1C0 \DFN1C0_MEM_WADDR[2]  (.D(\WBINNXTSHIFT[2] ), .CLK(
        CLKINT_0_Y), .CLR(WRITE_RESET_P), .Q(\MEM_WADDR[2] ));
    XOR3 XOR3_3 (.A(\RGRYSYNC[8] ), .B(\RGRYSYNC[7] ), .C(
        \RGRYSYNC[6] ), .Y(XOR3_3_Y));
    XOR2 XOR2_27 (.A(\RBINNXTSHIFT[2] ), .B(\RBINNXTSHIFT[3] ), .Y(
        XOR2_27_Y));
    AND2 AND2_MEMORYRE (.A(NAND2_1_Y), .B(fifo_apb_bridge_0_FIFO_RE), 
        .Y(MEMORYRE));
    XOR2 XOR2_7 (.A(\RBINNXTSHIFT[0] ), .B(\RBINNXTSHIFT[1] ), .Y(
        XOR2_7_Y));
    AND2 AND2_5 (.A(XOR2_5_Y), .B(XOR2_15_Y), .Y(AND2_5_Y));
    XOR2 XOR2_14 (.A(\RBINNXTSHIFT[1] ), .B(\RBINNXTSHIFT[2] ), .Y(
        XOR2_14_Y));
    XNOR3 XNOR3_1 (.A(\RGRYSYNC[5] ), .B(\RGRYSYNC[4] ), .C(
        \RGRYSYNC[3] ), .Y(XNOR3_1_Y));
    XOR2 XOR2_11 (.A(\RBINNXTSHIFT[7] ), .B(\RBINNXTSHIFT[8] ), .Y(
        XOR2_11_Y));
    XNOR2 XNOR2_3 (.A(\RBINNXTSHIFT[1] ), .B(\WBINSYNCSHIFT[1] ), .Y(
        XNOR2_3_Y));
    DFN1C0 DFN1C0_7 (.D(\WGRY[2] ), .CLK(GLA), .CLR(READ_RESET_P_2), 
        .Q(DFN1C0_7_Q));
    DFN1E1C0 \DFN1E1C0_Q[31]  (.D(\QXI[31] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[31]));
    DFN1C0 DFN1C0_DVLDI_0 (.D(AND2A_0_Y), .CLK(GLA), .CLR(
        READ_RESET_P_0), .Q(DVLDI_0));
    XOR2 \DFN1C0_WGRY[5]_RNO  (.A(\WBINNXTSHIFT[6] ), .B(
        \WBINNXTSHIFT[5] ), .Y(XOR2_18_Y));
    XOR2 XOR2_25 (.A(\MEM_WADDR[7] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_25_Y));
    XNOR2 XNOR2_15 (.A(\RBINNXTSHIFT[8] ), .B(READDOMAIN_WMSB), .Y(
        XNOR2_15_Y));
    DFN1E1C0 \DFN1E1C0_Q[30]  (.D(\QXI[30] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[30]));
    DFN1E1C0 \DFN1E1C0_Q[28]  (.D(\QXI[28] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[28]));
    XNOR3 XNOR3_3 (.A(\RGRYSYNC[8] ), .B(\RGRYSYNC[7] ), .C(
        \RGRYSYNC[6] ), .Y(XNOR3_3_Y));
    XOR3 DFN1C0_FULL_RNO_12 (.A(\RGRYSYNC[7] ), .B(\RGRYSYNC[6] ), .C(
        XNOR3_4_Y), .Y(G_39_3));
    DFN1E1C0 \DFN1E1C0_Q[11]  (.D(\QXI[11] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[11]));
    DFN1C0 DFN1C0_WRITE_RESET_P_0 (.D(DFN1C0_10_Q), .CLK(CLKINT_0_Y), 
        .CLR(COREABC_0_PRESETN), .Q(WRITE_RESET_P_0));
    AND2 AND2_34 (.A(AND2_5_Y), .B(AND2_16_Y), .Y(AND2_34_Y));
    AO1 AO1_6 (.A(AND2_34_Y), .B(AO1_19_Y), .C(AO1_11_Y), .Y(AO1_6_Y));
    DFN1E1C0 \DFN1E1C0_Q[10]  (.D(\QXI[10] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[10]));
    DFN1C0 \DFN1C0_MEM_RADDR[3]  (.D(\RBINNXTSHIFT[3] ), .CLK(GLA), 
        .CLR(READ_RESET_P_2), .Q(\MEM_RADDR[3] ));
    NOR3A DFN1C0_FULL_RNO_1 (.A(G_49_2), .B(N_1_4), .C(N_1_2), .Y(
        G_49_4));
    NOR2B MEMWEBUBBLE_RNO (.A(WEP), .B(NAND2_0_Y), .Y(MEMORYWE));
    XOR2 DFN1C0_FULL_RNO_10 (.A(\WBINNXTSHIFT[0] ), .B(
        \RBINSYNCSHIFT[0] ), .Y(N_1_8));
    DFN1C0 DFN1C0_READ_RESET_P_2 (.D(DFN1C0_1_Q), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(READ_RESET_P_2));
    XOR2 XOR2_32 (.A(\MEM_WADDR[7] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_32_Y));
    DFN1E1C0 \DFN1E1C0_Q[9]  (.D(\QXI[9] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[9]));
    DFN1E1C0 \DFN1E1C0_Q[5]  (.D(\QXI[5] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[5]));
    NOR2B XOR2_44_RNI72Q6_0 (.A(XOR2_41_Y), .B(XOR2_44_Y), .Y(G_43_1));
    XOR2 XOR2_43 (.A(\MEM_WADDR[1] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_43_Y));
    XNOR2 \XNOR2_RBINSYNCSHIFT[3]  (.A(XOR3_1_Y), .B(XNOR3_0_Y), .Y(
        \RBINSYNCSHIFT[3] ));
    XOR2 XOR2_52_RNI9L3K2 (.A(XOR2_52_Y), .B(AO1_15_Y), .Y(
        \WBINNXTSHIFT[6] ));
    NAND2 NAND2_0 (.A(FULL), .B(INFRAME_FIFO1_GND), .Y(NAND2_0_Y));
    XNOR3 XNOR3_0 (.A(\RGRYSYNC[5] ), .B(\RGRYSYNC[4] ), .C(
        \RGRYSYNC[3] ), .Y(XNOR3_0_Y));
    DFN1E1C0 \DFN1E1C0_Q[32]  (.D(\QXI[32] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[32]));
    XOR2 XOR2_48_RNIS5692 (.A(XOR2_48_Y), .B(AO1_5_Y), .Y(
        \WBINNXTSHIFT[5] ));
    XOR2 DFN1C0_FULL_RNO_3 (.A(\WBINNXTSHIFT[6] ), .B(
        \RBINSYNCSHIFT[6] ), .Y(N_1));
    DFN1C0 \DFN1C0_RGRY[6]  (.D(XOR2_39_Y), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\RGRY[6] ));
    DFN1C0 DFN1C0_DVLDI (.D(AND2A_0_Y), .CLK(GLA), .CLR(READ_RESET_P), 
        .Q(DVLDI));
    AO1 XOR2_46_RNIIBSQ1 (.A(G_35_0), .B(AO1_1_Y), .C(G_36_0), .Y(
        AO1_12_Y));
    DFN1E1C0 \DFN1E1C0_Q[12]  (.D(\QXI[12] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[12]));
    AO1 AO1_20 (.A(AND2_5_Y), .B(AO1_19_Y), .C(AO1_7_Y), .Y(AO1_20_Y));
    DFN1C0 \DFN1C0_WGRY[2]  (.D(XOR2_10_Y), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P), .Q(\WGRY[2] ));
    AO1 AO1_0 (.A(XOR2_4_Y), .B(AO1_10_Y), .C(AND2_12_Y), .Y(AO1_0_Y));
    DFN1C0 \DFN1C0_WGRYSYNC[8]  (.D(DFN1C0_15_Q), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\WGRYSYNC[8] ));
    XOR3 XOR3_0 (.A(\WGRYSYNC[8] ), .B(\WGRYSYNC[7] ), .C(
        \WGRYSYNC[6] ), .Y(XOR3_0_Y));
    DFN1C0 \DFN1C0_RGRYSYNC[1]  (.D(DFN1C0_0_Q), .CLK(CLKINT_0_Y), 
        .CLR(WRITE_RESET_P_0), .Q(\RGRYSYNC[1] ));
    XOR2 XOR2_2 (.A(\MEM_RADDR[7] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_2_Y));
    DFN1E1C0 \DFN1E1C0_Q[26]  (.D(\QXI[26] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[26]));
    DFN1C0 DFN1C0_8 (.D(\WGRY[0] ), .CLK(GLA), .CLR(READ_RESET_P_2), 
        .Q(DFN1C0_8_Q));
    AO1 XOR2_32_RNII1O91 (.A(G_31_0), .B(AO1_3_Y), .C(G_44_0), .Y(
        G_44_1));
    DFN1C0 \DFN1C0_RGRY[5]  (.D(XOR2_49_Y), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\RGRY[5] ));
    XNOR3 XNOR3_10 (.A(\WGRYSYNC[5] ), .B(\WGRYSYNC[4] ), .C(
        \WGRYSYNC[3] ), .Y(XNOR3_10_Y));
    AND2A AND2A_0 (.A(INFRAME_FIFO1_0_EMPTY), .B(
        fifo_apb_bridge_0_FIFO_RE), .Y(AND2A_0_Y));
    AO1 AND2_10_RNINDCI (.A(XOR2_32_Y), .B(AND2_33_Y), .C(AND2_10_Y), 
        .Y(G_44_0));
    XNOR3 \XNOR3_WBINSYNCSHIFT[0]  (.A(XNOR3_14_Y), .B(XNOR3_19_Y), .C(
        XNOR3_5_Y), .Y(\WBINSYNCSHIFT[0] ));
    DFN1C0 \DFN1C0_RGRY[7]  (.D(XOR2_11_Y), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\RGRY[7] ));
    XOR2 \XOR2_RBINNXTSHIFT[5]  (.A(XOR2_35_Y), .B(AO1_13_Y), .Y(
        \RBINNXTSHIFT[5] ));
    XOR2 XOR2_16_RNIRV9A1 (.A(XOR2_16_Y), .B(AO1_1_Y), .Y(
        \WBINNXTSHIFT[2] ));
    AO1 AO1_23 (.A(XOR2_2_Y), .B(AND2_0_Y), .C(AND2_23_Y), .Y(AO1_23_Y)
        );
    AND2 AND2_33 (.A(\MEM_WADDR[6] ), .B(INFRAME_FIFO1_GND), .Y(
        AND2_33_Y));
    XOR2 XOR2_44 (.A(\MEM_WADDR[4] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_44_Y));
    DFN1E1C0 \DFN1E1C0_Q[19]  (.D(\QXI[19] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[19]));
    XOR2 \DFN1C0_WGRY[6]_RNO  (.A(\WBINNXTSHIFT[7] ), .B(
        \WBINNXTSHIFT[6] ), .Y(XOR2_24_Y));
    DFN1C0 \DFN1C0_RGRYSYNC[2]  (.D(DFN1C0_4_Q), .CLK(CLKINT_0_Y), 
        .CLR(WRITE_RESET_P_0), .Q(\RGRYSYNC[2] ));
    AO1 AO1_10 (.A(XOR2_3_Y), .B(AND2_41_Y), .C(AND2_25_Y), .Y(
        AO1_10_Y));
    XOR2 XOR2_41 (.A(\MEM_WADDR[5] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_41_Y));
    XOR2 XOR2_35 (.A(\MEM_RADDR[5] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_35_Y));
    AX1D XOR2_42_RNITU6N3 (.A(N_1_13), .B(G_44_1), .C(XOR2_42_Y), .Y(
        \WBINNXTSHIFT[8] ));
    DFN1C0 \DFN1C0_RGRYSYNC[0]  (.D(DFN1C0_19_Q), .CLK(CLKINT_0_Y), 
        .CLR(WRITE_RESET_P_0), .Q(\RGRYSYNC[0] ));
    DFN1C0 \DFN1C0_WGRY[1]  (.D(XOR2_17_Y), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P), .Q(\WGRY[1] ));
    DFN1P0 DFN1P0_EMPTY (.D(EMPTYINT), .CLK(GLA), .PRE(READ_RESET_P_2), 
        .Q(INFRAME_FIFO1_0_EMPTY));
    DFN1E1C0 \DFN1E1C0_Q[3]  (.D(\QXI[3] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[3]));
    DFN1E1C0 \DFN1E1C0_Q[33]  (.D(\QXI[33] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[33]));
    XNOR3 \XNOR3_RBINSYNCSHIFT[4]  (.A(\RGRYSYNC[5] ), .B(
        \RGRYSYNC[4] ), .C(XNOR3_12_Y), .Y(\RBINSYNCSHIFT[4] ));
    DFN1C0 \DFN1C0_WGRYSYNC[4]  (.D(DFN1C0_3_Q), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\WGRYSYNC[4] ));
    XOR2 \XOR2_RBINNXTSHIFT[7]  (.A(XOR2_13_Y), .B(AO1_21_Y), .Y(
        \RBINNXTSHIFT[7] ));
    AND2 AND2_41 (.A(\MEM_RADDR[0] ), .B(MEMORYRE), .Y(AND2_41_Y));
    AND2 AND2_0 (.A(\MEM_RADDR[6] ), .B(INFRAME_FIFO1_GND), .Y(
        AND2_0_Y));
    AO1 AND2_7_RNIC50F_0 (.A(XOR2_41_Y), .B(AND2_32_Y), .C(AND2_7_Y), 
        .Y(AO1_3_Y));
    XNOR2 \XNOR2_WBINSYNCSHIFT[1]  (.A(XNOR3_13_Y), .B(XNOR3_16_Y), .Y(
        \WBINSYNCSHIFT[1] ));
    DFN1E1C0 \DFN1E1C0_Q[17]  (.D(\QXI[17] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[17]));
    XOR2 XOR2_6 (.A(\MEM_WADDR[4] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_6_Y));
    AO1 AO1_13 (.A(XOR2_5_Y), .B(AO1_19_Y), .C(AND2_2_Y), .Y(AO1_13_Y));
    DFN1E1C0 \DFN1E1C0_Q[13]  (.D(\QXI[13] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[13]));
    XNOR3 \XNOR3_RBINSYNCSHIFT[2]  (.A(\RGRYSYNC[2] ), .B(XOR3_3_Y), 
        .C(XNOR3_1_Y), .Y(\RBINSYNCSHIFT[2] ));
    DFN1C0 \DFN1C0_MEM_WADDR[6]  (.D(\WBINNXTSHIFT[6] ), .CLK(
        CLKINT_0_Y), .CLR(WRITE_RESET_P), .Q(\MEM_WADDR[6] ));
    AO1 AND2_33_RNIFP4T2 (.A(XOR2_0_Y), .B(AO1_15_Y), .C(AND2_33_Y), 
        .Y(AO1_9_Y));
    XOR2 \DFN1C0_WGRY[3]_RNO  (.A(\WBINNXTSHIFT[4] ), .B(
        \WBINNXTSHIFT[3] ), .Y(XOR2_37_Y));
    NOR2B XOR2_32_RNIFEB8 (.A(XOR2_0_Y), .B(XOR2_32_Y), .Y(G_31_0));
    DFN1C0 DFN1C0_19 (.D(\RGRY[0] ), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P_0), .Q(DFN1C0_19_Q));
    DFN1C0 \DFN1C0_WGRYSYNC[3]  (.D(DFN1C0_18_Q), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\WGRYSYNC[3] ));
    AO1 AND2_29_RNIN1T61 (.A(G_23_1), .B(WEP), .C(AND2_29_Y), .Y(
        AO1_1_Y));
    XNOR2 XNOR2_7 (.A(\RBINNXTSHIFT[2] ), .B(\WBINSYNCSHIFT[2] ), .Y(
        XNOR2_7_Y));
    DFN1C0 DFN1C0_5 (.D(\WGRY[7] ), .CLK(GLA), .CLR(READ_RESET_P_2), 
        .Q(DFN1C0_5_Q));
    AO1 AO1_19 (.A(AND2_18_Y), .B(AO1_10_Y), .C(AO1_18_Y), .Y(AO1_19_Y)
        );
    AO1 XOR2_44_RNI5JMG2 (.A(G_5_0), .B(AO1_12_Y), .C(G_6_0), .Y(
        AO1_15_Y));
    DFN1C0 DFN1C0_1 (.D(INFRAME_FIFO1_VCC), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(DFN1C0_1_Q));
    DFN1C0 \DFN1C0_WGRYSYNC[7]  (.D(DFN1C0_5_Q), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\WGRYSYNC[7] ));
    DFN1E1C0 \DFN1E1C0_Q[21]  (.D(\QXI[21] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[21]));
    XNOR3 XNOR3_12 (.A(\RGRYSYNC[8] ), .B(\RGRYSYNC[7] ), .C(
        \RGRYSYNC[6] ), .Y(XNOR3_12_Y));
    XOR3 \XOR3_RBINSYNCSHIFT[6]  (.A(\RGRYSYNC[8] ), .B(\RGRYSYNC[7] ), 
        .C(\RGRYSYNC[6] ), .Y(\RBINSYNCSHIFT[6] ));
    XOR2 XOR2_50 (.A(\MEM_RADDR[2] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_50_Y));
    DFN1C0 \DFN1C0_WGRYSYNC[6]  (.D(DFN1C0_13_Q), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\WGRYSYNC[6] ));
    AND2 AND2_42 (.A(XNOR2_11_Y), .B(XNOR2_13_Y), .Y(AND2_42_Y));
    DFN1E1C0 \DFN1E1C0_Q[2]  (.D(\QXI[2] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[2]));
    DFN1E1C0 \DFN1E1C0_Q[20]  (.D(\QXI[20] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[20]));
    DFN1C0 \DFN1C0_WGRY[8]  (.D(XOR2_30_Y), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P), .Q(\WGRY[8] ));
    XNOR2 XNOR2_5 (.A(\RBINNXTSHIFT[5] ), .B(\WBINSYNCSHIFT[5] ), .Y(
        XNOR2_5_Y));
    XNOR2 XNOR2_16 (.A(\RBINNXTSHIFT[4] ), .B(\WBINSYNCSHIFT[4] ), .Y(
        XNOR2_16_Y));
    DFN1C0 \DFN1C0_RGRY[3]  (.D(XOR2_28_Y), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\RGRY[3] ));
    XOR3 XOR3_2 (.A(\WGRYSYNC[8] ), .B(\WGRYSYNC[7] ), .C(
        \WGRYSYNC[6] ), .Y(XOR3_2_Y));
    XOR2 XOR2_33_RNITSBJ1 (.A(XOR2_33_Y), .B(AO1_17_Y), .Y(
        \WBINNXTSHIFT[3] ));
    XOR2 XOR2_39 (.A(\RBINNXTSHIFT[6] ), .B(\RBINNXTSHIFT[7] ), .Y(
        XOR2_39_Y));
    XOR2 XOR2_3 (.A(\MEM_RADDR[1] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_3_Y));
    XOR2 DFN1C0_FULL_RNO_11 (.A(\RGRYSYNC[1] ), .B(\RGRYSYNC[2] ), .Y(
        G_39_0));
    XOR3 XOR3_1 (.A(\RGRYSYNC[8] ), .B(\RGRYSYNC[7] ), .C(
        \RGRYSYNC[6] ), .Y(XOR3_1_Y));
    XOR2 XOR2_51 (.A(\MEM_RADDR[6] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_51_Y));
    DFN1E1C0 \DFN1E1C0_Q[35]  (.D(\QXI[35] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[35]));
    XNOR3 \XNOR3_RBINSYNCSHIFT[0]  (.A(XNOR3_3_Y), .B(XNOR3_9_Y), .C(
        XNOR3_17_Y), .Y(\RBINSYNCSHIFT[0] ));
    DFN1E1C0 \DFN1E1C0_Q[34]  (.D(\QXI[34] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[34]));
    XNOR3 XNOR3_16 (.A(\WGRYSYNC[2] ), .B(\WGRYSYNC[1] ), .C(XNOR3_6_Y)
        , .Y(XNOR3_16_Y));
    DFN1C0 \DFN1C0_MEM_WADDR[1]  (.D(\WBINNXTSHIFT[1] ), .CLK(
        CLKINT_0_Y), .CLR(WRITE_RESET_P), .Q(\MEM_WADDR[1] ));
    XOR2 \XOR2_RBINNXTSHIFT[1]  (.A(XOR2_34_Y), .B(AND2_41_Y), .Y(
        \RBINNXTSHIFT[1] ));
    DFN1C0 DFN1C0_READ_RESET_P_0 (.D(DFN1C0_1_Q), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(READ_RESET_P_0));
    XOR2 \XOR2_WBINSYNCSHIFT[7]  (.A(\WGRYSYNC[8] ), .B(\WGRYSYNC[7] ), 
        .Y(\WBINSYNCSHIFT[7] ));
    DFN1C0 DFN1C0_13 (.D(\WGRY[6] ), .CLK(GLA), .CLR(READ_RESET_P_2), 
        .Q(DFN1C0_13_Q));
    XOR2 XOR2_28 (.A(\RBINNXTSHIFT[3] ), .B(\RBINNXTSHIFT[4] ), .Y(
        XOR2_28_Y));
    DFN1E1C0 \DFN1E1C0_Q[15]  (.D(\QXI[15] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[15]));
    DFN1E1C0 \DFN1E1C0_Q[14]  (.D(\QXI[14] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[14]));
    RAM512X18 \RAM512X18_QXI[35]  (.RADDR8(INFRAME_FIFO1_GND), .RADDR7(
        \MEM_RADDR[7] ), .RADDR6(\MEM_RADDR[6] ), .RADDR5(
        \MEM_RADDR[5] ), .RADDR4(\MEM_RADDR[4] ), .RADDR3(
        \MEM_RADDR[3] ), .RADDR2(\MEM_RADDR[2] ), .RADDR1(
        \MEM_RADDR[1] ), .RADDR0(\MEM_RADDR[0] ), .WADDR8(
        INFRAME_FIFO1_GND), .WADDR7(\MEM_WADDR[7] ), .WADDR6(
        \MEM_WADDR[6] ), .WADDR5(\MEM_WADDR[5] ), .WADDR4(
        \MEM_WADDR[4] ), .WADDR3(\MEM_WADDR[3] ), .WADDR2(
        \MEM_WADDR[2] ), .WADDR1(\MEM_WADDR[1] ), .WADDR0(
        \MEM_WADDR[0] ), .WD17(INFRAME_FIFO1_GND), .WD16(
        INFRAME_FIFO1_GND), .WD15(INFRAME_FIFO1_GND), .WD14(
        INFRAME_FIFO1_VCC), .WD13(INREG_CH1_0_Q[31]), .WD12(
        INREG_CH1_0_Q[30]), .WD11(INREG_CH1_0_Q[29]), .WD10(
        INREG_CH1_0_Q[28]), .WD9(INREG_CH1_0_Q[27]), .WD8(
        INREG_CH1_0_Q[26]), .WD7(INREG_CH1_0_Q[25]), .WD6(
        INREG_CH1_0_Q[24]), .WD5(INREG_CH1_0_Q[23]), .WD4(
        INREG_CH1_0_Q[22]), .WD3(INREG_CH1_0_Q[21]), .WD2(
        INREG_CH1_0_Q[20]), .WD1(INREG_CH1_0_Q[19]), .WD0(
        INREG_CH1_0_Q[18]), .RW0(INFRAME_FIFO1_GND), .RW1(
        INFRAME_FIFO1_VCC), .WW0(INFRAME_FIFO1_GND), .WW1(
        INFRAME_FIFO1_VCC), .PIPE(INFRAME_FIFO1_GND), .REN(MEMRENEG), 
        .WEN(MEMWENEG), .RCLK(GLA), .WCLK(CLKINT_0_Y), .RESET(
        WRITE_RESET_P_0), .RD17(\QXI[35] ), .RD16(\QXI[34] ), .RD15(
        \QXI[33] ), .RD14(\QXI[32] ), .RD13(\QXI[31] ), .RD12(
        \QXI[30] ), .RD11(\QXI[29] ), .RD10(\QXI[28] ), .RD9(\QXI[27] )
        , .RD8(\QXI[26] ), .RD7(\QXI[25] ), .RD6(\QXI[24] ), .RD5(
        \QXI[23] ), .RD4(\QXI[22] ), .RD3(\QXI[21] ), .RD2(\QXI[20] ), 
        .RD1(\QXI[19] ), .RD0(\QXI[18] ));
    XA1B DFN1C0_FULL_RNO_8 (.A(\WBINNXTSHIFT[1] ), .B(G_39_4), .C(
        N_1_8), .Y(G_49_0));
    XOR2 XOR2_15 (.A(\MEM_RADDR[5] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_15_Y));
    DFN1C0 \DFN1C0_MEM_WADDR[5]  (.D(\WBINNXTSHIFT[5] ), .CLK(
        CLKINT_0_Y), .CLR(WRITE_RESET_P), .Q(\MEM_WADDR[5] ));
    DFN1C0 \DFN1C0_MEM_RADDR[0]  (.D(\RBINNXTSHIFT[0] ), .CLK(GLA), 
        .CLR(READ_RESET_P_2), .Q(\MEM_RADDR[0] ));
    XNOR3 \XNOR3_WBINSYNCSHIFT[4]  (.A(\WGRYSYNC[5] ), .B(
        \WGRYSYNC[4] ), .C(XNOR3_2_Y), .Y(\WBINSYNCSHIFT[4] ));
    NOR2B XOR2_46_RNITFB8 (.A(XOR2_9_Y), .B(XOR2_46_Y), .Y(G_35_0));
    XOR2 XOR2_25_RNIJOH03 (.A(XOR2_25_Y), .B(AO1_9_Y), .Y(
        \WBINNXTSHIFT[7] ));
    DFN1E1C0 \DFN1E1C0_Q[8]  (.D(\QXI[8] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[8]));
    DFN1E1C0 \DFN1E1C0_Q[22]  (.D(\QXI[22] ), .CLK(GLA), .CLR(
        READ_RESET_P_0), .E(DVLDI_0), .Q(INFRAME_FIFO1_0_Q[22]));
    AND3 AND3_4 (.A(XNOR2_6_Y), .B(XNOR2_3_Y), .C(XNOR2_7_Y), .Y(
        AND3_4_Y));
    DFN1C0 \DFN1C0_RGRY[0]  (.D(XOR2_7_Y), .CLK(GLA), .CLR(
        READ_RESET_P_2), .Q(\RGRY[0] ));
    DFN1C0 \DFN1C0_WGRY[4]  (.D(XOR2_31_Y), .CLK(CLKINT_0_Y), .CLR(
        WRITE_RESET_P), .Q(\WGRY[4] ));
    XA1A DFN1C0_FULL_RNO_4 (.A(\RBINSYNCSHIFT[3] ), .B(
        \WBINNXTSHIFT[3] ), .C(G_49_1), .Y(G_49_2));
    XOR2 XOR2_0 (.A(\MEM_WADDR[6] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_0_Y));
    XNOR3 XNOR3_17 (.A(\RGRYSYNC[2] ), .B(\RGRYSYNC[1] ), .C(
        \RGRYSYNC[0] ), .Y(XNOR3_17_Y));
    NAND2 NAND2_1 (.A(INFRAME_FIFO1_0_EMPTY), .B(INFRAME_FIFO1_GND), 
        .Y(NAND2_1_Y));
    NOR2B XOR2_44_RNI72Q6 (.A(XOR2_41_Y), .B(XOR2_44_Y), .Y(G_5_0));
    XOR2 DFN1C0_FULL_RNO_6 (.A(\WBINNXTSHIFT[5] ), .B(
        \RBINSYNCSHIFT[5] ), .Y(N_1_2));
    XOR2 \XOR2_RBINSYNCSHIFT[7]  (.A(\RGRYSYNC[8] ), .B(\RGRYSYNC[7] ), 
        .Y(\RBINSYNCSHIFT[7] ));
    DFN1C0 \DFN1C0_RGRYSYNC[8]  (.D(DFN1C0_17_Q), .CLK(CLKINT_0_Y), 
        .CLR(WRITE_RESET_P_0), .Q(\RGRYSYNC[8] ));
    RAM512X18 \RAM512X18_QXI[17]  (.RADDR8(INFRAME_FIFO1_GND), .RADDR7(
        \MEM_RADDR[7] ), .RADDR6(\MEM_RADDR[6] ), .RADDR5(
        \MEM_RADDR[5] ), .RADDR4(\MEM_RADDR[4] ), .RADDR3(
        \MEM_RADDR[3] ), .RADDR2(\MEM_RADDR[2] ), .RADDR1(
        \MEM_RADDR[1] ), .RADDR0(\MEM_RADDR[0] ), .WADDR8(
        INFRAME_FIFO1_GND), .WADDR7(\MEM_WADDR[7] ), .WADDR6(
        \MEM_WADDR[6] ), .WADDR5(\MEM_WADDR[5] ), .WADDR4(
        \MEM_WADDR[4] ), .WADDR3(\MEM_WADDR[3] ), .WADDR2(
        \MEM_WADDR[2] ), .WADDR1(\MEM_WADDR[1] ), .WADDR0(
        \MEM_WADDR[0] ), .WD17(INREG_CH1_0_Q[17]), .WD16(
        INREG_CH1_0_Q[16]), .WD15(INREG_CH1_0_Q[15]), .WD14(
        INREG_CH1_0_Q[14]), .WD13(INREG_CH1_0_Q[13]), .WD12(
        INREG_CH1_0_Q[12]), .WD11(INREG_CH1_0_Q[11]), .WD10(
        INREG_CH1_0_Q[10]), .WD9(INREG_CH1_0_Q[9]), .WD8(
        INREG_CH1_0_Q[8]), .WD7(INREG_CH1_0_Q[7]), .WD6(
        INREG_CH1_0_Q[6]), .WD5(INREG_CH1_0_Q[5]), .WD4(
        INREG_CH1_0_Q[4]), .WD3(INREG_CH1_0_Q[3]), .WD2(
        INREG_CH1_0_Q[2]), .WD1(INREG_CH1_0_Q[1]), .WD0(
        INREG_CH1_0_Q[0]), .RW0(INFRAME_FIFO1_GND), .RW1(
        INFRAME_FIFO1_VCC), .WW0(INFRAME_FIFO1_GND), .WW1(
        INFRAME_FIFO1_VCC), .PIPE(INFRAME_FIFO1_GND), .REN(MEMRENEG), 
        .WEN(MEMWENEG), .RCLK(GLA), .WCLK(CLKINT_0_Y), .RESET(
        WRITE_RESET_P_0), .RD17(\QXI[17] ), .RD16(\QXI[16] ), .RD15(
        \QXI[15] ), .RD14(\QXI[14] ), .RD13(\QXI[13] ), .RD12(
        \QXI[12] ), .RD11(\QXI[11] ), .RD10(\QXI[10] ), .RD9(\QXI[9] ), 
        .RD8(\QXI[8] ), .RD7(\QXI[7] ), .RD6(\QXI[6] ), .RD5(\QXI[5] ), 
        .RD4(\QXI[4] ), .RD3(\QXI[3] ), .RD2(\QXI[2] ), .RD1(\QXI[1] ), 
        .RD0(\QXI[0] ));
    XNOR3 XNOR3_4 (.A(\RGRYSYNC[5] ), .B(\RGRYSYNC[4] ), .C(
        \RGRYSYNC[3] ), .Y(XNOR3_4_Y));
    XOR2 DFN1C0_FULL_RNO_2 (.A(\WBINNXTSHIFT[7] ), .B(
        \RBINSYNCSHIFT[7] ), .Y(N_1_5));
    XOR2 \XOR2_RBINNXTSHIFT[2]  (.A(XOR2_50_Y), .B(AO1_10_Y), .Y(
        \RBINNXTSHIFT[2] ));
    XOR2 XOR2_42 (.A(\MEM_WADDR[8] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_42_Y));
    DFN1E1C0 \DFN1E1C0_Q[29]  (.D(\QXI[29] ), .CLK(GLA), .CLR(
        READ_RESET_P_1), .E(DVLDI), .Q(INFRAME_FIFO1_0_Q[29]));
    AO1 AO1_21 (.A(XOR2_36_Y), .B(AO1_20_Y), .C(AND2_0_Y), .Y(AO1_21_Y)
        );
    XOR2 XOR2_36 (.A(\MEM_RADDR[6] ), .B(INFRAME_FIFO1_GND), .Y(
        XOR2_36_Y));
    XNOR3 XNOR3_2 (.A(\WGRYSYNC[8] ), .B(\WGRYSYNC[7] ), .C(
        \WGRYSYNC[6] ), .Y(XNOR3_2_Y));
    XNOR2 XNOR2_8 (.A(\RBINNXTSHIFT[3] ), .B(\WBINSYNCSHIFT[3] ), .Y(
        XNOR2_8_Y));
    AND2 AND2_25 (.A(\MEM_RADDR[1] ), .B(INFRAME_FIFO1_GND), .Y(
        AND2_25_Y));
    DFN1C0 \DFN1C0_WGRYSYNC[5]  (.D(DFN1C0_16_Q), .CLK(GLA), .CLR(
        READ_RESET_P), .Q(\WGRYSYNC[5] ));
    
endmodule


module INREG_CH1(
       INREG_CH1_0_Q,
       INBUF_LVDS_0_Y,
       COREABC_0_PRESETN,
       CLKINT_0_Y,
       falling_edge_detector_0_shift_reg_en
    );
output [31:0] INREG_CH1_0_Q;
input  INBUF_LVDS_0_Y;
input  COREABC_0_PRESETN;
input  CLKINT_0_Y;
input  falling_edge_detector_0_shift_reg_en;

    wire BUFF_2_Y, INV_1_Y, MX2_24_Y, MX2_11_Y, BUFF_5_Y, MX2_25_Y, 
        MX2_8_Y, MX2_3_Y, BUFF_1_Y, BUFF_3_Y, MX2_16_Y, MX2_19_Y, 
        BUFF_4_Y, INV_0_Y, MX2_18_Y, MX2_20_Y, MX2_22_Y, INV_2_Y, 
        MX2_5_Y, INV_3_Y, MX2_28_Y, MX2_21_Y, MX2_1_Y, MX2_17_Y, 
        BUFF_0_Y, MX2_29_Y, MX2_13_Y, MX2_10_Y, MX2_27_Y, MX2_31_Y, 
        MX2_23_Y, MX2_6_Y, MX2_30_Y, MX2_4_Y, MX2_9_Y, MX2_14_Y, 
        MX2_2_Y, MX2_15_Y, MX2_26_Y, MX2_0_Y, MX2_12_Y, MX2_7_Y, GND, 
        VCC;
    
    MX2 MX2_18 (.A(INREG_CH1_0_Q[8]), .B(INREG_CH1_0_Q[7]), .S(
        BUFF_4_Y), .Y(MX2_18_Y));
    MX2 MX2_12 (.A(INREG_CH1_0_Q[31]), .B(INREG_CH1_0_Q[30]), .S(
        BUFF_2_Y), .Y(MX2_12_Y));
    MX2 MX2_10 (.A(INREG_CH1_0_Q[26]), .B(INREG_CH1_0_Q[25]), .S(
        BUFF_0_Y), .Y(MX2_10_Y));
    MX2 MX2_7 (.A(INREG_CH1_0_Q[14]), .B(INREG_CH1_0_Q[13]), .S(
        BUFF_3_Y), .Y(MX2_7_Y));
    MX2 MX2_15 (.A(INREG_CH1_0_Q[4]), .B(INREG_CH1_0_Q[3]), .S(
        BUFF_5_Y), .Y(MX2_15_Y));
    MX2 MX2_26 (.A(INREG_CH1_0_Q[24]), .B(INREG_CH1_0_Q[23]), .S(
        BUFF_0_Y), .Y(MX2_26_Y));
    BUFF BUFF_0 (.A(falling_edge_detector_0_shift_reg_en), .Y(BUFF_0_Y)
        );
    DFN0C1 \DFN0C1_Q[29]  (.D(MX2_25_Y), .CLK(CLKINT_0_Y), .CLR(
        INV_1_Y), .Q(INREG_CH1_0_Q[29]));
    MX2 MX2_16 (.A(INREG_CH1_0_Q[28]), .B(INREG_CH1_0_Q[27]), .S(
        BUFF_2_Y), .Y(MX2_16_Y));
    INV INV_3 (.A(COREABC_0_PRESETN), .Y(INV_3_Y));
    DFN0C1 \DFN0C1_Q[15]  (.D(MX2_30_Y), .CLK(CLKINT_0_Y), .CLR(
        INV_0_Y), .Q(INREG_CH1_0_Q[15]));
    DFN0C1 \DFN0C1_Q[10]  (.D(MX2_9_Y), .CLK(CLKINT_0_Y), .CLR(INV_0_Y)
        , .Q(INREG_CH1_0_Q[10]));
    VCC VCC_i (.Y(VCC));
    MX2 MX2_2 (.A(INREG_CH1_0_Q[11]), .B(INREG_CH1_0_Q[10]), .S(
        BUFF_4_Y), .Y(MX2_2_Y));
    DFN0C1 \DFN0C1_Q[14]  (.D(MX2_7_Y), .CLK(CLKINT_0_Y), .CLR(INV_0_Y)
        , .Q(INREG_CH1_0_Q[14]));
    INV INV_1 (.A(COREABC_0_PRESETN), .Y(INV_1_Y));
    MX2 MX2_1 (.A(INREG_CH1_0_Q[7]), .B(INREG_CH1_0_Q[6]), .S(BUFF_4_Y)
        , .Y(MX2_1_Y));
    DFN0C1 \DFN0C1_Q[31]  (.D(MX2_12_Y), .CLK(CLKINT_0_Y), .CLR(
        INV_1_Y), .Q(INREG_CH1_0_Q[31]));
    DFN0C1 \DFN0C1_Q[9]  (.D(MX2_28_Y), .CLK(CLKINT_0_Y), .CLR(INV_0_Y)
        , .Q(INREG_CH1_0_Q[9]));
    MX2 MX2_0 (.A(INREG_CH1_0_Q[20]), .B(INREG_CH1_0_Q[19]), .S(
        BUFF_1_Y), .Y(MX2_0_Y));
    DFN0C1 \DFN0C1_Q[25]  (.D(MX2_17_Y), .CLK(CLKINT_0_Y), .CLR(
        INV_1_Y), .Q(INREG_CH1_0_Q[25]));
    DFN0C1 \DFN0C1_Q[20]  (.D(MX2_0_Y), .CLK(CLKINT_0_Y), .CLR(INV_2_Y)
        , .Q(INREG_CH1_0_Q[20]));
    BUFF BUFF_1 (.A(falling_edge_detector_0_shift_reg_en), .Y(BUFF_1_Y)
        );
    DFN0C1 \DFN0C1_Q[5]  (.D(MX2_14_Y), .CLK(CLKINT_0_Y), .CLR(INV_3_Y)
        , .Q(INREG_CH1_0_Q[5]));
    MX2 MX2_24 (.A(INREG_CH1_0_Q[30]), .B(INREG_CH1_0_Q[29]), .S(
        BUFF_2_Y), .Y(MX2_24_Y));
    DFN0C1 \DFN0C1_Q[24]  (.D(MX2_26_Y), .CLK(CLKINT_0_Y), .CLR(
        INV_1_Y), .Q(INREG_CH1_0_Q[24]));
    DFN0C1 \DFN0C1_Q[12]  (.D(MX2_4_Y), .CLK(CLKINT_0_Y), .CLR(INV_0_Y)
        , .Q(INREG_CH1_0_Q[12]));
    DFN0C1 \DFN0C1_Q[4]  (.D(MX2_15_Y), .CLK(CLKINT_0_Y), .CLR(INV_3_Y)
        , .Q(INREG_CH1_0_Q[4]));
    MX2 MX2_5 (.A(INREG_CH1_0_Q[19]), .B(INREG_CH1_0_Q[18]), .S(
        BUFF_1_Y), .Y(MX2_5_Y));
    DFN0C1 \DFN0C1_Q[2]  (.D(MX2_20_Y), .CLK(CLKINT_0_Y), .CLR(INV_3_Y)
        , .Q(INREG_CH1_0_Q[2]));
    MX2 MX2_14 (.A(INREG_CH1_0_Q[5]), .B(INREG_CH1_0_Q[4]), .S(
        BUFF_5_Y), .Y(MX2_14_Y));
    DFN0C1 \DFN0C1_Q[11]  (.D(MX2_2_Y), .CLK(CLKINT_0_Y), .CLR(INV_0_Y)
        , .Q(INREG_CH1_0_Q[11]));
    GND GND_i (.Y(GND));
    MX2 MX2_9 (.A(INREG_CH1_0_Q[10]), .B(INREG_CH1_0_Q[9]), .S(
        BUFF_4_Y), .Y(MX2_9_Y));
    DFN0C1 \DFN0C1_Q[13]  (.D(MX2_27_Y), .CLK(CLKINT_0_Y), .CLR(
        INV_0_Y), .Q(INREG_CH1_0_Q[13]));
    MX2 MX2_4 (.A(INREG_CH1_0_Q[12]), .B(INREG_CH1_0_Q[11]), .S(
        BUFF_3_Y), .Y(MX2_4_Y));
    DFN0C1 \DFN0C1_Q[3]  (.D(MX2_11_Y), .CLK(CLKINT_0_Y), .CLR(INV_3_Y)
        , .Q(INREG_CH1_0_Q[3]));
    INV INV_2 (.A(COREABC_0_PRESETN), .Y(INV_2_Y));
    DFN0C1 \DFN0C1_Q[16]  (.D(MX2_22_Y), .CLK(CLKINT_0_Y), .CLR(
        INV_2_Y), .Q(INREG_CH1_0_Q[16]));
    DFN0C1 \DFN0C1_Q[22]  (.D(MX2_23_Y), .CLK(CLKINT_0_Y), .CLR(
        INV_2_Y), .Q(INREG_CH1_0_Q[22]));
    MX2 MX2_31 (.A(INREG_CH1_0_Q[0]), .B(INBUF_LVDS_0_Y), .S(BUFF_5_Y), 
        .Y(MX2_31_Y));
    DFN0C1 \DFN0C1_Q[17]  (.D(MX2_3_Y), .CLK(CLKINT_0_Y), .CLR(INV_2_Y)
        , .Q(INREG_CH1_0_Q[17]));
    MX2 MX2_30 (.A(INREG_CH1_0_Q[15]), .B(INREG_CH1_0_Q[14]), .S(
        BUFF_3_Y), .Y(MX2_30_Y));
    DFN0C1 \DFN0C1_Q[21]  (.D(MX2_19_Y), .CLK(CLKINT_0_Y), .CLR(
        INV_2_Y), .Q(INREG_CH1_0_Q[21]));
    DFN0C1 \DFN0C1_Q[6]  (.D(MX2_6_Y), .CLK(CLKINT_0_Y), .CLR(INV_3_Y), 
        .Q(INREG_CH1_0_Q[6]));
    DFN0C1 \DFN0C1_Q[23]  (.D(MX2_13_Y), .CLK(CLKINT_0_Y), .CLR(
        INV_2_Y), .Q(INREG_CH1_0_Q[23]));
    DFN0C1 \DFN0C1_Q[18]  (.D(MX2_29_Y), .CLK(CLKINT_0_Y), .CLR(
        INV_2_Y), .Q(INREG_CH1_0_Q[18]));
    MX2 MX2_6 (.A(INREG_CH1_0_Q[6]), .B(INREG_CH1_0_Q[5]), .S(BUFF_4_Y)
        , .Y(MX2_6_Y));
    MX2 MX2_23 (.A(INREG_CH1_0_Q[22]), .B(INREG_CH1_0_Q[21]), .S(
        BUFF_0_Y), .Y(MX2_23_Y));
    MX2 MX2_27 (.A(INREG_CH1_0_Q[13]), .B(INREG_CH1_0_Q[12]), .S(
        BUFF_3_Y), .Y(MX2_27_Y));
    DFN0C1 \DFN0C1_Q[0]  (.D(MX2_31_Y), .CLK(CLKINT_0_Y), .CLR(INV_3_Y)
        , .Q(INREG_CH1_0_Q[0]));
    DFN0C1 \DFN0C1_Q[26]  (.D(MX2_10_Y), .CLK(CLKINT_0_Y), .CLR(
        INV_1_Y), .Q(INREG_CH1_0_Q[26]));
    MX2 MX2_13 (.A(INREG_CH1_0_Q[23]), .B(INREG_CH1_0_Q[22]), .S(
        BUFF_0_Y), .Y(MX2_13_Y));
    DFN0C1 \DFN0C1_Q[27]  (.D(MX2_21_Y), .CLK(CLKINT_0_Y), .CLR(
        INV_1_Y), .Q(INREG_CH1_0_Q[27]));
    MX2 MX2_29 (.A(INREG_CH1_0_Q[18]), .B(INREG_CH1_0_Q[17]), .S(
        BUFF_1_Y), .Y(MX2_29_Y));
    MX2 MX2_17 (.A(INREG_CH1_0_Q[25]), .B(INREG_CH1_0_Q[24]), .S(
        BUFF_0_Y), .Y(MX2_17_Y));
    DFN0C1 \DFN0C1_Q[7]  (.D(MX2_1_Y), .CLK(CLKINT_0_Y), .CLR(INV_3_Y), 
        .Q(INREG_CH1_0_Q[7]));
    INV INV_0 (.A(COREABC_0_PRESETN), .Y(INV_0_Y));
    MX2 MX2_21 (.A(INREG_CH1_0_Q[27]), .B(INREG_CH1_0_Q[26]), .S(
        BUFF_2_Y), .Y(MX2_21_Y));
    MX2 MX2_28 (.A(INREG_CH1_0_Q[9]), .B(INREG_CH1_0_Q[8]), .S(
        BUFF_4_Y), .Y(MX2_28_Y));
    DFN0C1 \DFN0C1_Q[1]  (.D(MX2_8_Y), .CLK(CLKINT_0_Y), .CLR(INV_3_Y), 
        .Q(INREG_CH1_0_Q[1]));
    BUFF BUFF_5 (.A(falling_edge_detector_0_shift_reg_en), .Y(BUFF_5_Y)
        );
    MX2 MX2_22 (.A(INREG_CH1_0_Q[16]), .B(INREG_CH1_0_Q[15]), .S(
        BUFF_3_Y), .Y(MX2_22_Y));
    DFN0C1 \DFN0C1_Q[19]  (.D(MX2_5_Y), .CLK(CLKINT_0_Y), .CLR(INV_2_Y)
        , .Q(INREG_CH1_0_Q[19]));
    MX2 MX2_20 (.A(INREG_CH1_0_Q[2]), .B(INREG_CH1_0_Q[1]), .S(
        BUFF_5_Y), .Y(MX2_20_Y));
    DFN0C1 \DFN0C1_Q[8]  (.D(MX2_18_Y), .CLK(CLKINT_0_Y), .CLR(INV_0_Y)
        , .Q(INREG_CH1_0_Q[8]));
    MX2 MX2_19 (.A(INREG_CH1_0_Q[21]), .B(INREG_CH1_0_Q[20]), .S(
        BUFF_1_Y), .Y(MX2_19_Y));
    DFN0C1 \DFN0C1_Q[28]  (.D(MX2_16_Y), .CLK(CLKINT_0_Y), .CLR(
        INV_1_Y), .Q(INREG_CH1_0_Q[28]));
    BUFF BUFF_4 (.A(falling_edge_detector_0_shift_reg_en), .Y(BUFF_4_Y)
        );
    MX2 MX2_8 (.A(INREG_CH1_0_Q[1]), .B(INREG_CH1_0_Q[0]), .S(BUFF_5_Y)
        , .Y(MX2_8_Y));
    MX2 MX2_3 (.A(INREG_CH1_0_Q[17]), .B(INREG_CH1_0_Q[16]), .S(
        BUFF_1_Y), .Y(MX2_3_Y));
    BUFF BUFF_3 (.A(falling_edge_detector_0_shift_reg_en), .Y(BUFF_3_Y)
        );
    MX2 MX2_25 (.A(INREG_CH1_0_Q[29]), .B(INREG_CH1_0_Q[28]), .S(
        BUFF_2_Y), .Y(MX2_25_Y));
    MX2 MX2_11 (.A(INREG_CH1_0_Q[3]), .B(INREG_CH1_0_Q[2]), .S(
        BUFF_5_Y), .Y(MX2_11_Y));
    DFN0C1 \DFN0C1_Q[30]  (.D(MX2_24_Y), .CLK(CLKINT_0_Y), .CLR(
        INV_1_Y), .Q(INREG_CH1_0_Q[30]));
    BUFF BUFF_2 (.A(falling_edge_detector_0_shift_reg_en), .Y(BUFF_2_Y)
        );
    
endmodule


module falling_edge_detector_32s(
       COREABC_0_PRESETN,
       CLKINT_0_Y,
       WEP,
       INBUF_LVDS_1_Y,
       falling_edge_detector_0_shift_reg_en
    );
input  COREABC_0_PRESETN;
input  CLKINT_0_Y;
output WEP;
input  INBUF_LVDS_1_Y;
output falling_edge_detector_0_shift_reg_en;

    wire N_1, \cnt_q[1]_net_1 , \cnt_q[2]_net_1 , 
        \DWACT_ADD_CI_0_TMP[0] , N_1_1, 
        \DWACT_ADD_CI_0_pog_array_1[0] , \cnt_q_5[4] , 
        \cnt_q[4]_net_1 , un1_active_1_sqmuxa, \cnt_q_5[3] , 
        \cnt_q[3]_net_1 , \DWACT_ADD_CI_0_g_array_1[0] , active_net_1, 
        \cnt_q[0]_net_1 , active_0_sqmuxa_1, active8_2, active8_1, 
        \cnt_q_5[0] , active_0_sqmuxa, \DWACT_ADD_CI_0_partial_sum[0] , 
        active_1_sqmuxa, \cnt_q_5[2] , I_22_3, \cnt_q_5[1] , I_18_3, 
        GND, VCC;
    
    DFN0C0 \cnt_q[1]  (.D(\cnt_q_5[1] ), .CLK(CLKINT_0_Y), .CLR(
        COREABC_0_PRESETN), .Q(\cnt_q[1]_net_1 ));
    OR2 active_RNIV29H (.A(active_net_1), .B(INBUF_LVDS_1_Y), .Y(
        falling_edge_detector_0_shift_reg_en));
    DFN0C0 \cnt_q[0]  (.D(\cnt_q_5[0] ), .CLK(CLKINT_0_Y), .CLR(
        COREABC_0_PRESETN), .Q(\cnt_q[0]_net_1 ));
    NOR2B \cnt_q_RNO[2]  (.A(I_22_3), .B(un1_active_1_sqmuxa), .Y(
        \cnt_q_5[2] ));
    NOR2B \cnt_q_RNO[1]  (.A(I_18_3), .B(un1_active_1_sqmuxa), .Y(
        \cnt_q_5[1] ));
    AOI1B active_RNI1U4M1 (.A(active8_2), .B(active8_1), .C(
        active_net_1), .Y(active_1_sqmuxa));
    NOR2A active_RNIV29H_0 (.A(INBUF_LVDS_1_Y), .B(active_net_1), .Y(
        active_0_sqmuxa));
    XOR2 un1_cnt_q_I_22 (.A(\cnt_q[2]_net_1 ), .B(
        \DWACT_ADD_CI_0_g_array_1[0] ), .Y(I_22_3));
    XOR2 un1_cnt_q_I_18 (.A(\cnt_q[1]_net_1 ), .B(
        \DWACT_ADD_CI_0_TMP[0] ), .Y(I_18_3));
    XA1A \cnt_q_RNO[3]  (.A(\cnt_q[3]_net_1 ), .B(N_1), .C(
        un1_active_1_sqmuxa), .Y(\cnt_q_5[3] ));
    VCC VCC_i (.Y(VCC));
    AND2 un1_cnt_q_I_28 (.A(\cnt_q[2]_net_1 ), .B(\cnt_q[3]_net_1 ), 
        .Y(\DWACT_ADD_CI_0_pog_array_1[0] ));
    NOR2B \cnt_q_RNIB9PK[0]  (.A(\cnt_q[3]_net_1 ), .B(
        \cnt_q[0]_net_1 ), .Y(active8_1));
    DFN0C0 \cnt_q[4]  (.D(\cnt_q_5[4] ), .CLK(CLKINT_0_Y), .CLR(
        COREABC_0_PRESETN), .Q(\cnt_q[4]_net_1 ));
    NOR2B un1_cnt_q_G_1 (.A(falling_edge_detector_0_shift_reg_en), .B(
        \cnt_q[0]_net_1 ), .Y(\DWACT_ADD_CI_0_TMP[0] ));
    GND GND_i (.Y(GND));
    DFN0C0 \cnt_q[3]  (.D(\cnt_q_5[3] ), .CLK(CLKINT_0_Y), .CLR(
        COREABC_0_PRESETN), .Q(\cnt_q[3]_net_1 ));
    DFN0C0 \cnt_q[2]  (.D(\cnt_q_5[2] ), .CLK(CLKINT_0_Y), .CLR(
        COREABC_0_PRESETN), .Q(\cnt_q[2]_net_1 ));
    XOR2 un1_cnt_q_I_16 (.A(\cnt_q[0]_net_1 ), .B(
        falling_edge_detector_0_shift_reg_en), .Y(
        \DWACT_ADD_CI_0_partial_sum[0] ));
    XA1A \cnt_q_RNO[4]  (.A(\cnt_q[4]_net_1 ), .B(N_1_1), .C(
        un1_active_1_sqmuxa), .Y(\cnt_q_5[4] ));
    OR3C un1_cnt_q_G_2 (.A(\cnt_q[1]_net_1 ), .B(\cnt_q[2]_net_1 ), .C(
        \DWACT_ADD_CI_0_TMP[0] ), .Y(N_1));
    OR3C we_q_RNO (.A(active8_1), .B(active8_2), .C(active_net_1), .Y(
        active_0_sqmuxa_1));
    OR3C un1_cnt_q_G_4 (.A(\DWACT_ADD_CI_0_pog_array_1[0] ), .B(
        \cnt_q[1]_net_1 ), .C(\DWACT_ADD_CI_0_TMP[0] ), .Y(N_1_1));
    NOR2B un1_cnt_q_G_3 (.A(\DWACT_ADD_CI_0_TMP[0] ), .B(
        \cnt_q[1]_net_1 ), .Y(\DWACT_ADD_CI_0_g_array_1[0] ));
    DFN0E0C0 active (.D(active_0_sqmuxa), .CLK(CLKINT_0_Y), .CLR(
        COREABC_0_PRESETN), .E(un1_active_1_sqmuxa), .Q(active_net_1));
    DFI0P0 we_q (.D(active_0_sqmuxa_1), .CLK(CLKINT_0_Y), .PRE(
        COREABC_0_PRESETN), .QN(WEP));
    NOR3C \cnt_q_RNIJ06V[4]  (.A(\cnt_q[2]_net_1 ), .B(
        \cnt_q[4]_net_1 ), .C(\cnt_q[1]_net_1 ), .Y(active8_2));
    OR2A active_RNI01E72 (.A(falling_edge_detector_0_shift_reg_en), .B(
        active_1_sqmuxa), .Y(un1_active_1_sqmuxa));
    MX2 \cnt_q_RNO[0]  (.A(active_0_sqmuxa), .B(
        \DWACT_ADD_CI_0_partial_sum[0] ), .S(un1_active_1_sqmuxa), .Y(
        \cnt_q_5[0] ));
    
endmodule


module top_m1_CoreUARTapb_0_Tx_async_0s_0s_0s_1s_2s_3s_4s_5s_6s(
       tx_hold_reg,
       COREABC_0_PRESETN,
       GLA,
       TX_c,
       CoreUARTapb_0_TXRDY,
       xmit_pulse,
       tx_hold_reg5
    );
input  [7:0] tx_hold_reg;
input  COREABC_0_PRESETN;
input  GLA;
output TX_c;
output CoreUARTapb_0_TXRDY;
input  xmit_pulse;
input  tx_hold_reg5;

    wire tx_hold_reg5_i, m35_0, \xmit_state_i_0[1] , 
        \xmit_state[2]_net_1 , N_145, \xmit_state[0]_net_1 , 
        \xmit_state_ns[0] , \xmit_state[3]_net_1 , N_33, N_58_mux, 
        xmit_bit_sel_e0, \xmit_bit_sel[0]_net_1 , tx_4, N_55, N_54, 
        \xmit_bit_sel[3]_net_1 , N_46, N_53, \xmit_bit_sel[2]_net_1 , 
        N_49, N_52, \xmit_bit_sel[1]_net_1 , \tx_byte[6]_net_1 , 
        \tx_byte[7]_net_1 , \tx_byte[4]_net_1 , \tx_byte[5]_net_1 , 
        N_42, N_45, \tx_byte[2]_net_1 , \tx_byte[3]_net_1 , 
        \tx_byte[0]_net_1 , \tx_byte[1]_net_1 , \xmit_state[5]_net_1 , 
        \xmit_state_ns[1] , \xmit_state_RNO[3]_net_1 , N_26, N_27, 
        N_183, \xmit_state_ns[5] , N_20, N_24, N_5_0, N_15_0, N_11_0, 
        N_4_0, N_7_0, txrdy_int_1_sqmuxa, GND, VCC;
    
    DFN1E0P0 txrdy_int (.D(tx_hold_reg5_i), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .E(txrdy_int_1_sqmuxa), .Q(
        CoreUARTapb_0_TXRDY));
    NOR2B \xmit_bit_sel_RNI5GED1[2]  (.A(N_4_0), .B(
        \xmit_bit_sel[2]_net_1 ), .Y(N_5_0));
    DFN1C0 \xmit_state[3]  (.D(\xmit_state_RNO[3]_net_1 ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\xmit_state[3]_net_1 ));
    MX2C tx_RNO_8 (.A(\tx_byte[6]_net_1 ), .B(\tx_byte[7]_net_1 ), .S(
        \xmit_bit_sel[0]_net_1 ), .Y(N_52));
    DFN1E1C0 \tx_byte[0]  (.D(tx_hold_reg[0]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_26), .Q(\tx_byte[0]_net_1 ));
    DFN1P0 \xmit_state[0]  (.D(\xmit_state_ns[0] ), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .Q(\xmit_state[0]_net_1 ));
    DFN1E1C0 \tx_byte[4]  (.D(tx_hold_reg[4]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_26), .Q(\tx_byte[4]_net_1 ));
    OR2A \xmit_state_RNO[1]  (.A(\xmit_state[0]_net_1 ), .B(
        CoreUARTapb_0_TXRDY), .Y(\xmit_state_ns[1] ));
    XA1 \xmit_bit_sel_RNO[1]  (.A(\xmit_bit_sel[0]_net_1 ), .B(
        \xmit_bit_sel[1]_net_1 ), .C(\xmit_state[3]_net_1 ), .Y(N_15_0)
        );
    VCC VCC_i (.Y(VCC));
    MX2 \xmit_state_RNO_1[5]  (.A(\xmit_state[5]_net_1 ), .B(N_183), 
        .S(xmit_pulse), .Y(N_24));
    DFN1E1C0 \tx_byte[5]  (.D(tx_hold_reg[5]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_26), .Q(\tx_byte[5]_net_1 ));
    NOR2A \xmit_state_RNO_0[5]  (.A(\xmit_state[5]_net_1 ), .B(
        xmit_pulse), .Y(N_20));
    NOR3A tx_RNO_0 (.A(\xmit_state_i_0[1] ), .B(\xmit_state[0]_net_1 ), 
        .C(xmit_pulse), .Y(N_145));
    MX2C tx_RNO_7 (.A(\tx_byte[4]_net_1 ), .B(\tx_byte[5]_net_1 ), .S(
        \xmit_bit_sel[0]_net_1 ), .Y(N_49));
    DFN1C0 \xmit_state[5]  (.D(\xmit_state_ns[5] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\xmit_state[5]_net_1 ));
    NOR2A \xmit_bit_sel_RNIUCJS1[3]  (.A(N_5_0), .B(
        \xmit_bit_sel[3]_net_1 ), .Y(N_183));
    MX2A tx_RNO (.A(\xmit_state[2]_net_1 ), .B(N_55), .S(
        \xmit_state[3]_net_1 ), .Y(tx_4));
    DFN1C0 \xmit_state[2]  (.D(N_58_mux), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\xmit_state[2]_net_1 ));
    DFN1E1C0 \xmit_bit_sel[3]  (.D(N_7_0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(xmit_pulse), .Q(\xmit_bit_sel[3]_net_1 )
        );
    MX2C tx_RNO_5 (.A(\tx_byte[0]_net_1 ), .B(\tx_byte[1]_net_1 ), .S(
        \xmit_bit_sel[0]_net_1 ), .Y(N_42));
    NOR2A \xmit_state_RNO_0[0]  (.A(\xmit_state_i_0[1] ), .B(
        \xmit_state[2]_net_1 ), .Y(m35_0));
    MX2 tx_RNO_2 (.A(N_46), .B(N_53), .S(\xmit_bit_sel[2]_net_1 ), .Y(
        N_54));
    MX2C tx_RNO_6 (.A(\tx_byte[2]_net_1 ), .B(\tx_byte[3]_net_1 ), .S(
        \xmit_bit_sel[0]_net_1 ), .Y(N_45));
    DFN1E1C0 \xmit_bit_sel[2]  (.D(N_11_0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(xmit_pulse), .Q(\xmit_bit_sel[2]_net_1 )
        );
    DFN1E0P0 tx (.D(tx_4), .CLK(GLA), .PRE(COREABC_0_PRESETN), .E(
        N_145), .Q(TX_c));
    DFN1E1C0 \tx_byte[3]  (.D(tx_hold_reg[3]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_26), .Q(\tx_byte[3]_net_1 ));
    MX2C \xmit_state_RNO_1[0]  (.A(CoreUARTapb_0_TXRDY), .B(xmit_pulse)
        , .S(\xmit_state[5]_net_1 ), .Y(N_33));
    DFN1E1C0 \tx_byte[7]  (.D(tx_hold_reg[7]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_26), .Q(\tx_byte[7]_net_1 ));
    MX2B \xmit_state_RNO[3]  (.A(N_26), .B(N_27), .S(
        \xmit_state[3]_net_1 ), .Y(\xmit_state_RNO[3]_net_1 ));
    GND GND_i (.Y(GND));
    XA1 \xmit_bit_sel_RNO[2]  (.A(\xmit_bit_sel[2]_net_1 ), .B(N_4_0), 
        .C(\xmit_state[3]_net_1 ), .Y(N_11_0));
    NOR3A \xmit_state_RNO[0]  (.A(m35_0), .B(\xmit_state[3]_net_1 ), 
        .C(N_33), .Y(\xmit_state_ns[0] ));
    AXOI5 \xmit_bit_sel_RNO[0]  (.A(\xmit_state[3]_net_1 ), .B(
        xmit_pulse), .C(\xmit_bit_sel[0]_net_1 ), .Y(xmit_bit_sel_e0));
    NOR2B \xmit_bit_sel_RNIDK9U[1]  (.A(\xmit_bit_sel[1]_net_1 ), .B(
        \xmit_bit_sel[0]_net_1 ), .Y(N_4_0));
    MX2 \xmit_state_RNO[5]  (.A(N_20), .B(N_24), .S(
        \xmit_state[3]_net_1 ), .Y(\xmit_state_ns[5] ));
    DFN1E1C0 \tx_byte[6]  (.D(tx_hold_reg[6]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_26), .Q(\tx_byte[6]_net_1 ));
    DFN1E1C0 \xmit_bit_sel[1]  (.D(N_15_0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(xmit_pulse), .Q(\xmit_bit_sel[1]_net_1 )
        );
    MX2 tx_RNO_3 (.A(N_42), .B(N_45), .S(\xmit_bit_sel[1]_net_1 ), .Y(
        N_46));
    DFN1P0 \xmit_state[1]  (.D(\xmit_state_ns[1] ), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .Q(\xmit_state_i_0[1] ));
    DFN1C0 \xmit_bit_sel[0]  (.D(xmit_bit_sel_e0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\xmit_bit_sel[0]_net_1 ));
    AO1C \xmit_state_RNO[2]  (.A(xmit_pulse), .B(\xmit_state[2]_net_1 )
        , .C(\xmit_state_i_0[1] ), .Y(N_58_mux));
    MX2 tx_RNO_4 (.A(N_49), .B(N_52), .S(\xmit_bit_sel[1]_net_1 ), .Y(
        N_53));
    DFN1E1C0 \tx_byte[2]  (.D(tx_hold_reg[2]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_26), .Q(\tx_byte[2]_net_1 ));
    INV txrdy_int_RNO (.A(tx_hold_reg5), .Y(tx_hold_reg5_i));
    NOR3B \xmit_state_RNO_0[3]  (.A(xmit_pulse), .B(N_183), .C(
        \xmit_state[2]_net_1 ), .Y(N_27));
    NOR2 tx_RNO_1 (.A(N_54), .B(\xmit_bit_sel[3]_net_1 ), .Y(N_55));
    DFN1E1C0 \tx_byte[1]  (.D(tx_hold_reg[1]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_26), .Q(\tx_byte[1]_net_1 ));
    NOR2B \xmit_state_RNIFM7L[2]  (.A(\xmit_state[2]_net_1 ), .B(
        xmit_pulse), .Y(N_26));
    XA1 \xmit_bit_sel_RNO[3]  (.A(\xmit_bit_sel[3]_net_1 ), .B(N_5_0), 
        .C(\xmit_state[3]_net_1 ), .Y(N_7_0));
    NOR2 txrdy_int_RNO_0 (.A(N_26), .B(tx_hold_reg5), .Y(
        txrdy_int_1_sqmuxa));
    
endmodule


module top_m1_CoreUARTapb_0_Clock_gen_1s_0s(
       COREABC_0_PRESETN,
       GLA,
       baud_clock,
       xmit_pulse
    );
input  COREABC_0_PRESETN;
input  GLA;
output baud_clock;
output xmit_pulse;

    wire N_12, \baud_cntr[1] , \baud_cntr[0] , N_10, \baud_cntr[3] , 
        \DWACT_FDEC_E[0] , N_5, \baud_cntr[8] , \DWACT_FDEC_E[4] , N_2, 
        \DWACT_FDEC_E[7] , \DWACT_FDEC_E[6] , baud_cntr8_1, 
        baud_cntr_one4_2, baud_cntr_one4_1, baud_cntr_one4_11_2, 
        \baud_cntr[11] , \baud_cntr[12] , \baud_cntr[9] , 
        baud_cntr_one4_8_0, \baud_cntr[7] , \baud_cntr[5] , 
        baud_cntr_one4_8, \baud_cntr[4] , \baud_cntr[6] , 
        baud_cntr_one4_11, \baud_cntr[10] , baud_cntr8, baud_cntr_one4, 
        xmit_clock5, \xmit_cntr[2]_net_1 , \xmit_cntr[3]_net_1 , 
        xmit_cntr_c1, baud_clock_int27, \xmit_cntr[0]_net_1 , 
        baud_cntr_one, un1_xmit_cntr, xmit_clock_net_1, 
        \xmit_cntr[1]_net_1 , xmit_cntr_n3, xmit_cntr_n2, xmit_cntr_n1, 
        \baud_cntr_35[1] , I_5, baud_clock_int_1_sqmuxa_11, 
        \baud_cntr[2] , xmit_cntr_e0, \baud_cntr_35[12] , I_35, 
        \baud_cntr_35[11] , I_32, \baud_cntr_35[10] , I_28, 
        \baud_cntr_35[9] , I_26, \baud_cntr_35[8] , I_23, 
        \baud_cntr_35[7] , I_20_3, \baud_cntr_35[6] , I_17, 
        \baud_cntr_35[5] , I_14, \baud_cntr_35[4] , I_12, 
        \baud_cntr_35[3] , I_9, \baud_cntr_35[2] , I_7, 
        \baud_cntr_35[0] , N_3, \DWACT_FDEC_E[2] , \DWACT_FDEC_E[5] , 
        N_4, \DWACT_FDEC_E[3] , N_6, N_7, N_8, \DWACT_FDEC_E[1] , N_9, 
        N_11, GND, VCC;
    
    XNOR2 un3_baud_cntr_I_23 (.A(N_6), .B(\baud_cntr[8] ), .Y(I_23));
    DFN1C0 \genblk1.baud_cntr[4]  (.D(\baud_cntr_35[4] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\baud_cntr[4] ));
    AX1C \xmit_cntr_RNO[3]  (.A(\xmit_cntr[2]_net_1 ), .B(xmit_cntr_c1)
        , .C(\xmit_cntr[3]_net_1 ), .Y(xmit_cntr_n3));
    DFN1C0 \genblk1.baud_cntr[1]  (.D(\baud_cntr_35[1] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\baud_cntr[1] ));
    OR2 un3_baud_cntr_I_11 (.A(\baud_cntr[3] ), .B(\DWACT_FDEC_E[0] ), 
        .Y(N_10));
    DFN1C0 \genblk1.baud_cntr[3]  (.D(\baud_cntr_35[3] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\baud_cntr[3] ));
    DFN1E1C0 \xmit_cntr[3]  (.D(xmit_cntr_n3), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(baud_clock), .Q(\xmit_cntr[3]_net_1 ));
    XNOR2 un3_baud_cntr_I_17 (.A(N_8), .B(\baud_cntr[6] ), .Y(I_17));
    OR3 un3_baud_cntr_I_10 (.A(\baud_cntr[0] ), .B(\baud_cntr[1] ), .C(
        \baud_cntr[2] ), .Y(\DWACT_FDEC_E[0] ));
    NOR3B \genblk1.baud_cntr_one_RNO_0  (.A(\baud_cntr[0] ), .B(
        baud_cntr_one4_2), .C(\baud_cntr[1] ), .Y(baud_cntr_one4_1));
    OR2 \xmit_cntr_RNIBRVN[1]  (.A(\xmit_cntr[1]_net_1 ), .B(
        \xmit_cntr[2]_net_1 ), .Y(un1_xmit_cntr));
    XOR2 \xmit_cntr_RNO[2]  (.A(xmit_cntr_c1), .B(\xmit_cntr[2]_net_1 )
        , .Y(xmit_cntr_n2));
    NOR2A \genblk1.baud_cntr_RNO[3]  (.A(I_9), .B(baud_cntr8), .Y(
        \baud_cntr_35[3] ));
    DFN1C0 \genblk1.baud_cntr[9]  (.D(\baud_cntr_35[9] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\baud_cntr[9] ));
    DFN1C0 \genblk1.baud_clock_int  (.D(baud_clock_int_1_sqmuxa_11), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .Q(baud_clock));
    NOR2A \genblk1.baud_cntr_RNO[2]  (.A(I_7), .B(baud_cntr8), .Y(
        \baud_cntr_35[2] ));
    NOR2B \xmit_cntr_RNI9PVN[1]  (.A(\xmit_cntr[1]_net_1 ), .B(
        \xmit_cntr[0]_net_1 ), .Y(xmit_cntr_c1));
    VCC VCC_i (.Y(VCC));
    OR2 un3_baud_cntr_I_34 (.A(\DWACT_FDEC_E[7] ), .B(
        \DWACT_FDEC_E[6] ), .Y(N_2));
    OR3 un3_baud_cntr_I_18 (.A(\baud_cntr[3] ), .B(\baud_cntr[4] ), .C(
        \baud_cntr[5] ), .Y(\DWACT_FDEC_E[2] ));
    XNOR2 un3_baud_cntr_I_5 (.A(\baud_cntr[0] ), .B(\baud_cntr[1] ), 
        .Y(I_5));
    OR3 un3_baud_cntr_I_29 (.A(\baud_cntr[6] ), .B(\baud_cntr[7] ), .C(
        \baud_cntr[8] ), .Y(\DWACT_FDEC_E[5] ));
    OR3 un3_baud_cntr_I_24 (.A(\DWACT_FDEC_E[0] ), .B(
        \DWACT_FDEC_E[2] ), .C(\DWACT_FDEC_E[3] ), .Y(
        \DWACT_FDEC_E[4] ));
    NOR3C xmit_clock_RNO (.A(\xmit_cntr[2]_net_1 ), .B(
        \xmit_cntr[3]_net_1 ), .C(xmit_cntr_c1), .Y(xmit_clock5));
    NOR2A \genblk1.baud_cntr_RNO[9]  (.A(I_26), .B(baud_cntr8), .Y(
        \baud_cntr_35[9] ));
    NOR3C \genblk1.baud_cntr_one_RNO  (.A(baud_cntr_one4_1), .B(
        baud_cntr_one4_8), .C(baud_cntr_one4_11), .Y(baud_cntr_one4));
    OR3 un3_baud_cntr_I_13 (.A(\DWACT_FDEC_E[0] ), .B(\baud_cntr[3] ), 
        .C(\baud_cntr[4] ), .Y(N_9));
    NOR2 \genblk1.baud_cntr_RNO[0]  (.A(\baud_cntr[0] ), .B(baud_cntr8)
        , .Y(\baud_cntr_35[0] ));
    XOR2 \xmit_cntr_RNO[1]  (.A(\xmit_cntr[1]_net_1 ), .B(
        \xmit_cntr[0]_net_1 ), .Y(xmit_cntr_n1));
    NOR2A \genblk1.baud_cntr_RNO[5]  (.A(I_14), .B(baud_cntr8), .Y(
        \baud_cntr_35[5] ));
    NOR3A \genblk1.baud_cntr_RNI642M[1]  (.A(baud_cntr_one4_2), .B(
        \baud_cntr[0] ), .C(\baud_cntr[1] ), .Y(baud_cntr8_1));
    DFN1C0 \genblk1.baud_cntr[7]  (.D(\baud_cntr_35[7] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\baud_cntr[7] ));
    XNOR2 un3_baud_cntr_I_35 (.A(N_2), .B(\baud_cntr[12] ), .Y(I_35));
    DFN1C0 \genblk1.baud_cntr[5]  (.D(\baud_cntr_35[5] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\baud_cntr[5] ));
    OR2 un3_baud_cntr_I_25 (.A(\baud_cntr[8] ), .B(\DWACT_FDEC_E[4] ), 
        .Y(N_5));
    DFN1C0 \genblk1.baud_cntr[8]  (.D(\baud_cntr_35[8] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\baud_cntr[8] ));
    XNOR2 un3_baud_cntr_I_26 (.A(N_5), .B(\baud_cntr[9] ), .Y(I_26));
    NOR2 \genblk1.baud_cntr_RNI541B[2]  (.A(\baud_cntr[3] ), .B(
        \baud_cntr[2] ), .Y(baud_cntr_one4_2));
    GND GND_i (.Y(GND));
    XNOR2 un3_baud_cntr_I_32 (.A(N_3), .B(\baud_cntr[11] ), .Y(I_32));
    DFN1C0 \genblk1.baud_cntr[0]  (.D(\baud_cntr_35[0] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\baud_cntr[0] ));
    NOR3A \genblk1.baud_cntr_RNIMK2M[4]  (.A(baud_cntr_one4_8_0), .B(
        \baud_cntr[4] ), .C(\baud_cntr[6] ), .Y(baud_cntr_one4_8));
    OR3 un3_baud_cntr_I_22 (.A(\DWACT_FDEC_E[0] ), .B(
        \DWACT_FDEC_E[2] ), .C(\DWACT_FDEC_E[3] ), .Y(N_6));
    NOR2A \genblk1.baud_clock_int_RNO  (.A(baud_cntr8), .B(
        baud_clock_int27), .Y(baud_clock_int_1_sqmuxa_11));
    OR3 un3_baud_cntr_I_19 (.A(\DWACT_FDEC_E[0] ), .B(
        \DWACT_FDEC_E[2] ), .C(\baud_cntr[6] ), .Y(N_7));
    XNOR2 un3_baud_cntr_I_14 (.A(N_9), .B(\baud_cntr[5] ), .Y(I_14));
    OR3 un3_baud_cntr_I_8 (.A(\baud_cntr[0] ), .B(\baud_cntr[1] ), .C(
        \baud_cntr[2] ), .Y(N_11));
    OR3 un3_baud_cntr_I_31 (.A(\DWACT_FDEC_E[6] ), .B(\baud_cntr[9] ), 
        .C(\baud_cntr[10] ), .Y(N_3));
    NOR2A \genblk1.baud_cntr_RNO[8]  (.A(I_23), .B(baud_cntr8), .Y(
        \baud_cntr_35[8] ));
    XOR2 \xmit_cntr_RNO[0]  (.A(\xmit_cntr[0]_net_1 ), .B(baud_clock), 
        .Y(xmit_cntr_e0));
    XNOR2 un3_baud_cntr_I_7 (.A(N_12), .B(\baud_cntr[2] ), .Y(I_7));
    NOR2A \genblk1.baud_cntr_RNO[7]  (.A(I_20_3), .B(baud_cntr8), .Y(
        \baud_cntr_35[7] ));
    NOR2 \genblk1.baud_cntr_RNICB1B[5]  (.A(\baud_cntr[7] ), .B(
        \baud_cntr[5] ), .Y(baud_cntr_one4_8_0));
    OR3 un3_baud_cntr_I_30 (.A(\DWACT_FDEC_E[0] ), .B(
        \DWACT_FDEC_E[2] ), .C(\DWACT_FDEC_E[5] ), .Y(
        \DWACT_FDEC_E[6] ));
    OR2 un3_baud_cntr_I_21 (.A(\baud_cntr[6] ), .B(\baud_cntr[7] ), .Y(
        \DWACT_FDEC_E[3] ));
    OR2 un3_baud_cntr_I_6 (.A(\baud_cntr[1] ), .B(\baud_cntr[0] ), .Y(
        N_12));
    DFN1C0 \genblk1.baud_cntr_one  (.D(baud_cntr_one4), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(baud_cntr_one));
    NOR2A \genblk1.baud_cntr_RNO[6]  (.A(I_17), .B(baud_cntr8), .Y(
        \baud_cntr_35[6] ));
    DFN1E1C0 \xmit_cntr[2]  (.D(xmit_cntr_n2), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(baud_clock), .Q(\xmit_cntr[2]_net_1 ));
    OR3 un3_baud_cntr_I_27 (.A(\DWACT_FDEC_E[4] ), .B(\baud_cntr[8] ), 
        .C(\baud_cntr[9] ), .Y(N_4));
    NOR3C \genblk1.baud_cntr_RNIJE592[1]  (.A(baud_cntr8_1), .B(
        baud_cntr_one4_8), .C(baud_cntr_one4_11), .Y(baud_cntr8));
    XNOR2 un3_baud_cntr_I_20 (.A(N_7), .B(\baud_cntr[7] ), .Y(I_20_3));
    DFN1C0 \genblk1.baud_cntr[10]  (.D(\baud_cntr_35[10] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\baud_cntr[10] ));
    NOR3C \genblk1.baud_cntr_one_RNIONFG1  (.A(\xmit_cntr[0]_net_1 ), 
        .B(baud_cntr_one), .C(un1_xmit_cntr), .Y(baud_clock_int27));
    OR2 un3_baud_cntr_I_15 (.A(\baud_cntr[3] ), .B(\baud_cntr[4] ), .Y(
        \DWACT_FDEC_E[1] ));
    DFN1C0 \genblk1.baud_cntr[6]  (.D(\baud_cntr_35[6] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\baud_cntr[6] ));
    NOR2B xmit_clock_RNIOESC (.A(xmit_clock_net_1), .B(baud_clock), .Y(
        xmit_pulse));
    DFN1E1C0 xmit_clock (.D(xmit_clock5), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(baud_clock), .Q(xmit_clock_net_1));
    OR3 un3_baud_cntr_I_16 (.A(\DWACT_FDEC_E[0] ), .B(
        \DWACT_FDEC_E[1] ), .C(\baud_cntr[5] ), .Y(N_8));
    NOR2A \genblk1.baud_cntr_RNO[12]  (.A(I_35), .B(baud_cntr8), .Y(
        \baud_cntr_35[12] ));
    DFN1C0 \genblk1.baud_cntr[12]  (.D(\baud_cntr_35[12] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\baud_cntr[12] ));
    DFN1E1C0 \xmit_cntr[1]  (.D(xmit_cntr_n1), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(baud_clock), .Q(\xmit_cntr[1]_net_1 ));
    NOR2A \genblk1.baud_cntr_RNO[4]  (.A(I_12), .B(baud_cntr8), .Y(
        \baud_cntr_35[4] ));
    DFN1C0 \genblk1.baud_cntr[2]  (.D(\baud_cntr_35[2] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\baud_cntr[2] ));
    NOR2A \genblk1.baud_cntr_RNO[10]  (.A(I_28), .B(baud_cntr8), .Y(
        \baud_cntr_35[10] ));
    DFN1C0 \xmit_cntr[0]  (.D(xmit_cntr_e0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\xmit_cntr[0]_net_1 ));
    XNOR2 un3_baud_cntr_I_9 (.A(N_11), .B(\baud_cntr[3] ), .Y(I_9));
    XNOR2 un3_baud_cntr_I_28 (.A(N_4), .B(\baud_cntr[10] ), .Y(I_28));
    XNOR2 un3_baud_cntr_I_12 (.A(N_10), .B(\baud_cntr[4] ), .Y(I_12));
    DFN1C0 \genblk1.baud_cntr[11]  (.D(\baud_cntr_35[11] ), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .Q(\baud_cntr[11] ));
    NOR3A \genblk1.baud_cntr_RNINL0T[10]  (.A(baud_cntr_one4_11_2), .B(
        \baud_cntr[8] ), .C(\baud_cntr[10] ), .Y(baud_cntr_one4_11));
    OR3 un3_baud_cntr_I_33 (.A(\baud_cntr[9] ), .B(\baud_cntr[10] ), 
        .C(\baud_cntr[11] ), .Y(\DWACT_FDEC_E[7] ));
    NOR2A \genblk1.baud_cntr_RNO[11]  (.A(I_32), .B(baud_cntr8), .Y(
        \baud_cntr_35[11] ));
    NOR3 \genblk1.baud_cntr_RNIU7GH[12]  (.A(\baud_cntr[11] ), .B(
        \baud_cntr[12] ), .C(\baud_cntr[9] ), .Y(baud_cntr_one4_11_2));
    MX2B \genblk1.baud_cntr_RNO[1]  (.A(I_5), .B(baud_clock_int27), .S(
        baud_cntr8), .Y(\baud_cntr_35[1] ));
    
endmodule


module top_m1_CoreUARTapb_0_Rx_async_0s_0s_0s_1s_2s_3s(
       data_out,
       CoreAPB3_0_APBmslave0_PADDR_0,
       RX_c,
       OVERFLOW,
       FRAMING_ERR,
       stop_strobe,
       N_15_0_0,
       un1_read_rx_byte_i,
       COREABC_0_PRESETN,
       GLA,
       PARITY_ERR,
       CoreAPB3_0_APBmslave0_PENABLE,
       un1_read_rx_byte,
       CoreAPB3_0_APBmslave0_PWRITE,
       CoreAPB3_0_APBmslave1_PSELx,
       N_108_mux,
       receive_full,
       baud_clock
    );
output [7:0] data_out;
input  [4:3] CoreAPB3_0_APBmslave0_PADDR_0;
input  RX_c;
output OVERFLOW;
output FRAMING_ERR;
output stop_strobe;
input  N_15_0_0;
input  un1_read_rx_byte_i;
input  COREABC_0_PRESETN;
input  GLA;
output PARITY_ERR;
input  CoreAPB3_0_APBmslave0_PENABLE;
input  un1_read_rx_byte;
input  CoreAPB3_0_APBmslave0_PWRITE;
input  CoreAPB3_0_APBmslave1_PSELx;
output N_108_mux;
output receive_full;
input  baud_clock;

    wire m24_1, \receive_count[3]_net_1 , \receive_count[0]_net_1 , 
        m24_0, \receive_count[1]_net_1 , \receive_count[2]_net_1 , 
        N_94_mux, receive_count_e0, N_246, i12_mux, N_110, i8_mux_3, 
        N_27, \rx_state[0]_net_1 , i9_mux_7, N_56, N_106, 
        \samples[1]_net_1 , \samples[0]_net_1 , N_48, N_47, N_45, N_44, 
        N_40, N_39, m82_e_0, N_89, m5_0, N_12_0, rx_state19_i, 
        rx_state19_i_2, \rx_bit_cnt[1]_net_1 , rx_state19_0, 
        rx_byte_1_sqmuxa, N_92_mux, \rx_bit_cnt[0]_net_1 , 
        rx_bit_cnt_n2, rx_bit_cnt_c1, \rx_bit_cnt[2]_net_1 , N_99, 
        rx_bit_cnt_n3, rx_bit_cnt_15_0, \rx_bit_cnt[3]_net_1 , 
        receive_full_int_1_sqmuxa, \rx_shift_11[0] , 
        \rx_shift[1]_net_1 , \rx_shift_11[1] , \rx_shift[2]_net_1 , 
        \rx_shift_11[3] , \rx_shift[4]_net_1 , \rx_shift_11[6] , 
        \rx_shift[7]_net_1 , N_321, rx_bit_cnt_n1, N_104_mux, N_12_i, 
        N_103, \last_bit[0]_net_1 , \rx_state[1]_net_1 , N_96_mux, 
        i8_mux, \samples[2]_net_1 , N_34, i8_mux_2, N_33, N_26, N_32, 
        N_323, framing_error_int_0_sqmuxa, i8_mux_1, N_98, 
        framing_error_int_2_sqmuxa, i9_mux_5, N_28, i9_mux_3, N_17_0, 
        N_15_0, overflow_int_4, N_11_i, \rx_shift_11[2] , 
        \rx_shift[3]_net_1 , \rx_shift_11[4] , \rx_shift[5]_net_1 , 
        \rx_shift_11[5] , \rx_shift[6]_net_1 , framing_error_0_sqmuxa, 
        framing_error_int_net_1, overflow_1_sqmuxa, overflow_int_net_1, 
        un1_framing_error11, N_99_0, \rx_shift[0]_net_1 , GND, VCC;
    
    MX2 \rx_state_RNO_1[0]  (.A(rx_state19_i), .B(i8_mux_2), .S(
        \rx_state[1]_net_1 ), .Y(N_32));
    DFN1E1C0 overflow_int (.D(overflow_int_4), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(baud_clock), .Q(overflow_int_net_1));
    NOR2A \rx_shift_RNO[5]  (.A(\rx_shift[6]_net_1 ), .B(N_99), .Y(
        \rx_shift_11[5] ));
    DFN1E1P0 \samples[0]  (.D(\samples[1]_net_1 ), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .E(baud_clock), .Q(\samples[0]_net_1 ));
    DFN1E0C0 \rx_shift[2]  (.D(\rx_shift_11[2] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_104_mux), .Q(\rx_shift[2]_net_1 ));
    NOR2 \rx_state_RNINSJ6_2[0]  (.A(\rx_state[1]_net_1 ), .B(
        \rx_state[0]_net_1 ), .Y(N_99));
    NOR2A \rx_shift_RNO[3]  (.A(\rx_shift[4]_net_1 ), .B(N_99), .Y(
        \rx_shift_11[3] ));
    DFN1E1C0 \rx_byte[0]  (.D(\rx_shift[0]_net_1 ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(rx_byte_1_sqmuxa), .Q(data_out[0]));
    NOR3C \receive_count_RNINPCM[2]  (.A(\receive_count[1]_net_1 ), .B(
        \receive_count[2]_net_1 ), .C(\receive_count[0]_net_1 ), .Y(
        N_11_i));
    OR2A \rx_bit_cnt_RNIVOEI[3]  (.A(\rx_bit_cnt[3]_net_1 ), .B(
        \rx_bit_cnt[2]_net_1 ), .Y(rx_state19_i_2));
    NOR3B \receive_count_RNINPCM_0[2]  (.A(\receive_count[1]_net_1 ), 
        .B(\receive_count[2]_net_1 ), .C(\receive_count[0]_net_1 ), .Y(
        N_15_0));
    DFN1E1C0 \receive_count[1]  (.D(N_48), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(baud_clock), .Q(
        \receive_count[1]_net_1 ));
    NOR3B parity_err_RNIE7ID2 (.A(CoreAPB3_0_APBmslave1_PSELx), .B(
        N_12_0), .C(CoreAPB3_0_APBmslave0_PWRITE), .Y(N_108_mux));
    NOR2B \rx_state_RNO_0[1]  (.A(\rx_state[0]_net_1 ), .B(baud_clock), 
        .Y(N_323));
    DFN1E0C0 \rx_shift[7]  (.D(N_96_mux), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_104_mux), .Q(\rx_shift[7]_net_1 ));
    NOR3B receive_full_int_RNI3UFQ1 (.A(N_89), .B(m5_0), .C(
        rx_state19_i), .Y(rx_byte_1_sqmuxa));
    DFN1E0C0 \rx_shift[0]  (.D(\rx_shift_11[0] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_104_mux), .Q(\rx_shift[0]_net_1 ));
    NOR2 \receive_count_RNIRSTE[2]  (.A(\receive_count[1]_net_1 ), .B(
        \receive_count[2]_net_1 ), .Y(m24_0));
    AOI1 receive_full_int_RNO (.A(N_92_mux), .B(m82_e_0), .C(
        un1_read_rx_byte), .Y(receive_full_int_1_sqmuxa));
    MX2 \samples_RNI84432[0]  (.A(i9_mux_5), .B(N_28), .S(N_106), .Y(
        i8_mux_2));
    NOR2B framing_error_RNO (.A(framing_error_int_net_1), .B(
        baud_clock), .Y(framing_error_0_sqmuxa));
    VCC VCC_i (.Y(VCC));
    NOR2A \rx_shift_RNO[1]  (.A(\rx_shift[2]_net_1 ), .B(N_99), .Y(
        \rx_shift_11[1] ));
    DFN1E1C0 \receive_count[3]  (.D(N_40), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(baud_clock), .Q(
        \receive_count[3]_net_1 ));
    DFN1E1C0 \rx_byte[4]  (.D(\rx_shift[4]_net_1 ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(rx_byte_1_sqmuxa), .Q(data_out[4]));
    NOR2A \receive_count_RNIMPRT_0[3]  (.A(N_15_0), .B(
        \receive_count[3]_net_1 ), .Y(N_27));
    NOR2A \rx_shift_RNO[2]  (.A(\rx_shift[3]_net_1 ), .B(N_99), .Y(
        \rx_shift_11[2] ));
    DFN1E0C0 \rx_bit_cnt[2]  (.D(rx_bit_cnt_n2), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_104_mux), .Q(\rx_bit_cnt[2]_net_1 ));
    NOR2A \receive_count_RNIRSTE[0]  (.A(\receive_count[3]_net_1 ), .B(
        \receive_count[0]_net_1 ), .Y(m24_1));
    NOR2B stop_strobe_RNO (.A(N_98), .B(N_12_i), .Y(
        framing_error_int_2_sqmuxa));
    AX1C \receive_count_RNO_0[2]  (.A(\receive_count[1]_net_1 ), .B(
        \receive_count[0]_net_1 ), .C(\receive_count[2]_net_1 ), .Y(
        N_44));
    DFN1E0C0 \rx_bit_cnt[1]  (.D(rx_bit_cnt_n1), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_104_mux), .Q(\rx_bit_cnt[1]_net_1 ));
    MIN3 \rx_shift_RNO_0[7]  (.A(\samples[2]_net_1 ), .B(
        \samples[0]_net_1 ), .C(\samples[1]_net_1 ), .Y(i8_mux));
    NOR2A receive_full_int_RNIFI66 (.A(baud_clock), .B(receive_full), 
        .Y(m5_0));
    XOR2 \receive_count_RNO_0[3]  (.A(N_11_i), .B(
        \receive_count[3]_net_1 ), .Y(N_39));
    NOR2A parity_err_RNIABSI (.A(CoreAPB3_0_APBmslave0_PENABLE), .B(
        PARITY_ERR), .Y(N_99_0));
    MX2A \rx_state_RNIPR943[0]  (.A(i8_mux_3), .B(N_27), .S(
        \rx_state[0]_net_1 ), .Y(i12_mux));
    NOR2 \rx_bit_cnt_RNO[0]  (.A(\rx_bit_cnt[0]_net_1 ), .B(N_99), .Y(
        N_321));
    NOR2A \receive_count_RNO[2]  (.A(N_44), .B(N_246), .Y(N_45));
    DFN1E1C0 stop_strobe_inst_1 (.D(framing_error_int_2_sqmuxa), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(baud_clock), .Q(stop_strobe));
    DFN1E1P0 \samples[1]  (.D(\samples[2]_net_1 ), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .E(baud_clock), .Q(\samples[1]_net_1 ));
    NOR2A \rx_shift_RNO[6]  (.A(\rx_shift[7]_net_1 ), .B(N_99), .Y(
        \rx_shift_11[6] ));
    MX2A \rx_state_RNO[1]  (.A(rx_state19_i), .B(i8_mux_2), .S(
        \rx_state[1]_net_1 ), .Y(N_34));
    NOR2A \rx_shift_RNO[0]  (.A(\rx_shift[1]_net_1 ), .B(N_99), .Y(
        \rx_shift_11[0] ));
    XA1B \rx_bit_cnt_RNO[2]  (.A(rx_bit_cnt_c1), .B(
        \rx_bit_cnt[2]_net_1 ), .C(N_99), .Y(rx_bit_cnt_n2));
    NOR2B \receive_count_RNIMPRT[3]  (.A(N_11_i), .B(
        \receive_count[3]_net_1 ), .Y(N_12_i));
    DFN1E1C0 \rx_byte[1]  (.D(\rx_shift[1]_net_1 ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(rx_byte_1_sqmuxa), .Q(data_out[1]));
    DFN1E1C0 \receive_count[2]  (.D(N_45), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(baud_clock), .Q(
        \receive_count[2]_net_1 ));
    NOR2A \rx_state_RNINSJ6_1[0]  (.A(\rx_state[1]_net_1 ), .B(
        \rx_state[0]_net_1 ), .Y(N_98));
    DFN1E1C0 \rx_state[1]  (.D(N_34), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_323), .Q(\rx_state[1]_net_1 ));
    NOR2 \rx_shift_RNO[7]  (.A(i8_mux), .B(N_99), .Y(N_96_mux));
    DFN1E1C0 \rx_byte[6]  (.D(\rx_shift[6]_net_1 ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(rx_byte_1_sqmuxa), .Q(data_out[6]));
    OR2B \receive_count_RNIMPRT[0]  (.A(m24_1), .B(m24_0), .Y(N_94_mux)
        );
    DFN1E0C0 overflow (.D(un1_read_rx_byte_i), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(overflow_1_sqmuxa), .Q(OVERFLOW));
    NOR3 receive_full_int_RNO_0 (.A(\rx_bit_cnt[1]_net_1 ), .B(
        \rx_bit_cnt[0]_net_1 ), .C(rx_state19_i_2), .Y(N_92_mux));
    NOR2A \receive_count_RNO[1]  (.A(N_47), .B(N_246), .Y(N_48));
    DFN1E0C0 \rx_shift[4]  (.D(\rx_shift_11[4] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_104_mux), .Q(\rx_shift[4]_net_1 ));
    NOR2B \last_bit_RNO[0]  (.A(\last_bit[0]_net_1 ), .B(N_99), .Y(
        N_103));
    DFN1E1C0 \rx_byte[7]  (.D(\rx_shift[7]_net_1 ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(rx_byte_1_sqmuxa), .Q(data_out[7]));
    NOR2A \samples_RNISSMV[0]  (.A(N_94_mux), .B(\samples[0]_net_1 ), 
        .Y(N_56));
    DFN1E1C0 \rx_byte[3]  (.D(\rx_shift[3]_net_1 ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(rx_byte_1_sqmuxa), .Q(data_out[3]));
    GND GND_i (.Y(GND));
    NOR2A \receive_count_RNO[3]  (.A(N_39), .B(N_246), .Y(N_40));
    DFN1E1C0 \rx_byte[2]  (.D(\rx_shift[2]_net_1 ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(rx_byte_1_sqmuxa), .Q(data_out[2]));
    MX2 framing_error_int_RNO_0 (.A(i9_mux_3), .B(N_17_0), .S(N_106), 
        .Y(i8_mux_1));
    DFN1E0C0 receive_full_int (.D(un1_read_rx_byte_i), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(receive_full_int_1_sqmuxa), .Q(
        receive_full));
    XOR2 \receive_count_RNO_0[1]  (.A(\receive_count[1]_net_1 ), .B(
        \receive_count[0]_net_1 ), .Y(N_47));
    AXOI4 \receive_count_RNO[0]  (.A(N_246), .B(baud_clock), .C(
        \receive_count[0]_net_1 ), .Y(receive_count_e0));
    DFN1E1C0 parity_err (.D(N_15_0_0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(un1_read_rx_byte), .Q(PARITY_ERR));
    DFN1E0C0 \rx_shift[6]  (.D(\rx_shift_11[6] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_104_mux), .Q(\rx_shift[6]_net_1 ));
    NOR2A \samples_RNITTMV[1]  (.A(N_94_mux), .B(\samples[1]_net_1 ), 
        .Y(i9_mux_7));
    MX2A \rx_state_RNO[0]  (.A(N_26), .B(N_32), .S(\rx_state[0]_net_1 )
        , .Y(N_33));
    NOR2A \rx_shift_RNO[4]  (.A(\rx_shift[5]_net_1 ), .B(N_99), .Y(
        \rx_shift_11[4] ));
    DFN1E0C0 \rx_shift[1]  (.D(\rx_shift_11[1] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_104_mux), .Q(\rx_shift[1]_net_1 ));
    NOR2A \rx_state_RNIGOTA3[0]  (.A(i12_mux), .B(N_110), .Y(N_246));
    DFN1E0C0 \rx_shift[3]  (.D(\rx_shift_11[3] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_104_mux), .Q(\rx_shift[3]_net_1 ));
    DFN1E1C0 framing_error_int (.D(framing_error_int_0_sqmuxa), .CLK(
        GLA), .CLR(COREABC_0_PRESETN), .E(baud_clock), .Q(
        framing_error_int_net_1));
    NOR2A \rx_state_RNINSJ6_0[0]  (.A(\rx_state[0]_net_1 ), .B(
        \rx_state[1]_net_1 ), .Y(N_89));
    DFN1E1C0 \rx_state[0]  (.D(N_33), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(baud_clock), .Q(\rx_state[0]_net_1 ));
    DFN1E1P0 \samples[2]  (.D(RX_c), .CLK(GLA), .PRE(COREABC_0_PRESETN)
        , .E(baud_clock), .Q(\samples[2]_net_1 ));
    DFN1C0 \receive_count[0]  (.D(receive_count_e0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .Q(\receive_count[0]_net_1 ));
    DFN1E1C0 \rx_byte[5]  (.D(\rx_shift[5]_net_1 ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(rx_byte_1_sqmuxa), .Q(data_out[5]));
    AOI1 framing_error_RNO_0 (.A(framing_error_int_net_1), .B(
        baud_clock), .C(un1_read_rx_byte), .Y(un1_framing_error11));
    NOR2B \rx_bit_cnt_RNIRKEI[1]  (.A(\rx_bit_cnt[1]_net_1 ), .B(
        \rx_bit_cnt[0]_net_1 ), .Y(rx_bit_cnt_c1));
    NOR3B framing_error_int_RNO_2 (.A(\receive_count[3]_net_1 ), .B(
        N_15_0), .C(\samples[0]_net_1 ), .Y(N_17_0));
    NOR3B framing_error_int_RNO_1 (.A(\receive_count[3]_net_1 ), .B(
        N_15_0), .C(\samples[1]_net_1 ), .Y(i9_mux_3));
    NOR2B framing_error_int_RNO (.A(i8_mux_1), .B(N_98), .Y(
        framing_error_int_0_sqmuxa));
    DFN1E0C0 \rx_shift[5]  (.D(\rx_shift_11[5] ), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_104_mux), .Q(\rx_shift[5]_net_1 ));
    DFN1E0C0 \rx_bit_cnt[0]  (.D(N_321), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_104_mux), .Q(\rx_bit_cnt[0]_net_1 ));
    NOR2 \samples_RNITTMV_0[1]  (.A(N_27), .B(\samples[1]_net_1 ), .Y(
        i9_mux_5));
    OR3 \rx_bit_cnt_RNITELD1[1]  (.A(rx_state19_i_2), .B(
        \rx_bit_cnt[1]_net_1 ), .C(rx_state19_0), .Y(rx_state19_i));
    XOR2 \samples_RNIF9M3[2]  (.A(\samples[2]_net_1 ), .B(
        \samples[1]_net_1 ), .Y(N_106));
    NOR2B receive_full_int_RNO_1 (.A(N_89), .B(baud_clock), .Y(m82_e_0)
        );
    AOI1 parity_err_RNI9OJO (.A(CoreAPB3_0_APBmslave0_PADDR_0[3]), .B(
        CoreAPB3_0_APBmslave0_PADDR_0[4]), .C(N_99_0), .Y(N_12_0));
    NOR3B overflow_int_RNO (.A(N_89), .B(receive_full), .C(
        rx_state19_i), .Y(overflow_int_4));
    NOR2 \samples_RNISSMV_0[0]  (.A(N_27), .B(\samples[0]_net_1 ), .Y(
        N_28));
    NOR2B \rx_bit_cnt_RNO_0[3]  (.A(\rx_bit_cnt[2]_net_1 ), .B(
        rx_bit_cnt_c1), .Y(rx_bit_cnt_15_0));
    DFN1E0C0 framing_error (.D(framing_error_0_sqmuxa), .CLK(GLA), 
        .CLR(COREABC_0_PRESETN), .E(un1_framing_error11), .Q(
        FRAMING_ERR));
    DFN1E1P0 \last_bit[0]  (.D(N_94_mux), .CLK(GLA), .PRE(
        COREABC_0_PRESETN), .E(N_103), .Q(\last_bit[0]_net_1 ));
    MX2 \samples_RNI84432_0[0]  (.A(i9_mux_7), .B(N_56), .S(N_106), .Y(
        i8_mux_3));
    AOI1 overflow_RNO (.A(overflow_int_net_1), .B(baud_clock), .C(
        un1_read_rx_byte), .Y(overflow_1_sqmuxa));
    XOR2 \rx_state_RNINSJ6[0]  (.A(\rx_state[1]_net_1 ), .B(
        \rx_state[0]_net_1 ), .Y(N_110));
    XA1B \rx_bit_cnt_RNO[3]  (.A(rx_bit_cnt_15_0), .B(
        \rx_bit_cnt[3]_net_1 ), .C(N_99), .Y(rx_bit_cnt_n3));
    OAI1 \receive_count_RNIKA491[3]  (.A(N_99), .B(N_12_i), .C(
        baud_clock), .Y(N_104_mux));
    DFN1E0C0 \rx_bit_cnt[3]  (.D(rx_bit_cnt_n3), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_104_mux), .Q(\rx_bit_cnt[3]_net_1 ));
    MX2B \rx_state_RNO_0[0]  (.A(N_94_mux), .B(N_12_i), .S(
        \rx_state[1]_net_1 ), .Y(N_26));
    XA1B \rx_bit_cnt_RNO[1]  (.A(\rx_bit_cnt[1]_net_1 ), .B(
        \rx_bit_cnt[0]_net_1 ), .C(N_99), .Y(rx_bit_cnt_n1));
    XOR2 \last_bit_RNI0BVH[0]  (.A(\last_bit[0]_net_1 ), .B(
        \rx_bit_cnt[0]_net_1 ), .Y(rx_state19_0));
    
endmodule


module top_m1_CoreUARTapb_0_COREUART_0s_0s_0s_15s_1s_0s(
       CoreAPB3_0_APBmslave0_PADDR_0,
       data_out,
       CoreAPB3_0_APBmslave0_PWDATA_0,
       CoreAPB3_0_APBmslave0_PADDR_0_d0,
       N_108_mux,
       CoreAPB3_0_APBmslave0_PENABLE,
       PARITY_ERR,
       N_15_0,
       FRAMING_ERR,
       OVERFLOW,
       RX_c,
       CoreUARTapb_0_TXRDY,
       TX_c,
       COREABC_0_PRESETN,
       GLA,
       CoreUARTapb_0_RXRDY,
       N_16_0,
       N_100_mux,
       CoreAPB3_0_APBmslave1_PSELx,
       CoreAPB3_0_APBmslave0_PWRITE
    );
input  [4:3] CoreAPB3_0_APBmslave0_PADDR_0;
output [7:0] data_out;
input  [7:0] CoreAPB3_0_APBmslave0_PWDATA_0;
input  CoreAPB3_0_APBmslave0_PADDR_0_d0;
output N_108_mux;
input  CoreAPB3_0_APBmslave0_PENABLE;
output PARITY_ERR;
input  N_15_0;
output FRAMING_ERR;
output OVERFLOW;
input  RX_c;
output CoreUARTapb_0_TXRDY;
output TX_c;
input  COREABC_0_PRESETN;
input  GLA;
output CoreUARTapb_0_RXRDY;
input  N_16_0;
input  N_100_mux;
input  CoreAPB3_0_APBmslave1_PSELx;
input  CoreAPB3_0_APBmslave0_PWRITE;

    wire un1_read_rx_byte_i_net_1, un1_read_rx_byte_net_1, 
        un1_read_rx_byte_0_net_1, tx_hold_reg5_0, tx_hold_reg5, RXRDY4, 
        receive_full, stop_strobe, \tx_hold_reg[0]_net_1 , 
        \tx_hold_reg[1]_net_1 , \tx_hold_reg[2]_net_1 , 
        \tx_hold_reg[3]_net_1 , \tx_hold_reg[4]_net_1 , 
        \tx_hold_reg[5]_net_1 , \tx_hold_reg[6]_net_1 , 
        \tx_hold_reg[7]_net_1 , baud_clock, xmit_pulse, GND, VCC;
    
    NOR2A \reg_write.tx_hold_reg5_0  (.A(CoreAPB3_0_APBmslave0_PWRITE), 
        .B(CoreAPB3_0_APBmslave0_PADDR_0_d0), .Y(tx_hold_reg5_0));
    DFN1E1C0 \genblk1.RXRDY  (.D(receive_full), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(RXRDY4), .Q(CoreUARTapb_0_RXRDY));
    DFN1E1C0 \tx_hold_reg[7]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[7]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(tx_hold_reg5), .Q(
        \tx_hold_reg[7]_net_1 ));
    top_m1_CoreUARTapb_0_Tx_async_0s_0s_0s_1s_2s_3s_4s_5s_6s make_TX (
        .tx_hold_reg({\tx_hold_reg[7]_net_1 , \tx_hold_reg[6]_net_1 , 
        \tx_hold_reg[5]_net_1 , \tx_hold_reg[4]_net_1 , 
        \tx_hold_reg[3]_net_1 , \tx_hold_reg[2]_net_1 , 
        \tx_hold_reg[1]_net_1 , \tx_hold_reg[0]_net_1 }), 
        .COREABC_0_PRESETN(COREABC_0_PRESETN), .GLA(GLA), .TX_c(TX_c), 
        .CoreUARTapb_0_TXRDY(CoreUARTapb_0_TXRDY), .xmit_pulse(
        xmit_pulse), .tx_hold_reg5(tx_hold_reg5));
    top_m1_CoreUARTapb_0_Clock_gen_1s_0s make_CLOCK_GEN (
        .COREABC_0_PRESETN(COREABC_0_PRESETN), .GLA(GLA), .baud_clock(
        baud_clock), .xmit_pulse(xmit_pulse));
    DFN1E1C0 \tx_hold_reg[5]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[5]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(tx_hold_reg5), .Q(
        \tx_hold_reg[5]_net_1 ));
    DFN1E1C0 \tx_hold_reg[0]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[0]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(tx_hold_reg5), .Q(
        \tx_hold_reg[0]_net_1 ));
    VCC VCC_i (.Y(VCC));
    DFN1E1C0 \tx_hold_reg[3]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[3]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(tx_hold_reg5), .Q(
        \tx_hold_reg[3]_net_1 ));
    DFN1E1C0 \tx_hold_reg[2]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[2]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(tx_hold_reg5), .Q(
        \tx_hold_reg[2]_net_1 ));
    NOR3C \reg_write.tx_hold_reg5  (.A(tx_hold_reg5_0), .B(
        CoreAPB3_0_APBmslave1_PSELx), .C(N_100_mux), .Y(tx_hold_reg5));
    GND GND_i (.Y(GND));
    NOR2 un1_read_rx_byte_0 (.A(CoreAPB3_0_APBmslave0_PADDR_0_d0), .B(
        CoreAPB3_0_APBmslave0_PWRITE), .Y(un1_read_rx_byte_0_net_1));
    DFN1E1C0 \tx_hold_reg[1]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[1]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(tx_hold_reg5), .Q(
        \tx_hold_reg[1]_net_1 ));
    INV un1_read_rx_byte_i (.A(un1_read_rx_byte_net_1), .Y(
        un1_read_rx_byte_i_net_1));
    DFN1E1C0 \tx_hold_reg[6]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[6]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(tx_hold_reg5), .Q(
        \tx_hold_reg[6]_net_1 ));
    OR2A \genblk1.RXRDY_RNO  (.A(receive_full), .B(stop_strobe), .Y(
        RXRDY4));
    NOR3C un1_read_rx_byte (.A(un1_read_rx_byte_0_net_1), .B(
        CoreAPB3_0_APBmslave1_PSELx), .C(N_16_0), .Y(
        un1_read_rx_byte_net_1));
    DFN1E1C0 \tx_hold_reg[4]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[4]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(tx_hold_reg5), .Q(
        \tx_hold_reg[4]_net_1 ));
    top_m1_CoreUARTapb_0_Rx_async_0s_0s_0s_1s_2s_3s make_RX (.data_out({
        data_out[7], data_out[6], data_out[5], data_out[4], 
        data_out[3], data_out[2], data_out[1], data_out[0]}), 
        .CoreAPB3_0_APBmslave0_PADDR_0({
        CoreAPB3_0_APBmslave0_PADDR_0[4], 
        CoreAPB3_0_APBmslave0_PADDR_0[3]}), .RX_c(RX_c), .OVERFLOW(
        OVERFLOW), .FRAMING_ERR(FRAMING_ERR), .stop_strobe(stop_strobe)
        , .N_15_0_0(N_15_0), .un1_read_rx_byte_i(
        un1_read_rx_byte_i_net_1), .COREABC_0_PRESETN(
        COREABC_0_PRESETN), .GLA(GLA), .PARITY_ERR(PARITY_ERR), 
        .CoreAPB3_0_APBmslave0_PENABLE(CoreAPB3_0_APBmslave0_PENABLE), 
        .un1_read_rx_byte(un1_read_rx_byte_net_1), 
        .CoreAPB3_0_APBmslave0_PWRITE(CoreAPB3_0_APBmslave0_PWRITE), 
        .CoreAPB3_0_APBmslave1_PSELx(CoreAPB3_0_APBmslave1_PSELx), 
        .N_108_mux(N_108_mux), .receive_full(receive_full), 
        .baud_clock(baud_clock));
    
endmodule


module top_m1_CoreUARTapb_0_CoreUARTapb_Z6(
       CoreAPB3_0_APBmslave0_PWDATA_0,
       CoreAPB3_0_APBmslave1_PRDATA,
       CoreAPB3_0_APBmslave0_PADDR,
       CoreAPB3_0_APBmslave0_PADDR_0,
       CoreAPB3_0_APBmslave0_PADDR_1_0,
       TX_c,
       RX_c,
       COREABC_0_PRESETN,
       GLA,
       CoreUARTapb_0_RXRDY,
       N_15_0,
       CoreUARTapb_0_TXRDY,
       CoreAPB3_0_APBmslave1_PSELx,
       CoreAPB3_0_APBmslave0_PENABLE,
       CoreAPB3_0_APBmslave0_PWRITE
    );
input  [7:0] CoreAPB3_0_APBmslave0_PWDATA_0;
output [7:0] CoreAPB3_0_APBmslave1_PRDATA;
input  [4:3] CoreAPB3_0_APBmslave0_PADDR;
input  [4:2] CoreAPB3_0_APBmslave0_PADDR_0;
input  CoreAPB3_0_APBmslave0_PADDR_1_0;
output TX_c;
input  RX_c;
input  COREABC_0_PRESETN;
input  GLA;
output CoreUARTapb_0_RXRDY;
output N_15_0;
output CoreUARTapb_0_TXRDY;
input  CoreAPB3_0_APBmslave1_PSELx;
input  CoreAPB3_0_APBmslave0_PENABLE;
input  CoreAPB3_0_APBmslave0_PWRITE;

    wire m6_2_net_1, m6_1_net_1, m18_e_0_net_1, controlReg34, 
        N_100_mux, i4_i, \data_out[2] , \controlReg3[2] , i15_i, 
        \controlReg1[2]_net_1 , \controlReg2[2]_net_1 , N_52_0, N_50_0, 
        N_48_0, PARITY_ERR, i16_i, \controlReg1[3]_net_1 , 
        \controlReg2[3]_net_1 , N_47_0, N_45_0, N_43_0, N_44_0, 
        \data_out[3] , OVERFLOW, controlReg14, controlReg24, N_16_0, 
        i2_i, \data_out[0] , \controlReg3[0] , i13_i, 
        \controlReg1[0]_net_1 , \controlReg2[0]_net_1 , i17_i, 
        \controlReg1[4]_net_1 , \controlReg2[4]_net_1 , N_62_0, N_60_0, 
        N_58_0, N_42_0, N_40_0, N_38_0, N_39_0, \data_out[4] , 
        FRAMING_ERR, i3_i, \data_out[1] , \controlReg3[1] , i14_i, 
        \controlReg1[1]_net_1 , \controlReg2[1]_net_1 , i20_i, 
        \controlReg1[7]_net_1 , \controlReg2[7]_net_1 , N_57_0, N_55_0, 
        N_53_0, N_31_0, N_29_0, \data_out[7] , i18_i, 
        \controlReg1[5]_net_1 , \controlReg2[5]_net_1 , N_37_0, N_35_0, 
        \data_out[5] , N_32_0, \data_out[6] , N_34_0, i19_i, 
        \controlReg1[6]_net_1 , \controlReg2[6]_net_1 , N_108_mux, GND, 
        VCC;
    
    NOR2A \iPRDATA_RNO_0[6]  (.A(\data_out[6] ), .B(N_15_0), .Y(N_32_0)
        );
    NOR3B m6_1 (.A(CoreAPB3_0_APBmslave0_PENABLE), .B(
        CoreAPB3_0_APBmslave0_PADDR_0[4]), .C(
        CoreAPB3_0_APBmslave0_PADDR_0[3]), .Y(m6_1_net_1));
    MX2C \iPRDATA_RNO_1[7]  (.A(\controlReg1[7]_net_1 ), .B(
        \controlReg2[7]_net_1 ), .S(CoreAPB3_0_APBmslave0_PADDR_1_0), 
        .Y(i20_i));
    DFN1E1C0 \controlReg1[5]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[5]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg14), .Q(
        \controlReg1[5]_net_1 ));
    MX2C \iPRDATA_RNO_1[0]  (.A(\controlReg1[0]_net_1 ), .B(
        \controlReg2[0]_net_1 ), .S(CoreAPB3_0_APBmslave0_PADDR_1_0), 
        .Y(i13_i));
    NOR2B \iPRDATA_RNO_2[2]  (.A(PARITY_ERR), .B(
        CoreAPB3_0_APBmslave0_PADDR[4]), .Y(N_48_0));
    NOR2B \iPRDATA_RNO_2[1]  (.A(CoreUARTapb_0_RXRDY), .B(
        CoreAPB3_0_APBmslave0_PADDR[4]), .Y(N_53_0));
    NOR2A m15 (.A(CoreAPB3_0_APBmslave0_PENABLE), .B(N_15_0), .Y(
        N_16_0));
    NOR2A \iPRDATA_RNO_3[4]  (.A(\data_out[4] ), .B(
        CoreAPB3_0_APBmslave0_PADDR[4]), .Y(N_39_0));
    NOR2A \iPRDATA_RNO_3[3]  (.A(\data_out[3] ), .B(
        CoreAPB3_0_APBmslave0_PADDR[4]), .Y(N_44_0));
    DFN1E1C0 \controlReg1[7]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[7]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg14), .Q(
        \controlReg1[7]_net_1 ));
    DFN1E1C0 \iPRDATA[1]  (.D(N_57_0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_108_mux), .Q(
        CoreAPB3_0_APBmslave1_PRDATA[1]));
    MX2B \iPRDATA_RNO[5]  (.A(N_35_0), .B(i18_i), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[3]), .Y(N_37_0));
    NOR2B m6_2 (.A(CoreAPB3_0_APBmslave0_PADDR_1_0), .B(
        CoreAPB3_0_APBmslave0_PWRITE), .Y(m6_2_net_1));
    DFN1E1C0 \controlReg2[4]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[4]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg24), .Q(
        \controlReg2[4]_net_1 ));
    DFN1E1C0 \genblk1.controlReg3[1]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[1]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(controlReg34), .Q(\controlReg3[1] ));
    VCC VCC_i (.Y(VCC));
    DFN1E1C0 \iPRDATA[4]  (.D(N_42_0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_108_mux), .Q(
        CoreAPB3_0_APBmslave1_PRDATA[4]));
    MX2C \iPRDATA_RNO_3[0]  (.A(\data_out[0] ), .B(\controlReg3[0] ), 
        .S(CoreAPB3_0_APBmslave0_PADDR_0[4]), .Y(i2_i));
    MX2C \iPRDATA_RNO[1]  (.A(N_55_0), .B(i14_i), .S(
        CoreAPB3_0_APBmslave0_PADDR[3]), .Y(N_57_0));
    MX2B \iPRDATA_RNO[4]  (.A(N_40_0), .B(i17_i), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[3]), .Y(N_42_0));
    DFN1E1C0 \iPRDATA[3]  (.D(N_47_0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_108_mux), .Q(
        CoreAPB3_0_APBmslave1_PRDATA[3]));
    DFN1E1C0 \controlReg2[6]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[6]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg24), .Q(
        \controlReg2[6]_net_1 ));
    DFN1E1C0 \controlReg1[3]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[3]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg14), .Q(
        \controlReg1[3]_net_1 ));
    MX2C \iPRDATA_RNO_1[2]  (.A(\controlReg1[2]_net_1 ), .B(
        \controlReg2[2]_net_1 ), .S(CoreAPB3_0_APBmslave0_PADDR_1_0), 
        .Y(i15_i));
    DFN1E1C0 \controlReg1[6]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[6]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg14), .Q(
        \controlReg1[6]_net_1 ));
    DFN1E1C0 \controlReg2[3]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[3]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg24), .Q(
        \controlReg2[3]_net_1 ));
    DFN1E1C0 \controlReg1[2]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[2]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg14), .Q(
        \controlReg1[2]_net_1 ));
    MX2C \iPRDATA_RNO_3[2]  (.A(\data_out[2] ), .B(\controlReg3[2] ), 
        .S(CoreAPB3_0_APBmslave0_PADDR_0[4]), .Y(i4_i));
    MX2 \iPRDATA_RNO_0[4]  (.A(N_38_0), .B(N_39_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_40_0));
    DFN1E1C0 \controlReg1[4]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[4]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg14), .Q(
        \controlReg1[4]_net_1 ));
    DFN1E1C0 \iPRDATA[5]  (.D(N_37_0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_108_mux), .Q(
        CoreAPB3_0_APBmslave1_PRDATA[5]));
    DFN1E1C0 \iPRDATA[7]  (.D(N_31_0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_108_mux), .Q(
        CoreAPB3_0_APBmslave1_PRDATA[7]));
    DFN1E1C0 \controlReg2[1]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[1]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg24), .Q(
        \controlReg2[1]_net_1 ));
    MX2C \iPRDATA_RNO[2]  (.A(N_50_0), .B(i15_i), .S(
        CoreAPB3_0_APBmslave0_PADDR[3]), .Y(N_52_0));
    MX2C \iPRDATA_RNO[0]  (.A(N_60_0), .B(i13_i), .S(
        CoreAPB3_0_APBmslave0_PADDR[3]), .Y(N_62_0));
    NOR3C m18 (.A(CoreAPB3_0_APBmslave1_PSELx), .B(m18_e_0_net_1), .C(
        N_16_0), .Y(controlReg24));
    MX2 \iPRDATA_RNO_0[3]  (.A(N_43_0), .B(N_44_0), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_45_0));
    MX2C \iPRDATA_RNO_3[1]  (.A(\data_out[1] ), .B(\controlReg3[1] ), 
        .S(CoreAPB3_0_APBmslave0_PADDR_0[4]), .Y(i3_i));
    DFN1E1C0 \controlReg2[7]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[7]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg24), .Q(
        \controlReg2[7]_net_1 ));
    MX2A \iPRDATA_RNO_0[1]  (.A(N_53_0), .B(i3_i), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_55_0));
    NOR2B m18_e_0 (.A(CoreAPB3_0_APBmslave0_PADDR[3]), .B(
        CoreAPB3_0_APBmslave0_PWRITE), .Y(m18_e_0_net_1));
    NOR3A m20 (.A(CoreAPB3_0_APBmslave0_PENABLE), .B(
        CoreAPB3_0_APBmslave0_PADDR_0[4]), .C(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_100_mux));
    DFN1E1C0 \iPRDATA[2]  (.D(N_52_0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_108_mux), .Q(
        CoreAPB3_0_APBmslave1_PRDATA[2]));
    GND GND_i (.Y(GND));
    DFN1E1C0 \genblk1.controlReg3[0]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[0]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(controlReg34), .Q(\controlReg3[0] ));
    NOR3C m23 (.A(CoreAPB3_0_APBmslave1_PSELx), .B(m18_e_0_net_1), .C(
        N_100_mux), .Y(controlReg14));
    DFN1E1C0 \controlReg2[5]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[5]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg24), .Q(
        \controlReg2[5]_net_1 ));
    DFN1E1C0 \controlReg2[2]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[2]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg24), .Q(
        \controlReg2[2]_net_1 ));
    MX2C \iPRDATA_RNO_1[5]  (.A(\controlReg1[5]_net_1 ), .B(
        \controlReg2[5]_net_1 ), .S(CoreAPB3_0_APBmslave0_PADDR_1_0), 
        .Y(i18_i));
    NOR3C m6 (.A(CoreAPB3_0_APBmslave1_PSELx), .B(m6_1_net_1), .C(
        m6_2_net_1), .Y(controlReg34));
    NOR2A \iPRDATA_RNO_0[7]  (.A(\data_out[7] ), .B(N_15_0), .Y(N_29_0)
        );
    DFN1E1C0 \iPRDATA[6]  (.D(N_34_0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_108_mux), .Q(
        CoreAPB3_0_APBmslave1_PRDATA[6]));
    MX2C \iPRDATA_RNO_1[3]  (.A(\controlReg1[3]_net_1 ), .B(
        \controlReg2[3]_net_1 ), .S(CoreAPB3_0_APBmslave0_PADDR_1_0), 
        .Y(i16_i));
    DFN1E1C0 \iPRDATA[0]  (.D(N_62_0), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(N_108_mux), .Q(
        CoreAPB3_0_APBmslave1_PRDATA[0]));
    top_m1_CoreUARTapb_0_COREUART_0s_0s_0s_15s_1s_0s uUART (
        .CoreAPB3_0_APBmslave0_PADDR_0({
        CoreAPB3_0_APBmslave0_PADDR_0[4], 
        CoreAPB3_0_APBmslave0_PADDR_0[3]}), .data_out({\data_out[7] , 
        \data_out[6] , \data_out[5] , \data_out[4] , \data_out[3] , 
        \data_out[2] , \data_out[1] , \data_out[0] }), 
        .CoreAPB3_0_APBmslave0_PWDATA_0({
        CoreAPB3_0_APBmslave0_PWDATA_0[7], 
        CoreAPB3_0_APBmslave0_PWDATA_0[6], 
        CoreAPB3_0_APBmslave0_PWDATA_0[5], 
        CoreAPB3_0_APBmslave0_PWDATA_0[4], 
        CoreAPB3_0_APBmslave0_PWDATA_0[3], 
        CoreAPB3_0_APBmslave0_PWDATA_0[2], 
        CoreAPB3_0_APBmslave0_PWDATA_0[1], 
        CoreAPB3_0_APBmslave0_PWDATA_0[0]}), 
        .CoreAPB3_0_APBmslave0_PADDR_0_d0(
        CoreAPB3_0_APBmslave0_PADDR[3]), .N_108_mux(N_108_mux), 
        .CoreAPB3_0_APBmslave0_PENABLE(CoreAPB3_0_APBmslave0_PENABLE), 
        .PARITY_ERR(PARITY_ERR), .N_15_0(N_15_0), .FRAMING_ERR(
        FRAMING_ERR), .OVERFLOW(OVERFLOW), .RX_c(RX_c), 
        .CoreUARTapb_0_TXRDY(CoreUARTapb_0_TXRDY), .TX_c(TX_c), 
        .COREABC_0_PRESETN(COREABC_0_PRESETN), .GLA(GLA), 
        .CoreUARTapb_0_RXRDY(CoreUARTapb_0_RXRDY), .N_16_0(N_16_0), 
        .N_100_mux(N_100_mux), .CoreAPB3_0_APBmslave1_PSELx(
        CoreAPB3_0_APBmslave1_PSELx), .CoreAPB3_0_APBmslave0_PWRITE(
        CoreAPB3_0_APBmslave0_PWRITE));
    NOR2B \iPRDATA_RNO_2[3]  (.A(OVERFLOW), .B(
        CoreAPB3_0_APBmslave0_PADDR[4]), .Y(N_43_0));
    MX2A \iPRDATA_RNO_0[2]  (.A(N_48_0), .B(i4_i), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[2]), .Y(N_50_0));
    NOR2A \iPRDATA_RNO_0[5]  (.A(\data_out[5] ), .B(N_15_0), .Y(N_35_0)
        );
    MX2C \iPRDATA_RNO_1[6]  (.A(\controlReg1[6]_net_1 ), .B(
        \controlReg2[6]_net_1 ), .S(CoreAPB3_0_APBmslave0_PADDR_1_0), 
        .Y(i19_i));
    DFN1E1C0 \genblk1.controlReg3[2]  (.D(
        CoreAPB3_0_APBmslave0_PWDATA_0[2]), .CLK(GLA), .CLR(
        COREABC_0_PRESETN), .E(controlReg34), .Q(\controlReg3[2] ));
    MX2C \iPRDATA_RNO_1[1]  (.A(\controlReg1[1]_net_1 ), .B(
        \controlReg2[1]_net_1 ), .S(CoreAPB3_0_APBmslave0_PADDR_1_0), 
        .Y(i14_i));
    NOR2B \iPRDATA_RNO_2[0]  (.A(CoreUARTapb_0_TXRDY), .B(
        CoreAPB3_0_APBmslave0_PADDR[4]), .Y(N_58_0));
    DFN1E1C0 \controlReg2[0]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[0]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg24), .Q(
        \controlReg2[0]_net_1 ));
    MX2B \iPRDATA_RNO[7]  (.A(N_29_0), .B(i20_i), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[3]), .Y(N_31_0));
    NOR2B \iPRDATA_RNO_2[4]  (.A(FRAMING_ERR), .B(
        CoreAPB3_0_APBmslave0_PADDR[4]), .Y(N_38_0));
    DFN1E1C0 \controlReg1[1]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[1]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg14), .Q(
        \controlReg1[1]_net_1 ));
    MX2A \iPRDATA_RNO_0[0]  (.A(N_58_0), .B(i2_i), .S(
        CoreAPB3_0_APBmslave0_PADDR_1_0), .Y(N_60_0));
    MX2C \iPRDATA_RNO_1[4]  (.A(\controlReg1[4]_net_1 ), .B(
        \controlReg2[4]_net_1 ), .S(CoreAPB3_0_APBmslave0_PADDR_1_0), 
        .Y(i17_i));
    MX2B \iPRDATA_RNO[3]  (.A(N_45_0), .B(i16_i), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[3]), .Y(N_47_0));
    OR2A m14 (.A(CoreAPB3_0_APBmslave0_PADDR_1_0), .B(
        CoreAPB3_0_APBmslave0_PADDR[4]), .Y(N_15_0));
    DFN1E1C0 \controlReg1[0]  (.D(CoreAPB3_0_APBmslave0_PWDATA_0[0]), 
        .CLK(GLA), .CLR(COREABC_0_PRESETN), .E(controlReg14), .Q(
        \controlReg1[0]_net_1 ));
    MX2B \iPRDATA_RNO[6]  (.A(N_32_0), .B(i19_i), .S(
        CoreAPB3_0_APBmslave0_PADDR_0[3]), .Y(N_34_0));
    
endmodule


module top_m1_COREABC_0_COREABC_Z1(
       PCLK,
       NSYSRESET,
       PRESETN,
       PENABLE_M,
       PWRITE_M,
       PSEL_M,
       PADDR_M,
       PWDATA_M,
       PRDATA_M,
       PREADY_M,
       PSLVERR_M,
       IO_IN,
       IO_OUT,
       FAULT_DET,
       DB_DETECT,
       SB_CORRECT,
       DB_DETECT_IRAM,
       SB_CORRECT_IRAM,
       INTREQ,
       INTACT,
       INITDATVAL,
       INITDONE,
       INITADDR,
       INITDATA,
       PSEL_S,
       PENABLE_S,
       PWRITE_S,
       PADDR_S,
       PWDATA_S,
       PRDATA_S,
       PSLVERR_S,
       PREADY_S
    );
input  PCLK;
input  NSYSRESET;
output PRESETN;
output PENABLE_M;
output PWRITE_M;
output PSEL_M;
output [19:0] PADDR_M;
output [7:0] PWDATA_M;
input  [7:0] PRDATA_M;
input  PREADY_M;
input  PSLVERR_M;
input  [4:0] IO_IN;
output [0:0] IO_OUT;
output FAULT_DET;
output DB_DETECT;
output SB_CORRECT;
output DB_DETECT_IRAM;
output SB_CORRECT_IRAM;
input  INTREQ;
output INTACT;
input  INITDATVAL;
input  INITDONE;
input  [10:0] INITADDR;
input  [8:0] INITDATA;
input  PSEL_S;
input  PENABLE_S;
input  PWRITE_S;
input  [7:0] PADDR_S;
input  [7:0] PWDATA_S;
output [7:0] PRDATA_S;
output PSLVERR_S;
output PREADY_S;

    wire GND, \FSM_WITH_ONEHOT.SMADDR[0]_net_1 , 
        \FSM_WITH_ONEHOT.SMADDR[1]_net_1 , 
        \FSM_WITH_ONEHOT.SMADDR[2]_net_1 , 
        \FSM_WITH_ONEHOT.SMADDR[3]_net_1 , 
        \FSM_WITH_ONEHOT.SMADDR[4]_net_1 , 
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 , 
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 , \UROM.INSTR_CMD[0]_net_1 , 
        \UROM.INSTR_CMD[2]_net_1 , \UROM.INSTR_CMD[1]_net_1 , 
        \FSM_WITH_ONEHOT.ZREGISTER[0]_net_1 , 
        \FSM_WITH_ONEHOT.ZREGISTER[1]_net_1 , 
        \FSM_WITH_ONEHOT.ZREGISTER[2]_net_1 , 
        \FSM_WITH_ONEHOT.ZREGISTER[3]_net_1 , 
        \FSM_WITH_ONEHOT.ZREGISTER[4]_net_1 , 
        \FSM_WITH_ONEHOT.ICYCLE[0]_net_1 , 
        \FSM_WITH_ONEHOT.ICYCLE[1]_net_1 , 
        \FSM_WITH_ONEHOT.ICYCLE[2]_net_1 , 
        \FSM_WITH_ONEHOT.ICYCLE[3]_net_1 , \UROM.INSTR_SCMD[0]_net_1 , 
        \UROM.INSTR_SCMD[1]_net_1 , \genblk2.RSTSYNC1_net_1 , 
        \UROM.INSTR_DATA[0]_net_1 , \UROM.INSTR_DATA[1]_net_1 , 
        \UROM.INSTR_DATA[2]_net_1 , \UROM.INSTR_DATA[3]_net_1 , 
        \UROM.INSTR_DATA[4]_net_1 , \UROM.INSTR_DATA[5]_net_1 , 
        \UROM.INSTR_DATA[6]_net_1 , \UROM.INSTR_DATA[7]_net_1 , 
        \ACCUMULATOR[0]_net_1 , \ACCUMULATOR[1]_net_1 , 
        \ACCUMULATOR[2]_net_1 , \ACCUMULATOR[3]_net_1 , 
        \ACCUMULATOR[4]_net_1 , \ACCUMULATOR[5]_net_1 , 
        \ACCUMULATOR[6]_net_1 , \ACCUMULATOR[7]_net_1 , 
        STD_ACCUM_ZERO_net_1, STD_ACCUM_NEG_net_1, 
        \FSM_WITH_ONEHOT.ICYCLE49 , \FSM_WITH_ONEHOT.ICYCLE52 , 
        \FSM_WITH_ONEHOT.STBACCUM_net_1 , 
        \FSM_WITH_ONEHOT.DOJMP_net_1 , ICYCLE_1_sqmuxa, 
        \FSM_WITH_ONEHOT.STBACCUM_4 , \FSM_WITH_ONEHOT.STBFLAG_5 , 
        \FSM_WITH_ONEHOT.STBFLAG_net_1 , \ICYCLE_5_i[3] , 
        \ICYCLE_5[2] , \INSTRUCTION[4] , \INSTRUCTION[6] , 
        \INSTRUCTION[7] , \INSTRUCTION[10] , \INSTRUCTION[11] , 
        \INSTRUCTION[12] , \INSTRUCTION[13] , \INSTRUCTION[14] , 
        \INSTRUCTION[15] , \INSTRUCTION[26] , \INSTRUCTION[27] , 
        \INSTRUCTION[29] , \INSTRUCTION[30] , \INSTRUCTION[31] , 
        \INSTRUCTION[32] , \INSTRUCTION[33] , m268_0, 
        \INSTRUCTION[16] , \INSTRUCTION[28] , N_812_mux, N_27_0, N_59, 
        N_77, \un1_ACCUMULATOR.i10_mux , \xhdl_31.ALUOUT_3_m[2] , 
        ALUOUT_1_sqmuxa, \un1_ACCUMULATOR_m[2] , \ACCUM_NEXT[2] , 
        \xhdl_31.ALUOUT_5[2] , \PRDATA_M_m[2] , \IO_IN_m[2] , 
        \xhdl_31.ALUOUT_4_m[2] , ALUOUT_3_sqmuxa, ALUOUT_2_sqmuxa, 
        un1_ACCUM_NEXT9, \xhdl_31.ALUOUT_3_m[6] , 
        \un1_ACCUMULATOR_m[6] , \ACCUM_NEXT[6] , \PRDATA_M_m[6] , 
        \ACCUM_NEXT[3] , \ACCUM_NEXT[5] , \ACCUM_NEXT[4] , 
        \xhdl_31.ALUOUT_5_m[6] , \xhdl_31.ALUOUT_4_m[6] , ACCUMULATOR4, 
        \ACCUM_NEXT[1] , \xhdl_31.ALUOUT_3_m[5] , 
        \un1_ACCUMULATOR_m[5] , \PRDATA_M_m[5] , \FSM_WITH_ONEHOT.b8 , 
        \xhdl_31.ALUOUT_5_m[5] , \xhdl_31.ALUOUT_4_m[5] , 
        \un1_ACCUMULATOR.N_38 , \un1_ACCUMULATOR.i8_mux , \IO_IN_m[0] , 
        \xhdl_31.ALUOUT_3_m_1[1] , \xhdl_31.ALUOUT_3_m[3] , 
        \xhdl_31.ALUOUT_3_m[4] , \un1_ACCUMULATOR_m[1] , 
        \un1_ACCUMULATOR_m[3] , \un1_ACCUMULATOR_m[4] , 
        \xhdl_31.ALUOUT_5[3] , \xhdl_31.ALUOUT_5[4] , \PRDATA_M_m[4] , 
        \IO_IN_m[4] , \xhdl_31.ALUOUT_4_m[4] , \PRDATA_M_m[3] , 
        \IO_IN_m[3] , \xhdl_31.ALUOUT_4_m[3] , \PRDATA_M_m[1] , 
        \IO_IN_m[1] , \xhdl_31.ALUOUT_5_m[1] , \xhdl_31.ALUOUT_4_m[1] , 
        \un1_ACCUMULATOR.N_37 , \un1_ACCUMULATOR.i6_mux , 
        \un1_ACCUMULATOR.i4_mux , \un1_ACCUMULATOR.i2_mux , 
        \un1_ACCUMULATOR.N_2_i , USE_ACC, USE_ACC_1_sqmuxa_1, 
        \un1_PWDATA_M1[4] , \un1_PWDATA_M_1.i6_mux , 
        \un1_FSM_WITH_ONEHOT.ZREGISTER_0[4] , \un1_PWDATA_M0[4] , 
        \un1_PWDATA_M_0.i6_mux , \FSM_WITH_ONEHOT.ICYCLE50 , 
        \xhdl_41.xhdl_40_l1.un5_flagvalue , 
        \xhdl_41.xhdl_40_l4.un17_flagvalue , 
        \un1_FSM_WITH_ONEHOT.ZREGISTER_0[1] , 
        \un1_FSM_WITH_ONEHOT.ZREGISTER_0[2] , 
        \un1_FSM_WITH_ONEHOT.ZREGISTER_0[3] , \xhdl_41.flagvalue , 
        \xhdl_41.xhdl_40_l3.un13_flagvalue , 
        \xhdl_41.xhdl_40_l6.un25_flagvalue , \un1_PWDATA_M_0.i4_mux , 
        \un1_PWDATA_M_0.i2_mux , \un1_PWDATA_M_0.N_2_i , 
        \un1_PWDATA_M[4] , \un1_PWDATA_M[1] , \un1_PWDATA_M_1.i4_mux , 
        \un1_PWDATA_M_1.i2_mux , \un1_PWDATA_M_1.N_2_i , 
        un1_ICYCLE50_2, \un1_ACCUMULATOR[7] , \xhdl_31.ALUOUT_3_m[7] , 
        \ACCUM_NEXT[7] , \PRDATA_M_m[7] , \ACCUM_NEXT[0] , 
        \to_logic_2.tmp_4[0] , \xhdl_31.ALUOUT_5_m[7] , 
        \xhdl_31.ALUOUT_4_m[7] , \xhdl_31.ALUOUT_3_m[0] , 
        \un1_ACCUMULATOR_m[0] , \xhdl_31.ALUOUT_5[0] , \PRDATA_M_m[0] , 
        \xhdl_31.ALUOUT_4_m[0] , USE_ACC17, \un1_PWDATA_M0[0] , 
        \un1_PWDATA_M[3] , \un1_PWDATA_M[2] , \un1_PWDATA_M[0] , 
        \un1_PWDATA_M1[0] , N_263, N_56_0, \FSM_WITH_ONEHOT.SMADDRe , 
        N_52_0, N_46, N_40, N_35_0, N_30_1, N_259, N_265, N_5_1, N_3_0, 
        N_6_1, N_4_1, N_28_1, N_294, N_33_0, N_36_0, N_38_0, 
        N_283_mux_0, N_49_i, N_48_i, N_50_0, N_54_0, N_62_0, N_60_0, 
        N_61_0, N_64_0, N_63_0, N_65, N_284_mux, N_67_0, N_66_0, 
        N_68_0, N_112_0, N_141_0, N_139_0, N_140, N_143_0, N_142, 
        N_150_0, N_149_0, N_19_1, N_152_0, N_151_0, N_47_i, N_153_0, 
        N_154, N_115_0, N_155, N_156, N_157_0, N_289_mux, N_186_0, 
        N_187, N_188_0, N_189_0, N_190_0, N_191_0, N_291_mux, N_251_i, 
        N_252, i6_mux_1, i6_mux_2, N_283_0, N_57_0, N_289_0, N_294_0, 
        \FSM_WITH_ONEHOT.SMADDRe_mux , N_263_1, 
        \FSM_WITH_ONEHOT.PSELI11 , \FSM_WITH_ONEHOT.ICYCLE49_2 , 
        \ICYCLE52.ICYCLE52 , un1_ICYCLE50_1, DOJMP_0_sqmuxa, 
        \un1_FSM_WITH_ONEHOT.ICYCLE_2 , N_206, i6_mux, N_20_1, 
        N_293_mux, N_229_0, N_288_0, N_292_mux, N_78_0, N_290_mux, 
        N_161_0, N_288_mux_0, N_287_0, N_286_mux_0, N_2, N_286, 
        N_285_mux_0, N_282_0, i6_mux_0, N_16_1, i3_mux_1_0, N_165_0, 
        i4_mux_0, N_82_0, N_179_0, i2_mux_0, N_276, N_279_0, N_278_0, 
        N_222_0, N_277, N_133_0, N_272_0, N_275, N_273, N_274_0, 
        N_104_0, N_74_0, N_271_0, N_270_0, N_774, N_268, N_261, N_773, 
        N_772, N_262, N_771, N_260, N_103_0, N_220_0, N_14_1, N_101, 
        N_254, N_257, N_256, N_255_0, N_242, N_249, N_253_0, N_250, 
        N_247, N_248_0, N_12_1, N_217_0, N_241_0, N_245, N_244, 
        N_243_0, N_134_0, N_84_0, N_18_1, N_235_0, N_240, N_236_0, 
        N_89, N_233_0, N_234_0, N_166_0, N_227_0, N_228_0, N_223, 
        N_226_0, N_224_0, N_225_0, N_219_0, N_221_0, N_218_0, N_213_0, 
        N_211_0, N_212_0, N_132_0, N_209, N_210, N_126_0, N_204_0, 
        N_205_0, N_203_0, N_200_0, N_201_0, N_197_0, N_199_0, N_198, 
        N_196_0, N_195_0, N_182_0, N_177_0, N_174, N_176_0, N_175_0, 
        N_173_0, N_169_0, N_162, N_168_0, N_164, N_167_0, N_10_1, 
        N_163_0, N_145_0, N_138_0, N_144_0, N_131_0, N_136_0, N_135_0, 
        N_124_0, N_130_0, N_127, N_129_0, N_128, N_125_0, N_123_0, 
        N_122_0, N_118, N_120_0, N_119, N_70_0, N_113_0, N_117, 
        N_114_0, N_116_0, N_107_0, N_110_0, N_109_0, N_108_0, N_100_0, 
        N_106, N_102_0, N_105_0, N_99_0, N_88, N_92_0, N_91_0, N_90_0, 
        N_86_0, N_87, N_83_i, N_85_0, N_77_0, N_80_0, N_79_0, N_72_0, 
        N_76_0, N_75_0, N_73_0, N_71_0, N_11_1, N_15_1, 
        \un1_PWDATA_M_0.N_14_i , \un1_PWDATA_M_1.N_14_i , 
        \un1_PWDATA_M_0.N_12_i , \un1_PWDATA_M_0.N_10_i , 
        \un1_PWDATA_M_1.N_12_i , \un1_PWDATA_M_1.N_10_i , 
        \un1_ACCUMULATOR.STBACCAPB_0 , 
        \un1_ACCUMULATOR.USE_ACC_1_sqmuxa_0 , 
        \un1_ACCUMULATOR.USE_ACC_1_sqmuxa_1 , 
        \un1_ACCUMULATOR.xhdl_41.xhdl_40_l3.un13_flagvalue_1 , 
        \un1_ACCUMULATOR.xhdl_41.xhdl_40_l3.un13_flagvalue_2 , 
        \un1_ACCUMULATOR.ICYCLE_5_0_a2_1[2] , 
        \un1_ACCUMULATOR.ICYCLE_5_0_a2_2[2] , 
        \un1_ACCUMULATOR.FSM_WITH_ONEHOT.ICYCLE52_0 , 
        \un1_PWDATA_M_1.FSM_WITH_ONEHOT.ICYCLE50_0 , 
        \un1_ACCUMULATOR.ICYCLE_1_sqmuxa_0 , 
        \un1_ACCUMULATOR.ICYCLE_1_sqmuxa_1 , 
        \un1_ACCUMULATOR.ALUOUT_3_sqmuxa_0 , 
        \un1_PWDATA_M_1.xhdl_41.flagvalue_0 , 
        \un1_PWDATA_M_1.xhdl_41.flagvalue_2 , 
        \un1_PWDATA_M_1.xhdl_41.flagvalue_3 , 
        \un1_ACCUMULATOR.ICYCLE_5_0_a3_0[2] , 
        \un1_ACCUMULATOR.SMADDR_1_sqmuxa_0 , 
        \un1_ACCUMULATOR.DOJMP_0_sqmuxa_1 , \un1_ACCUMULATOR.N_34 , 
        \un1_ACCUMULATOR.un1_FSM_WITH_ONEHOT.ICYCLE_2_1 , 
        \un1_ACCUMULATOR.N_35 , \un1_ACCUMULATOR.N_36 , 
        \un1_ACCUMULATOR.m18_0 , \un1_ACCUMULATOR.ACCUM_NEXT_iv_0[3] , 
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_2[3] , 
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_0[1] , 
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_2[1] , 
        \un1_PWDATA_M_1.ACCUM_NEXT_iv_0[2] , 
        \un1_PWDATA_M_1.ACCUM_NEXT_iv_2[2] , 
        \un1_ACCUMULATOR.ACCUM_NEXT_0_iv_1[5] , 
        \un1_ACCUMULATOR.ACCUM_NEXT_0_iv_1[6] , 
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_0[4] , 
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_2[4] , 
        \un1_ACCUMULATOR.ACCUM_NEXT_0_iv_1[7] , 
        \un1_ACCUMULATOR.ACCUM_NEXT_0_iv_2[7] , 
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_1[0] , 
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_2[0] , 
        \un1_ACCUMULATOR.to_logic_2.tmp_4_1[0] , 
        \un1_ACCUMULATOR.to_logic_2.tmp_4_2[0] , 
        \un1_ACCUMULATOR.to_logic_2.tmp_4_3[0] , 
        \un1_ACCUMULATOR.to_logic_2.tmp_4_4[0] , 
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 , 
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 , 
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 , 
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 , 
        \FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 , 
        \FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 , 
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 , 
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 , 
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 , 
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 , 
        \genblk2.RSTSYNC2_0_net_1 ;
    assign PADDR_M[19] = GND;
    assign PADDR_M[18] = GND;
    assign PADDR_M[17] = GND;
    assign PADDR_M[16] = GND;
    assign PADDR_M[15] = GND;
    assign PADDR_M[14] = GND;
    assign PADDR_M[13] = GND;
    assign PADDR_M[12] = GND;
    assign PADDR_M[11] = GND;
    assign PADDR_M[10] = GND;
    assign PADDR_M[7] = GND;
    assign FAULT_DET = GND;
    assign DB_DETECT = GND;
    assign SB_CORRECT = GND;
    assign DB_DETECT_IRAM = GND;
    assign SB_CORRECT_IRAM = GND;
    assign INTACT = GND;
    assign PRDATA_S[7] = GND;
    assign PRDATA_S[6] = GND;
    assign PRDATA_S[5] = GND;
    assign PRDATA_S[4] = GND;
    assign PRDATA_S[3] = GND;
    assign PRDATA_S[2] = GND;
    assign PRDATA_S[1] = GND;
    assign PRDATA_S[0] = GND;
    assign PSLVERR_S = GND;
    
    OA1 \un1_ACCUMULATOR_xhdl_31.ALUOUT_4_m[4]  (.A(
        \ACCUMULATOR[4]_net_1 ), .B(\UROM.INSTR_DATA[4]_net_1 ), .C(
        ALUOUT_2_sqmuxa), .Y(\xhdl_31.ALUOUT_4_m[4] ));
    MX2 un1_ACCUMULATOR_m159_0 (.A(N_157_0), .B(N_289_mux), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(\INSTRUCTION[14] ));
    NOR2B un1_ACCUMULATOR_m158_0 (.A(N_289_0), .B(N_4_1), .Y(N_289_mux)
        );
    NOR3A un1_ACCUMULATOR_m56_0 (.A(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .Y(N_57_0));
    NOR3C \un1_ACCUMULATOR_IO_IN_m[0]  (.A(\UROM.INSTR_CMD[1]_net_1 ), 
        .B(\UROM.INSTR_CMD[0]_net_1 ), .C(IO_IN[0]), .Y(\IO_IN_m[0] ));
    MX2 \un1_ACCUMULATOR_PWDATA_M[6]  (.A(\UROM.INSTR_DATA[6]_net_1 ), 
        .B(\ACCUMULATOR[6]_net_1 ), .S(USE_ACC), .Y(PWDATA_M[6]));
    NOR2 \un1_ACCUMULATOR_ICYCLE_5_0_a3_0[2]  (.A(
        \FSM_WITH_ONEHOT.ICYCLE[3]_net_1 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE[0]_net_1 ), .Y(
        \un1_ACCUMULATOR.ICYCLE_5_0_a3_0[2] ));
    MX2 un1_ACCUMULATOR_m87_0 (.A(N_86_0), .B(N_87), .S(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_88));
    MX2 un1_ACCUMULATOR_m239 (.A(N_236_0), .B(i2_mux_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_240));
    NOR2A un1_ACCUMULATOR_m79_0 (.A(N_79_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_80_0));
    OR3 \un1_ACCUMULATOR_ACCUM_NEXT_iv_2[1]  (.A(
        \xhdl_31.ALUOUT_4_m[1] ), .B(\xhdl_31.ALUOUT_5_m[1] ), .C(
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_0[1] ), .Y(
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_2[1] ));
    XA1A \un1_ACCUMULATOR_un1_ACCUMULATOR_m[3]  (.A(
        \un1_ACCUMULATOR.i4_mux ), .B(\un1_ACCUMULATOR.N_36 ), .C(
        un1_ACCUM_NEXT9), .Y(\un1_ACCUMULATOR_m[3] ));
    MX2 un1_ACCUMULATOR_m247_0 (.A(N_103_0), .B(N_12_1), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_248_0));
    MX2A un1_ACCUMULATOR_m233_0 (.A(N_61_0), .B(N_103_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_234_0));
    NOR2 un1_ACCUMULATOR_m132_0 (.A(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[2]_net_1 ), .Y(N_133_0));
    AO18 un1_PWDATA_M_0_m17 (.A(\UROM.INSTR_DATA[3]_net_1 ), .B(
        \un1_PWDATA_M_0.i4_mux ), .C(
        \un1_FSM_WITH_ONEHOT.ZREGISTER_0[3] ), .Y(
        \un1_PWDATA_M_0.i6_mux ));
    NOR2A un1_ACCUMULATOR_m267 (.A(N_286_mux_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_268));
    NOR2B un1_ACCUMULATOR_m146_0 (.A(N_288_0), .B(N_66_0), .Y(
        N_288_mux_0));
    MX2A un1_ACCUMULATOR_m129_0 (.A(N_127), .B(N_129_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(N_130_0));
    MX2 un1_ACCUMULATOR_m128_0 (.A(N_3_0), .B(N_128), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_129_0));
    MX2A un1_ACCUMULATOR_m7 (.A(\ACCUMULATOR[2]_net_1 ), .B(
        \un1_ACCUMULATOR.i2_mux ), .S(\un1_ACCUMULATOR.N_35 ), .Y(
        \un1_ACCUMULATOR.i4_mux ));
    MX2A un1_ACCUMULATOR_m199_0 (.A(N_197_0), .B(N_199_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(N_200_0));
    MX2 un1_ACCUMULATOR_m198_0 (.A(N_198), .B(N_4_1), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_199_0));
    DFN1E1P0 \FSM_WITH_ONEHOT.SMADDR_1[2]  (.D(N_35_0), .CLK(PCLK), 
        .PRE(\genblk2.RSTSYNC2_0_net_1 ), .E(\FSM_WITH_ONEHOT.SMADDRe )
        , .Q(\FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ));
    DFN1 \UROM.INSTR_ADDR[5]  (.D(\INSTRUCTION[15] ), .CLK(PCLK), .Q(
        PADDR_M[5]));
    NOR2B un1_ACCUMULATOR_m98_0 (.A(N_10_1), .B(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_99_0));
    DFN1 \UROM.INSTR_SLOT[0]  (.D(\INSTRUCTION[6] ), .CLK(PCLK), .Q(
        PADDR_M[8]));
    NOR2A un1_ACCUMULATOR_m158_e (.A(\FSM_WITH_ONEHOT.SMADDR[3]_net_1 )
        , .B(\FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_289_0));
    NOR2A un1_ACCUMULATOR_m72_0 (.A(\FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[2]_net_1 ), .Y(N_73_0));
    XOR2 un1_ACCUMULATOR_un1_ICYCLE50_1 (.A(
        \FSM_WITH_ONEHOT.ICYCLE[1]_net_1 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE[3]_net_1 ), .Y(un1_ICYCLE50_1));
    MX2 \un1_ACCUMULATOR_PWDATA_M[1]  (.A(\UROM.INSTR_DATA[1]_net_1 ), 
        .B(\ACCUMULATOR[1]_net_1 ), .S(USE_ACC), .Y(PWDATA_M[1]));
    AOI1 un1_ACCUMULATOR_m241 (.A(\FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .Y(N_242));
    XA1A \un1_PWDATA_M_1_un1_ACCUMULATOR_m[2]  (.A(
        \un1_ACCUMULATOR.i2_mux ), .B(\un1_ACCUMULATOR.N_35 ), .C(
        un1_ACCUM_NEXT9), .Y(\un1_ACCUMULATOR_m[2] ));
    MX2 un1_ACCUMULATOR_m259 (.A(N_103_0), .B(N_220_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_260));
    DFN1E1P0 \FSM_WITH_ONEHOT.SMADDR_0[1]  (.D(N_30_1), .CLK(PCLK), 
        .PRE(\genblk2.RSTSYNC2_0_net_1 ), .E(\FSM_WITH_ONEHOT.SMADDRe )
        , .Q(\FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ));
    AO1 \un1_PWDATA_M_1_xhdl_41.flagvalue_2  (.A(STD_ACCUM_NEG_net_1), 
        .B(\UROM.INSTR_DATA[2]_net_1 ), .C(
        \xhdl_41.xhdl_40_l1.un5_flagvalue ), .Y(
        \un1_PWDATA_M_1.xhdl_41.flagvalue_2 ));
    DFN1 \UROM.INSTR_DATA[5]  (.D(\INSTRUCTION[31] ), .CLK(PCLK), .Q(
        \UROM.INSTR_DATA[5]_net_1 ));
    NOR3B \un1_ACCUMULATOR_PRDATA_M_m[0]  (.A(
        \UROM.INSTR_CMD[1]_net_1 ), .B(PRDATA_M[0]), .C(
        \UROM.INSTR_CMD[0]_net_1 ), .Y(\PRDATA_M_m[0] ));
    MX2A un1_ACCUMULATOR_m156_0 (.A(N_153_0), .B(N_156), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(N_157_0));
    NOR3A un1_ACCUMULATOR_ALUOUT_2_sqmuxa (.A(
        \UROM.INSTR_SCMD[1]_net_1 ), .B(\UROM.INSTR_CMD[1]_net_1 ), .C(
        \UROM.INSTR_SCMD[0]_net_1 ), .Y(ALUOUT_2_sqmuxa));
    DFN1E1C0 \ACCUMULATOR[7]  (.D(\ACCUM_NEXT[7] ), .CLK(PCLK), .CLR(
        \genblk2.RSTSYNC2_0_net_1 ), .E(ACCUMULATOR4), .Q(
        \ACCUMULATOR[7]_net_1 ));
    XA1A \un1_ACCUMULATOR_un1_ACCUMULATOR_m[4]  (.A(
        \un1_ACCUMULATOR.i6_mux ), .B(\un1_ACCUMULATOR.N_37 ), .C(
        un1_ACCUM_NEXT9), .Y(\un1_ACCUMULATOR_m[4] ));
    XOR2 un1_ACCUMULATOR_m49_0 (.A(N_49_i), .B(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_50_0));
    MX2 un1_ACCUMULATOR_m55_0 (.A(N_54_0), .B(PADDR_M[6]), .S(N_294), 
        .Y(N_56_0));
    DFN1 \UROM.INSTR_ADDR[6]  (.D(\INSTRUCTION[16] ), .CLK(PCLK), .Q(
        PADDR_M[6]));
    XA1 \un1_ACCUMULATOR_un1_ACCUMULATOR_m[1]  (.A(
        \un1_ACCUMULATOR.N_2_i ), .B(\un1_ACCUMULATOR.N_34 ), .C(
        un1_ACCUM_NEXT9), .Y(\un1_ACCUMULATOR_m[1] ));
    OR3 \un1_PWDATA_M_1_xhdl_41.flagvalue_3  (.A(
        \xhdl_41.xhdl_40_l6.un25_flagvalue ), .B(
        \xhdl_41.xhdl_40_l4.un17_flagvalue ), .C(
        \un1_PWDATA_M_1.xhdl_41.flagvalue_0 ), .Y(
        \un1_PWDATA_M_1.xhdl_41.flagvalue_3 ));
    OR3 \un1_ACCUMULATOR_PRDATA_M_m_RNIMH8B3[1]  (.A(
        \un1_ACCUMULATOR_m[1] ), .B(
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_2[1] ), .C(\PRDATA_M_m[1] ), .Y(
        \ACCUM_NEXT[1] ));
    NOR3B \un1_PWDATA_M_1_FSM_WITH_ONEHOT.ICYCLE49  (.A(
        \FSM_WITH_ONEHOT.ICYCLE[0]_net_1 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE49_2 ), .C(
        \FSM_WITH_ONEHOT.ICYCLE[1]_net_1 ), .Y(
        \FSM_WITH_ONEHOT.ICYCLE49 ));
    NOR2A un1_ACCUMULATOR_m227_0 (.A(\FSM_WITH_ONEHOT.SMADDR[2]_net_1 )
        , .B(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), .Y(N_228_0));
    MX2 un1_ACCUMULATOR_m117_0 (.A(N_113_0), .B(N_117), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(N_118));
    OA1 \un1_ACCUMULATOR_xhdl_31.ALUOUT_4_m[6]  (.A(
        \ACCUMULATOR[6]_net_1 ), .B(\UROM.INSTR_DATA[6]_net_1 ), .C(
        ALUOUT_2_sqmuxa), .Y(\xhdl_31.ALUOUT_4_m[6] ));
    MX2 un1_ACCUMULATOR_m221_0 (.A(N_220_0), .B(N_221_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_222_0));
    NOR2B un1_ACCUMULATOR_m16_e (.A(\FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .Y(N_294_0));
    OR3 \un1_ACCUMULATOR_ACCUM_NEXT_0_iv_1[7]  (.A(
        \xhdl_31.ALUOUT_3_m[7] ), .B(\xhdl_31.ALUOUT_5_m[7] ), .C(
        \xhdl_31.ALUOUT_4_m[7] ), .Y(
        \un1_ACCUMULATOR.ACCUM_NEXT_0_iv_1[7] ));
    XA1C un1_ACCUMULATOR_m83_0 (.A(\FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), .Y(N_84_0));
    NOR2 \un1_ACCUMULATOR_ICYCLE_5_i_a3_1[3]  (.A(
        \FSM_WITH_ONEHOT.ICYCLE[2]_net_1 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE[1]_net_1 ), .Y(N_263_1));
    MX2 un1_ACCUMULATOR_m80_0 (.A(N_77_0), .B(N_80_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(\INSTRUCTION[32] ));
    MX2 un1_ACCUMULATOR_m126_0 (.A(N_125_0), .B(N_126_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_127));
    DFN1C0 \FSM_WITH_ONEHOT.PENABLEI  (.D(ICYCLE_1_sqmuxa), .CLK(PCLK), 
        .CLR(PRESETN), .Q(PENABLE_M));
    AX1 un1_ACCUMULATOR_m24_0 (.A(\FSM_WITH_ONEHOT.b8 ), .B(
        \UROM.INSTR_DATA[3]_net_1 ), .C(\ACCUMULATOR[3]_net_1 ), .Y(
        \un1_ACCUMULATOR.N_36 ));
    MX2A un1_ACCUMULATOR_m196_0 (.A(N_20_1), .B(N_196_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_197_0));
    MIN3 un1_PWDATA_M_1_m4 (.A(\un1_FSM_WITH_ONEHOT.ZREGISTER_0[1] ), 
        .B(\un1_PWDATA_M_1.N_2_i ), .C(\ACCUMULATOR[1]_net_1 ), .Y(
        \un1_PWDATA_M_1.i2_mux ));
    MX2 un1_ACCUMULATOR_m235_0 (.A(N_89), .B(N_74_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_236_0));
    MX2A un1_ACCUMULATOR_m142_0 (.A(N_36_0), .B(N_142), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_143_0));
    DFN1P0 \FSM_WITH_ONEHOT.ICYCLE[3]  (.D(\ICYCLE_5_i[3] ), .CLK(PCLK)
        , .PRE(PRESETN), .Q(\FSM_WITH_ONEHOT.ICYCLE[3]_net_1 ));
    XOR2 \un1_ACCUMULATOR_xhdl_31.ALUOUT_5[3]  (.A(
        \UROM.INSTR_DATA[3]_net_1 ), .B(\ACCUMULATOR[3]_net_1 ), .Y(
        \xhdl_31.ALUOUT_5[3] ));
    MX2C un1_ACCUMULATOR_m268_0 (.A(N_774), .B(N_268), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(m268_0));
    OA1A un1_ACCUMULATOR_SMADDR_1_sqmuxa_0 (.A(
        \UROM.INSTR_SCMD[1]_net_1 ), .B(\UROM.INSTR_CMD[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.DOJMP_net_1 ), .Y(
        \un1_ACCUMULATOR.SMADDR_1_sqmuxa_0 ));
    MX2 un1_ACCUMULATOR_m234_0 (.A(N_233_0), .B(N_234_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .Y(N_235_0));
    NOR3C \un1_ACCUMULATOR_IO_IN_m[4]  (.A(\UROM.INSTR_CMD[1]_net_1 ), 
        .B(\UROM.INSTR_CMD[0]_net_1 ), .C(IO_IN[4]), .Y(\IO_IN_m[4] ));
    OR3 \un1_ACCUMULATOR_ACCUM_NEXT_0_iv_1[6]  (.A(
        \xhdl_31.ALUOUT_3_m[6] ), .B(\xhdl_31.ALUOUT_5_m[6] ), .C(
        \xhdl_31.ALUOUT_4_m[6] ), .Y(
        \un1_ACCUMULATOR.ACCUM_NEXT_0_iv_1[6] ));
    NOR2B \un1_PWDATA_M_1_xhdl_41.xhdl_40_l6.un25_flagvalue  (.A(
        IO_IN[2]), .B(\UROM.INSTR_DATA[6]_net_1 ), .Y(
        \xhdl_41.xhdl_40_l6.un25_flagvalue ));
    XA1A \un1_ACCUMULATOR_un1_ACCUMULATOR_m[6]  (.A(
        \un1_ACCUMULATOR.i10_mux ), .B(\un1_ACCUMULATOR.m18_0 ), .C(
        un1_ACCUM_NEXT9), .Y(\un1_ACCUMULATOR_m[6] ));
    DFN1E1P0 \FSM_WITH_ONEHOT.SMADDR[3]  (.D(N_40), .CLK(PCLK), .PRE(
        PRESETN), .E(\FSM_WITH_ONEHOT.SMADDRe ), .Q(
        \FSM_WITH_ONEHOT.SMADDR[3]_net_1 ));
    MX2A un1_ACCUMULATOR_m264 (.A(N_261), .B(N_773), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(N_774));
    AX1 un1_ACCUMULATOR_ADD_8x8_fast_I43_Y (.A(
        \un1_ACCUMULATOR.i10_mux ), .B(\ACCUMULATOR[6]_net_1 ), .C(
        \ACCUMULATOR[7]_net_1 ), .Y(\un1_ACCUMULATOR[7] ));
    NOR2 \un1_ACCUMULATOR_xhdl_41.xhdl_40_l3.un13_flagvalue_1  (.A(
        \FSM_WITH_ONEHOT.ZREGISTER[0]_net_1 ), .B(
        \FSM_WITH_ONEHOT.ZREGISTER[4]_net_1 ), .Y(
        \un1_ACCUMULATOR.xhdl_41.xhdl_40_l3.un13_flagvalue_1 ));
    XNOR3 un1_PWDATA_M_1_ADD_5x5_fast_I18_Y (.A(
        \un1_FSM_WITH_ONEHOT.ZREGISTER_0[4] ), .B(
        \ACCUMULATOR[4]_net_1 ), .C(\un1_PWDATA_M_1.i6_mux ), .Y(
        \un1_PWDATA_M1[4] ));
    AX1 un1_ACCUMULATOR_m28_0 (.A(\FSM_WITH_ONEHOT.b8 ), .B(
        \UROM.INSTR_DATA[1]_net_1 ), .C(\ACCUMULATOR[1]_net_1 ), .Y(
        \un1_ACCUMULATOR.N_34 ));
    MX2A un1_ACCUMULATOR_m152_0 (.A(N_150_0), .B(N_152_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(N_153_0));
    DFN1P0 \FSM_WITH_ONEHOT.SMADDR_0[0]  (.D(N_812_mux), .CLK(PCLK), 
        .PRE(\genblk2.RSTSYNC2_0_net_1 ), .Q(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ));
    OR3 \un1_ACCUMULATOR_ACCUM_NEXT_iv_2[3]  (.A(
        \xhdl_31.ALUOUT_4_m[3] ), .B(\xhdl_31.ALUOUT_3_m[3] ), .C(
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_0[3] ), .Y(
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_2[3] ));
    NOR3C \un1_ACCUMULATOR_xhdl_31.ALUOUT_3_m[6]  (.A(
        \ACCUMULATOR[6]_net_1 ), .B(\UROM.INSTR_DATA[6]_net_1 ), .C(
        ALUOUT_1_sqmuxa), .Y(\xhdl_31.ALUOUT_3_m[6] ));
    NOR2B \un1_PWDATA_M_1_xhdl_41.xhdl_40_l1.un5_flagvalue  (.A(
        STD_ACCUM_ZERO_net_1), .B(\UROM.INSTR_DATA[1]_net_1 ), .Y(
        \xhdl_41.xhdl_40_l1.un5_flagvalue ));
    AXOI5 un1_ACCUMULATOR_m202_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .Y(N_203_0));
    DFN1E1C0 \ACCUMULATOR[2]  (.D(\ACCUM_NEXT[2] ), .CLK(PCLK), .CLR(
        \genblk2.RSTSYNC2_0_net_1 ), .E(ACCUMULATOR4), .Q(
        \ACCUMULATOR[2]_net_1 ));
    MX2 un1_ACCUMULATOR_m86 (.A(N_66_0), .B(N_63_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .Y(N_87));
    NOR2B \un1_PWDATA_M_1_xhdl_41.xhdl_40_l4.un17_flagvalue  (.A(
        IO_IN[0]), .B(\UROM.INSTR_DATA[4]_net_1 ), .Y(
        \xhdl_41.xhdl_40_l4.un17_flagvalue ));
    MX2 un1_ACCUMULATOR_m34_0 (.A(N_33_0), .B(PADDR_M[2]), .S(N_294), 
        .Y(N_35_0));
    OR3 \un1_ACCUMULATOR_PRDATA_M_m_RNIO9US3[3]  (.A(
        \un1_ACCUMULATOR_m[3] ), .B(
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_2[3] ), .C(\PRDATA_M_m[3] ), .Y(
        \ACCUM_NEXT[3] ));
    NOR3B un1_ACCUMULATOR_m96_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .B(N_63_0), .C(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(i6_mux_2));
    MX2 un1_ACCUMULATOR_m61_0 (.A(N_60_0), .B(N_61_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_62_0));
    NOR2B un1_ACCUMULATOR_m223_0 (.A(N_101), .B(
        \FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_224_0));
    MX2 un1_ACCUMULATOR_m122_0 (.A(N_122_0), .B(N_19_1), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_123_0));
    NOR2B un1_ACCUMULATOR_m192_0 (.A(N_5_1), .B(N_289_0), .Y(N_291_mux)
        );
    AO1 \un1_ACCUMULATOR_ACCUM_NEXT_iv_0[3]  (.A(\xhdl_31.ALUOUT_5[3] )
        , .B(ALUOUT_3_sqmuxa), .C(\IO_IN_m[3] ), .Y(
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_0[3] ));
    DFN1E1P0 \FSM_WITH_ONEHOT.SMADDR_0[3]  (.D(N_40), .CLK(PCLK), .PRE(
        \genblk2.RSTSYNC2_0_net_1 ), .E(\FSM_WITH_ONEHOT.SMADDRe ), .Q(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ));
    OR3 \un1_ACCUMULATOR_PRDATA_M_m_RNIS1D44[4]  (.A(
        \un1_ACCUMULATOR_m[4] ), .B(
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_2[4] ), .C(\PRDATA_M_m[4] ), .Y(
        \ACCUM_NEXT[4] ));
    OA1 \un1_ACCUMULATOR_xhdl_31.ALUOUT_4_m[1]  (.A(
        \ACCUMULATOR[1]_net_1 ), .B(\UROM.INSTR_DATA[1]_net_1 ), .C(
        ALUOUT_2_sqmuxa), .Y(\xhdl_31.ALUOUT_4_m[1] ));
    NOR2B \un1_ACCUMULATOR_FSM_WITH_ONEHOT.ICYCLE52  (.A(
        \un1_ACCUMULATOR.FSM_WITH_ONEHOT.ICYCLE52_0 ), .B(N_263_1), .Y(
        \FSM_WITH_ONEHOT.ICYCLE52 ));
    MX2A un1_ACCUMULATOR_m245_0 (.A(N_241_0), .B(N_245), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(N_77));
    DFN1 \UROM.INSTR_DATA[6]  (.D(\INSTRUCTION[32] ), .CLK(PCLK), .Q(
        \UROM.INSTR_DATA[6]_net_1 ));
    NOR2A un1_ACCUMULATOR_USE_ACC_1_sqmuxa_1_0 (.A(
        \UROM.INSTR_CMD[1]_net_1 ), .B(\UROM.INSTR_SCMD[0]_net_1 ), .Y(
        \un1_ACCUMULATOR.USE_ACC_1_sqmuxa_1 ));
    MX2A un1_ACCUMULATOR_m253 (.A(N_249), .B(N_253_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(N_254));
    AX1C un1_ACCUMULATOR_m53_0 (.A(\FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 )
        , .B(N_49_i), .C(\FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(N_54_0)
        );
    OA1 \un1_ACCUMULATOR_xhdl_31.ALUOUT_4_m[0]  (.A(
        \ACCUMULATOR[0]_net_1 ), .B(\UROM.INSTR_DATA[0]_net_1 ), .C(
        ALUOUT_2_sqmuxa), .Y(\xhdl_31.ALUOUT_4_m[0] ));
    MX2 un1_ACCUMULATOR_m277 (.A(N_222_0), .B(N_277), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_278_0));
    MX2A un1_ACCUMULATOR_m13 (.A(\ACCUMULATOR[4]_net_1 ), .B(
        \un1_ACCUMULATOR.i6_mux ), .S(\un1_ACCUMULATOR.N_37 ), .Y(
        \un1_ACCUMULATOR.i8_mux ));
    XNOR3 un1_PWDATA_M_0_m11 (.A(\un1_FSM_WITH_ONEHOT.ZREGISTER_0[2] ), 
        .B(\UROM.INSTR_DATA[2]_net_1 ), .C(\un1_PWDATA_M_0.i2_mux ), 
        .Y(\un1_PWDATA_M_0.N_12_i ));
    OR3A \un1_ACCUMULATOR_un1_FSM_WITH_ONEHOT.ICYCLE_2_1  (.A(
        un1_ICYCLE50_1), .B(\FSM_WITH_ONEHOT.ICYCLE[0]_net_1 ), .C(
        \FSM_WITH_ONEHOT.ICYCLE[2]_net_1 ), .Y(
        \un1_ACCUMULATOR.un1_FSM_WITH_ONEHOT.ICYCLE_2_1 ));
    MX2A un1_ACCUMULATOR_m218_0 (.A(N_217_0), .B(N_218_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_219_0));
    NOR2B un1_ACCUMULATOR_m137_0 (.A(N_112_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .Y(N_138_0));
    XAI1A un1_ACCUMULATOR_m11_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .Y(N_12_1));
    DFN1 \UROM.INSTR_DATA[4]  (.D(\INSTRUCTION[30] ), .CLK(PCLK), .Q(
        \UROM.INSTR_DATA[4]_net_1 ));
    MX2A un1_ACCUMULATOR_m208 (.A(N_126_0), .B(N_101), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_209));
    DFN1E0C0 \FSM_WITH_ONEHOT.ZREGISTER[4]  (.D(\un1_PWDATA_M[4] ), 
        .CLK(PCLK), .CLR(PRESETN), .E(un1_ICYCLE50_2), .Q(
        \FSM_WITH_ONEHOT.ZREGISTER[4]_net_1 ));
    MX2 \un1_ACCUMULATOR_un1_PWDATA_M_m[2]  (.A(
        \un1_PWDATA_M_0.N_12_i ), .B(\un1_PWDATA_M_1.N_12_i ), .S(
        PADDR_M[8]), .Y(\un1_PWDATA_M[2] ));
    NOR2A un1_ACCUMULATOR_m272_0 (.A(N_74_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_273));
    NOR2B un1_ACCUMULATOR_STBACCAPB_0 (.A(PENABLE_M), .B(
        \UROM.INSTR_SCMD[1]_net_1 ), .Y(\un1_ACCUMULATOR.STBACCAPB_0 ));
    NOR3A \un1_ACCUMULATOR_PRDATA_M_m_RNIRB62F[5]  (.A(
        \un1_ACCUMULATOR.to_logic_2.tmp_4_1[0] ), .B(\ACCUM_NEXT[5] ), 
        .C(\ACCUM_NEXT[6] ), .Y(
        \un1_ACCUMULATOR.to_logic_2.tmp_4_4[0] ));
    DFN1P0 \FSM_WITH_ONEHOT.SMADDR_2[0]  (.D(N_812_mux), .CLK(PCLK), 
        .PRE(\genblk2.RSTSYNC2_0_net_1 ), .Q(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ));
    MX2 un1_ACCUMULATOR_m187_0 (.A(N_186_0), .B(N_187), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_188_0));
    MX2A un1_ACCUMULATOR_m262_0 (.A(N_262), .B(N_74_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_772));
    XA1A un1_ACCUMULATOR_DOJMP_0_sqmuxa (.A(\UROM.INSTR_SCMD[0]_net_1 )
        , .B(\xhdl_41.flagvalue ), .C(
        \un1_ACCUMULATOR.DOJMP_0_sqmuxa_1 ), .Y(DOJMP_0_sqmuxa));
    NOR3C \un1_ACCUMULATOR_xhdl_31.ALUOUT_3_m[0]  (.A(
        \ACCUMULATOR[0]_net_1 ), .B(\UROM.INSTR_DATA[0]_net_1 ), .C(
        ALUOUT_1_sqmuxa), .Y(\xhdl_31.ALUOUT_3_m[0] ));
    MX2 un1_ACCUMULATOR_m254_0 (.A(N_242), .B(N_220_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_255_0));
    MIN3 un1_PWDATA_M_0_m4 (.A(\un1_FSM_WITH_ONEHOT.ZREGISTER_0[1] ), 
        .B(\un1_PWDATA_M_0.N_2_i ), .C(\UROM.INSTR_DATA[1]_net_1 ), .Y(
        \un1_PWDATA_M_0.i2_mux ));
    GND GND_i (.Y(GND));
    XA1 \un1_ACCUMULATOR_xhdl_31.ALUOUT_5_m[7]  (.A(
        \ACCUMULATOR[7]_net_1 ), .B(\UROM.INSTR_DATA[7]_net_1 ), .C(
        ALUOUT_3_sqmuxa), .Y(\xhdl_31.ALUOUT_5_m[7] ));
    AX1 un1_ACCUMULATOR_m15 (.A(\FSM_WITH_ONEHOT.b8 ), .B(
        \UROM.INSTR_DATA[5]_net_1 ), .C(\ACCUMULATOR[5]_net_1 ), .Y(
        \un1_ACCUMULATOR.N_38 ));
    AO1 un1_ACCUMULATOR_ACCUMULATOR4 (.A(\un1_ACCUMULATOR.STBACCAPB_0 )
        , .B(\UROM.INSTR_SCMD[0]_net_1 ), .C(
        \FSM_WITH_ONEHOT.STBACCUM_net_1 ), .Y(ACCUMULATOR4));
    MX2 un1_ACCUMULATOR_m263 (.A(N_772), .B(N_252), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_773));
    MX2 un1_ACCUMULATOR_m225_0 (.A(N_224_0), .B(N_225_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .Y(N_226_0));
    DFN1E1P0 \FSM_WITH_ONEHOT.SMADDR[1]  (.D(N_30_1), .CLK(PCLK), .PRE(
        PRESETN), .E(\FSM_WITH_ONEHOT.SMADDRe ), .Q(
        \FSM_WITH_ONEHOT.SMADDR[1]_net_1 ));
    MX2A un1_ACCUMULATOR_m249 (.A(N_142), .B(N_74_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_250));
    MX2 un1_ACCUMULATOR_m209_0 (.A(N_3_0), .B(N_61_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_210));
    NOR3B un1_ACCUMULATOR_ICYCLE_1_sqmuxa (.A(
        \un1_ACCUMULATOR.ICYCLE_1_sqmuxa_1 ), .B(
        \un1_ACCUMULATOR.ICYCLE_1_sqmuxa_0 ), .C(
        \FSM_WITH_ONEHOT.PSELI11 ), .Y(ICYCLE_1_sqmuxa));
    AX1 un1_ACCUMULATOR_m26_0 (.A(\FSM_WITH_ONEHOT.b8 ), .B(
        \UROM.INSTR_DATA[2]_net_1 ), .C(\ACCUMULATOR[2]_net_1 ), .Y(
        \un1_ACCUMULATOR.N_35 ));
    OA1A un1_ACCUMULATOR_m224_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .C(N_18_1), .Y(N_225_0));
    XOR2 \un1_PWDATA_M_1_xhdl_31.ALUOUT_5[2]  (.A(
        \UROM.INSTR_DATA[2]_net_1 ), .B(\ACCUMULATOR[2]_net_1 ), .Y(
        \xhdl_31.ALUOUT_5[2] ));
    NOR2A un1_ACCUMULATOR_m89_0 (.A(N_89), .B(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_90_0));
    NOR2A un1_ACCUMULATOR_m244 (.A(N_244), .B(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_245));
    DFN1C0 \FSM_WITH_ONEHOT.STBACCUM  (.D(\FSM_WITH_ONEHOT.STBACCUM_4 )
        , .CLK(PCLK), .CLR(PRESETN), .Q(
        \FSM_WITH_ONEHOT.STBACCUM_net_1 ));
    XOR3 un1_PWDATA_M_0_m13 (.A(\un1_FSM_WITH_ONEHOT.ZREGISTER_0[1] ), 
        .B(\UROM.INSTR_DATA[1]_net_1 ), .C(\un1_PWDATA_M_0.N_2_i ), .Y(
        \un1_PWDATA_M_0.N_14_i ));
    MX2 un1_ACCUMULATOR_m97_0 (.A(i6_mux_1), .B(i6_mux_2), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(\INSTRUCTION[28] ));
    XA1 un1_ACCUMULATOR_m103_0 (.A(\FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 )
        , .B(\FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .Y(N_104_0));
    NOR2B un1_ACCUMULATOR_SMADDR_1_sqmuxa (.A(
        \un1_ACCUMULATOR.SMADDR_1_sqmuxa_0 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE52 ), .Y(N_294));
    MX2B un1_ACCUMULATOR_m279 (.A(N_276), .B(N_279_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(N_27_0));
    DFN1 \UROM.INSTR_DATA[7]  (.D(\INSTRUCTION[33] ), .CLK(PCLK), .Q(
        \UROM.INSTR_DATA[7]_net_1 ));
    XA1 un1_ACCUMULATOR_m100_0 (.A(\FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 )
        , .B(\FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .Y(N_101));
    MX2A un1_ACCUMULATOR_m147_0 (.A(N_145_0), .B(N_288_mux_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(\INSTRUCTION[15] ));
    AO1 \un1_ACCUMULATOR_ACCUM_NEXT_iv_1[0]  (.A(\xhdl_31.ALUOUT_5[0] )
        , .B(ALUOUT_3_sqmuxa), .C(\xhdl_31.ALUOUT_4_m[0] ), .Y(
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_1[0] ));
    MX2 \un1_ACCUMULATOR_FSM_WITH_ONEHOT.SMADDR_491  (.A(
        \FSM_WITH_ONEHOT.SMADDRe_mux ), .B(PADDR_M[0]), .S(N_294), .Y(
        N_812_mux));
    DFN1E1P0 \FSM_WITH_ONEHOT.SMADDR[6]  (.D(N_56_0), .CLK(PCLK), .PRE(
        PRESETN), .E(\FSM_WITH_ONEHOT.SMADDRe ), .Q(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ));
    MX2 un1_ACCUMULATOR_m274 (.A(N_273), .B(N_274_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_275));
    MX2A un1_ACCUMULATOR_m16 (.A(\ACCUMULATOR[5]_net_1 ), .B(
        \un1_ACCUMULATOR.i8_mux ), .S(\un1_ACCUMULATOR.N_38 ), .Y(
        \un1_ACCUMULATOR.i10_mux ));
    DFN1E1C0 STD_ACCUM_ZERO (.D(\to_logic_2.tmp_4[0] ), .CLK(PCLK), 
        .CLR(\genblk2.RSTSYNC2_0_net_1 ), .E(
        \FSM_WITH_ONEHOT.STBFLAG_net_1 ), .Q(STD_ACCUM_ZERO_net_1));
    DFN1C0 \FSM_WITH_ONEHOT.ICYCLE[1]  (.D(\FSM_WITH_ONEHOT.ICYCLE49 ), 
        .CLK(PCLK), .CLR(PRESETN), .Q(
        \FSM_WITH_ONEHOT.ICYCLE[1]_net_1 ));
    NOR3B un1_ACCUMULATOR_USE_ACC17 (.A(\UROM.INSTR_CMD[1]_net_1 ), .B(
        \UROM.INSTR_CMD[0]_net_1 ), .C(\UROM.INSTR_CMD[2]_net_1 ), .Y(
        USE_ACC17));
    NOR2A un1_ACCUMULATOR_m82_0 (.A(\FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), 
        .B(N_82_0), .Y(N_83_i));
    MX2 un1_ACCUMULATOR_m68_0 (.A(N_65), .B(N_68_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(\INSTRUCTION[33] ));
    MX2A un1_ACCUMULATOR_m14_0 (.A(N_12_1), .B(N_14_1), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_15_1));
    MX2 \un1_ACCUMULATOR_un1_PWDATA_M_m[0]  (.A(\un1_PWDATA_M0[0] ), 
        .B(\un1_PWDATA_M1[0] ), .S(PADDR_M[8]), .Y(\un1_PWDATA_M[0] ));
    MX2 un1_ACCUMULATOR_m101_0 (.A(N_101), .B(N_84_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_102_0));
    NOR2B un1_ACCUMULATOR_m3_0 (.A(N_3_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_4_1));
    MX2 un1_ACCUMULATOR_m105_0 (.A(N_102_0), .B(N_105_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(N_106));
    AO1 \un1_ACCUMULATOR_ACCUM_NEXT_iv_0[4]  (.A(\xhdl_31.ALUOUT_5[4] )
        , .B(ALUOUT_3_sqmuxa), .C(\IO_IN_m[4] ), .Y(
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_0[4] ));
    NOR3B \un1_ACCUMULATOR_PRDATA_M_m[6]  (.A(
        \UROM.INSTR_CMD[1]_net_1 ), .B(PRDATA_M[6]), .C(
        \UROM.INSTR_CMD[0]_net_1 ), .Y(\PRDATA_M_m[6] ));
    OA1 \un1_ACCUMULATOR_xhdl_31.ALUOUT_4_m[7]  (.A(
        \ACCUMULATOR[7]_net_1 ), .B(\UROM.INSTR_DATA[7]_net_1 ), .C(
        ALUOUT_2_sqmuxa), .Y(\xhdl_31.ALUOUT_4_m[7] ));
    NOR3A un1_ACCUMULATOR_DOJMP_0_sqmuxa_1_0 (.A(
        \UROM.INSTR_CMD[2]_net_1 ), .B(\UROM.INSTR_CMD[0]_net_1 ), .C(
        \UROM.INSTR_CMD[1]_net_1 ), .Y(
        \un1_ACCUMULATOR.DOJMP_0_sqmuxa_1 ));
    OR3 \un1_PWDATA_M_1_ACCUM_NEXT_iv_2[2]  (.A(
        \xhdl_31.ALUOUT_4_m[2] ), .B(\xhdl_31.ALUOUT_3_m[2] ), .C(
        \un1_PWDATA_M_1.ACCUM_NEXT_iv_0[2] ), .Y(
        \un1_PWDATA_M_1.ACCUM_NEXT_iv_2[2] ));
    MX2 un1_ACCUMULATOR_m212_0 (.A(N_211_0), .B(N_212_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(N_213_0));
    DFN1E1C0 \ACCUMULATOR[3]  (.D(\ACCUM_NEXT[3] ), .CLK(PCLK), .CLR(
        \genblk2.RSTSYNC2_0_net_1 ), .E(ACCUMULATOR4), .Q(
        \ACCUMULATOR[3]_net_1 ));
    NOR2A un1_ACCUMULATOR_m1_0 (.A(\FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), .Y(N_2));
    OR3 \un1_PWDATA_M_1_PRDATA_M_m_RNIKCOI3[2]  (.A(
        \un1_ACCUMULATOR_m[2] ), .B(
        \un1_PWDATA_M_1.ACCUM_NEXT_iv_2[2] ), .C(\PRDATA_M_m[2] ), .Y(
        \ACCUM_NEXT[2] ));
    MX2 un1_ACCUMULATOR_m71_0 (.A(N_70_0), .B(N_71_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .Y(N_72_0));
    AOI1B un1_ACCUMULATOR_m269_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .Y(N_270_0));
    OA1A un1_ACCUMULATOR_m238_0 (.A(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), .C(N_282_0), .Y(
        i2_mux_0));
    NOR3B un1_PWDATA_M_1_STBACCUM_1_sqmuxa (.A(
        \un1_ACCUMULATOR.USE_ACC_1_sqmuxa_0 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE50 ), .C(\UROM.INSTR_CMD[1]_net_1 ), .Y(
        \FSM_WITH_ONEHOT.STBACCUM_4 ));
    DFN1P0 \FSM_WITH_ONEHOT.SMADDR[0]  (.D(N_812_mux), .CLK(PCLK), 
        .PRE(PRESETN), .Q(\FSM_WITH_ONEHOT.SMADDR[0]_net_1 ));
    AO1 \un1_PWDATA_M_1_xhdl_41.flagvalue_0  (.A(IO_IN[1]), .B(
        \UROM.INSTR_DATA[5]_net_1 ), .C(\UROM.INSTR_DATA[0]_net_1 ), 
        .Y(\un1_PWDATA_M_1.xhdl_41.flagvalue_0 ));
    OR3B un1_ACCUMULATOR_un1_ICYCLE50_2 (.A(\FSM_WITH_ONEHOT.ICYCLE50 )
        , .B(USE_ACC17), .C(\UROM.INSTR_SCMD[1]_net_1 ), .Y(
        un1_ICYCLE50_2));
    NOR3B \un1_ACCUMULATOR_PRDATA_M_m[1]  (.A(
        \UROM.INSTR_CMD[1]_net_1 ), .B(PRDATA_M[1]), .C(
        \UROM.INSTR_CMD[0]_net_1 ), .Y(\PRDATA_M_m[1] ));
    NOR2A un1_ACCUMULATOR_m18_0 (.A(N_18_1), .B(
        \FSM_WITH_ONEHOT.SMADDR[2]_net_1 ), .Y(N_19_1));
    MX2A un1_ACCUMULATOR_m173_0 (.A(N_173_0), .B(N_19_1), .S(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_174));
    NOR3 \un1_ACCUMULATOR_xhdl_41.xhdl_40_l3.un13_flagvalue_2  (.A(
        \FSM_WITH_ONEHOT.ZREGISTER[1]_net_1 ), .B(
        \FSM_WITH_ONEHOT.ZREGISTER[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.ZREGISTER[3]_net_1 ), .Y(
        \un1_ACCUMULATOR.xhdl_41.xhdl_40_l3.un13_flagvalue_2 ));
    AXOI5 un1_ACCUMULATOR_m127_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .Y(N_128));
    MX2 un1_ACCUMULATOR_m197_0 (.A(N_115_0), .B(N_60_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_198));
    NOR2B un1_ACCUMULATOR_m170_0 (.A(N_161_0), .B(N_288_0), .Y(
        N_290_mux));
    MX2A un1_ACCUMULATOR_m163_0 (.A(N_10_1), .B(N_163_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_164));
    DFN1 \UROM.INSTR_DATA[0]  (.D(\INSTRUCTION[26] ), .CLK(PCLK), .Q(
        \UROM.INSTR_DATA[0]_net_1 ));
    MX2 un1_ACCUMULATOR_m90_0 (.A(N_90_0), .B(N_66_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_91_0));
    VCC VCC_i (.Y(PREADY_S));
    DFN1E1C0 STD_ACCUM_NEG (.D(\ACCUM_NEXT[7] ), .CLK(PCLK), .CLR(
        \genblk2.RSTSYNC2_0_net_1 ), .E(
        \FSM_WITH_ONEHOT.STBFLAG_net_1 ), .Q(STD_ACCUM_NEG_net_1));
    MX2 un1_ACCUMULATOR_m160_0 (.A(N_61_0), .B(N_89), .S(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_161_0));
    XA1 \un1_ACCUMULATOR_xhdl_31.ALUOUT_5_m[5]  (.A(
        \ACCUMULATOR[5]_net_1 ), .B(\UROM.INSTR_DATA[5]_net_1 ), .C(
        ALUOUT_3_sqmuxa), .Y(\xhdl_31.ALUOUT_5_m[5] ));
    XOR2 un1_ACCUMULATOR_m27_0 (.A(\FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_28_1));
    AO1 \un1_ACCUMULATOR_ACCUM_NEXT_iv_0[1]  (.A(
        \xhdl_31.ALUOUT_3_m_1[1] ), .B(ALUOUT_1_sqmuxa), .C(
        \IO_IN_m[1] ), .Y(\un1_ACCUMULATOR.ACCUM_NEXT_iv_0[1] ));
    OR3 \un1_ACCUMULATOR_ACCUM_NEXT_0_iv_1[5]  (.A(
        \xhdl_31.ALUOUT_3_m[5] ), .B(\xhdl_31.ALUOUT_5_m[5] ), .C(
        \xhdl_31.ALUOUT_4_m[5] ), .Y(
        \un1_ACCUMULATOR.ACCUM_NEXT_0_iv_1[5] ));
    NOR3B un1_ACCUMULATOR_m59_0 (.A(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), .Y(N_60_0));
    AX1 un1_ACCUMULATOR_m12 (.A(\FSM_WITH_ONEHOT.b8 ), .B(
        \UROM.INSTR_DATA[4]_net_1 ), .C(\ACCUMULATOR[4]_net_1 ), .Y(
        \un1_ACCUMULATOR.N_37 ));
    DFN1C0 \FSM_WITH_ONEHOT.ICYCLE[2]  (.D(\ICYCLE_5[2] ), .CLK(PCLK), 
        .CLR(PRESETN), .Q(\FSM_WITH_ONEHOT.ICYCLE[2]_net_1 ));
    OA1 \un1_ACCUMULATOR_xhdl_31.ALUOUT_4_m[5]  (.A(
        \ACCUMULATOR[5]_net_1 ), .B(\UROM.INSTR_DATA[5]_net_1 ), .C(
        ALUOUT_2_sqmuxa), .Y(\xhdl_31.ALUOUT_4_m[5] ));
    MX2A un1_ACCUMULATOR_m171_0 (.A(N_169_0), .B(N_290_mux), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(\INSTRUCTION[13] ));
    MX2A un1_ACCUMULATOR_m175_0 (.A(N_47_i), .B(N_175_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_176_0));
    DFN1 \UROM.INSTR_ADDR[1]  (.D(\INSTRUCTION[11] ), .CLK(PCLK), .Q(
        PADDR_M[1]));
    MX2 un1_ACCUMULATOR_m243 (.A(N_243_0), .B(N_134_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_244));
    MX2 un1_ACCUMULATOR_m205 (.A(N_204_0), .B(N_205_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_206));
    NOR2B un1_ACCUMULATOR_m161_0 (.A(N_161_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .Y(N_162));
    AO18 un1_PWDATA_M_1_m7 (.A(\ACCUMULATOR[2]_net_1 ), .B(
        \un1_PWDATA_M_1.i2_mux ), .C(
        \un1_FSM_WITH_ONEHOT.ZREGISTER_0[2] ), .Y(
        \un1_PWDATA_M_1.i4_mux ));
    NOR2B un1_ACCUMULATOR_m35_0 (.A(\FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[2]_net_1 ), .Y(N_36_0));
    ZOR3I un1_ACCUMULATOR_m165_0 (.A(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 )
        , .B(\FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .Y(N_166_0));
    DFN1 \UROM.INSTR_ADDR[0]  (.D(\INSTRUCTION[10] ), .CLK(PCLK), .Q(
        PADDR_M[0]));
    NOR2A un1_ACCUMULATOR_ALUOUT_3_sqmuxa (.A(
        \un1_ACCUMULATOR.ALUOUT_3_sqmuxa_0 ), .B(
        \UROM.INSTR_CMD[1]_net_1 ), .Y(ALUOUT_3_sqmuxa));
    XA1 \un1_ACCUMULATOR_xhdl_31.ALUOUT_5_m[1]  (.A(
        \ACCUMULATOR[1]_net_1 ), .B(\UROM.INSTR_DATA[1]_net_1 ), .C(
        ALUOUT_3_sqmuxa), .Y(\xhdl_31.ALUOUT_5_m[1] ));
    AO1 \un1_ACCUMULATOR_ICYCLE_5_0_o3[2]  (.A(
        \un1_ACCUMULATOR.ICYCLE_5_0_a2_2[2] ), .B(
        \un1_ACCUMULATOR.ICYCLE_5_0_a2_1[2] ), .C(N_265), .Y(N_259));
    NOR3A un1_PWDATA_M_1_un1_ICYCLE50_3 (.A(\FSM_WITH_ONEHOT.ICYCLE50 )
        , .B(\UROM.INSTR_CMD[1]_net_1 ), .C(\UROM.INSTR_CMD[2]_net_1 ), 
        .Y(\FSM_WITH_ONEHOT.STBFLAG_5 ));
    DFN1C0 \FSM_WITH_ONEHOT.IO_OUT[0]  (.D(IO_OUT[0]), .CLK(PCLK), 
        .CLR(PRESETN), .Q(IO_OUT[0]));
    NOR2 \un1_ACCUMULATOR_PRDATA_M_m_RNIKBB18[3]  (.A(\ACCUM_NEXT[4] ), 
        .B(\ACCUM_NEXT[3] ), .Y(
        \un1_ACCUMULATOR.to_logic_2.tmp_4_1[0] ));
    AO1B \un1_ACCUMULATOR_FSM_WITH_ONEHOT.PSELI11  (.A(PREADY_M), .B(
        PENABLE_M), .C(PSEL_M), .Y(\FSM_WITH_ONEHOT.PSELI11 ));
    MX2 un1_ACCUMULATOR_m74_0 (.A(N_73_0), .B(N_74_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_75_0));
    OA1C un1_ACCUMULATOR_m219_0 (.A(\FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), .Y(N_220_0));
    MX2 un1_ACCUMULATOR_m66_0 (.A(N_5_1), .B(N_66_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(N_67_0));
    DFN1C0 \genblk2.RSTSYNC1  (.D(PREADY_S), .CLK(PCLK), .CLR(
        NSYSRESET), .Q(\genblk2.RSTSYNC1_net_1 ));
    DFN1E1P0 \FSM_WITH_ONEHOT.SMADDR[5]  (.D(N_52_0), .CLK(PCLK), .PRE(
        PRESETN), .E(\FSM_WITH_ONEHOT.SMADDRe ), .Q(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ));
    AX1C un1_ACCUMULATOR_m37_0 (.A(\FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 )
        , .B(N_36_0), .C(\FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(
        N_38_0));
    MX2 \un1_ACCUMULATOR_un1_PWDATA_M_m[3]  (.A(
        \un1_PWDATA_M_0.N_10_i ), .B(\un1_PWDATA_M_1.N_10_i ), .S(
        USE_ACC_1_sqmuxa_1), .Y(\un1_PWDATA_M[3] ));
    XNOR3 un1_PWDATA_M_1_m9 (.A(\ACCUMULATOR[3]_net_1 ), .B(
        \un1_FSM_WITH_ONEHOT.ZREGISTER_0[3] ), .C(
        \un1_PWDATA_M_1.i4_mux ), .Y(\un1_PWDATA_M_1.N_10_i ));
    MX2A un1_ACCUMULATOR_m258_0 (.A(N_14_1), .B(N_101), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_771));
    MX2 un1_ACCUMULATOR_m232_0 (.A(N_57_0), .B(N_166_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_233_0));
    NOR2B un1_ACCUMULATOR_m113_0 (.A(N_14_1), .B(
        \FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_114_0));
    MX2 un1_ACCUMULATOR_m104_0 (.A(N_103_0), .B(N_104_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_105_0));
    MX2 \un1_ACCUMULATOR_PWDATA_M[4]  (.A(\UROM.INSTR_DATA[4]_net_1 ), 
        .B(\ACCUMULATOR[4]_net_1 ), .S(USE_ACC), .Y(PWDATA_M[4]));
    DFN1E0C0 \FSM_WITH_ONEHOT.DOJMP  (.D(\ICYCLE52.ICYCLE52 ), .CLK(
        PCLK), .CLR(\genblk2.RSTSYNC2_0_net_1 ), .E(
        \un1_FSM_WITH_ONEHOT.ICYCLE_2 ), .Q(
        \FSM_WITH_ONEHOT.DOJMP_net_1 ));
    MX2 un1_ACCUMULATOR_m110_0 (.A(N_107_0), .B(N_110_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(\INSTRUCTION[30] ));
    MX2 \un1_PWDATA_M_1_un1_PWDATA_M_m[1]  (.A(\un1_PWDATA_M_0.N_14_i )
        , .B(\un1_PWDATA_M_1.N_14_i ), .S(USE_ACC), .Y(
        \un1_PWDATA_M[1] ));
    NOR2A un1_ACCUMULATOR_m200_0 (.A(N_4_1), .B(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_201_0));
    XA1A un1_ACCUMULATOR_m78_0 (.A(\FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 )
        , .B(\FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .C(N_19_1), .Y(N_79_0)
        );
    AO1A \un1_ACCUMULATOR_un1_FSM_WITH_ONEHOT.ICYCLE_2  (.A(
        DOJMP_0_sqmuxa), .B(\FSM_WITH_ONEHOT.ICYCLE50 ), .C(
        \un1_ACCUMULATOR.un1_FSM_WITH_ONEHOT.ICYCLE_2_1 ), .Y(
        \un1_FSM_WITH_ONEHOT.ICYCLE_2 ));
    NOR2B un1_ACCUMULATOR_m16_0 (.A(N_294_0), .B(N_20_1), .Y(i6_mux));
    MX2 un1_ACCUMULATOR_m228_0 (.A(N_228_0), .B(N_84_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_229_0));
    NOR3C \un1_ACCUMULATOR_IO_IN_m[3]  (.A(\UROM.INSTR_CMD[1]_net_1 ), 
        .B(\UROM.INSTR_CMD[0]_net_1 ), .C(IO_IN[3]), .Y(\IO_IN_m[3] ));
    DFN1E1C0 \ACCUMULATOR[5]  (.D(\ACCUM_NEXT[5] ), .CLK(PCLK), .CLR(
        \genblk2.RSTSYNC2_0_net_1 ), .E(ACCUMULATOR4), .Q(
        \ACCUMULATOR[5]_net_1 ));
    DFN1 \UROM.INSTR_DATA[2]  (.D(\INSTRUCTION[28] ), .CLK(PCLK), .Q(
        \UROM.INSTR_DATA[2]_net_1 ));
    MX2C un1_ACCUMULATOR_m4 (.A(\xhdl_31.ALUOUT_3_m_1[1] ), .B(
        \un1_ACCUMULATOR.N_2_i ), .S(\un1_ACCUMULATOR.N_34 ), .Y(
        \un1_ACCUMULATOR.i2_mux ));
    NOR2 un1_ACCUMULATOR_m266_e (.A(\FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_286));
    DFN1C0 \FSM_WITH_ONEHOT.ICYCLE[0]  (.D(\FSM_WITH_ONEHOT.ICYCLE52 ), 
        .CLK(PCLK), .CLR(PRESETN), .Q(
        \FSM_WITH_ONEHOT.ICYCLE[0]_net_1 ));
    NOR2A un1_ACCUMULATOR_m111_0 (.A(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 )
        , .B(\FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_112_0));
    MX2 un1_ACCUMULATOR_m115_0 (.A(N_115_0), .B(N_74_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_116_0));
    DFN1 \UROM.INSTR_DATA[3]  (.D(\INSTRUCTION[29] ), .CLK(PCLK), .Q(
        \UROM.INSTR_DATA[3]_net_1 ));
    NOR2B un1_ACCUMULATOR_m65_0 (.A(N_19_1), .B(
        \FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_66_0));
    NOR3A \un1_ACCUMULATOR_ICYCLE_5_0_a2_0[2]  (.A(
        \FSM_WITH_ONEHOT.ICYCLE[2]_net_1 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.PSELI11 ), .Y(N_265));
    NOR2 un1_ACCUMULATOR_m146_e (.A(\FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .Y(N_288_0));
    XNOR3 un1_PWDATA_M_0_ADD_5x5_fast_I18_Y (.A(
        \un1_FSM_WITH_ONEHOT.ZREGISTER_0[4] ), .B(
        \UROM.INSTR_DATA[4]_net_1 ), .C(\un1_PWDATA_M_0.i6_mux ), .Y(
        \un1_PWDATA_M0[4] ));
    NOR3B un1_ACCUMULATOR_m7_0 (.A(\FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), 
        .B(N_6_1), .C(\FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(
        \INSTRUCTION[16] ));
    NOR3 un1_ACCUMULATOR_un1_ACCUM_NEXT9 (.A(\UROM.INSTR_CMD[1]_net_1 )
        , .B(\UROM.INSTR_SCMD[0]_net_1 ), .C(
        \UROM.INSTR_SCMD[1]_net_1 ), .Y(un1_ACCUM_NEXT9));
    NOR2A un1_ACCUMULATOR_ICYCLE_1_sqmuxa_0 (.A(
        \FSM_WITH_ONEHOT.ICYCLE[2]_net_1 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE[3]_net_1 ), .Y(
        \un1_ACCUMULATOR.ICYCLE_1_sqmuxa_0 ));
    MX2 un1_ACCUMULATOR_m64 (.A(N_284_mux), .B(N_64_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_65));
    MX2 \un1_ACCUMULATOR_PWDATA_M[7]  (.A(\UROM.INSTR_DATA[7]_net_1 ), 
        .B(\ACCUMULATOR[7]_net_1 ), .S(USE_ACC), .Y(PWDATA_M[7]));
    NOR2B un1_ACCUMULATOR_m48_0 (.A(N_48_i), .B(
        \FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .Y(N_49_i));
    AXO3 un1_ACCUMULATOR_m174_0 (.A(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), .Y(N_175_0));
    DFN1E1P0 \FSM_WITH_ONEHOT.SMADDR[4]  (.D(N_46), .CLK(PCLK), .PRE(
        PRESETN), .E(\FSM_WITH_ONEHOT.SMADDRe ), .Q(
        \FSM_WITH_ONEHOT.SMADDR[4]_net_1 ));
    AO18 un1_PWDATA_M_0_m7 (.A(\UROM.INSTR_DATA[2]_net_1 ), .B(
        \un1_PWDATA_M_0.i2_mux ), .C(
        \un1_FSM_WITH_ONEHOT.ZREGISTER_0[2] ), .Y(
        \un1_PWDATA_M_0.i4_mux ));
    DFN1 \UROM.INSTR_ADDR[3]  (.D(\INSTRUCTION[13] ), .CLK(PCLK), .Q(
        PADDR_M[3]));
    MX2 un1_ACCUMULATOR_m242_0 (.A(N_242), .B(N_84_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_243_0));
    MIN3 un1_ACCUMULATOR_m164_0 (.A(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .Y(N_165_0));
    MX2 un1_ACCUMULATOR_m99_0 (.A(N_63_0), .B(N_99_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_100_0));
    NOR2B un1_ACCUMULATOR_m270_0 (.A(N_270_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_271_0));
    MX2 un1_ACCUMULATOR_m15_0 (.A(N_11_1), .B(N_15_1), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(N_16_1));
    NOR2A un1_ACCUMULATOR_m67_0 (.A(N_67_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_68_0));
    NOR2A un1_ACCUMULATOR_m109_0 (.A(N_109_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_110_0));
    MX2 un1_ACCUMULATOR_m108_0 (.A(N_108_0), .B(N_66_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(N_109_0));
    DFN1E1P0 \FSM_WITH_ONEHOT.SMADDR_0[5]  (.D(N_52_0), .CLK(PCLK), 
        .PRE(\genblk2.RSTSYNC2_0_net_1 ), .E(\FSM_WITH_ONEHOT.SMADDRe )
        , .Q(\FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ));
    NOR3C \un1_ACCUMULATOR_xhdl_41.xhdl_40_l3.un13_flagvalue  (.A(
        \UROM.INSTR_DATA[3]_net_1 ), .B(
        \un1_ACCUMULATOR.xhdl_41.xhdl_40_l3.un13_flagvalue_1 ), .C(
        \un1_ACCUMULATOR.xhdl_41.xhdl_40_l3.un13_flagvalue_2 ), .Y(
        \xhdl_41.xhdl_40_l3.un13_flagvalue ));
    NOR2A \un1_ACCUMULATOR_un1_ACCUMULATOR_m[0]  (.A(un1_ACCUM_NEXT9), 
        .B(\ACCUMULATOR[0]_net_1 ), .Y(\un1_ACCUMULATOR_m[0] ));
    MX2 un1_ACCUMULATOR_m260_0 (.A(N_771), .B(N_260), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_261));
    NOR2 \un1_ACCUMULATOR_PRDATA_M_m_RNI9I9K6[0]  (.A(\ACCUM_NEXT[7] ), 
        .B(\ACCUM_NEXT[0] ), .Y(
        \un1_ACCUMULATOR.to_logic_2.tmp_4_3[0] ));
    AO1 \un1_PWDATA_M_1_ACCUM_NEXT_iv_0[2]  (.A(\xhdl_31.ALUOUT_5[2] ), 
        .B(ALUOUT_3_sqmuxa), .C(\IO_IN_m[2] ), .Y(
        \un1_PWDATA_M_1.ACCUM_NEXT_iv_0[2] ));
    MX2 un1_ACCUMULATOR_m246 (.A(N_14_1), .B(N_217_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_247));
    NOR2A \un1_PWDATA_M_1_un1_PWDATA_M_v_0[3]  (.A(
        \FSM_WITH_ONEHOT.ZREGISTER[3]_net_1 ), .B(\FSM_WITH_ONEHOT.b8 )
        , .Y(\un1_FSM_WITH_ONEHOT.ZREGISTER_0[3] ));
    OA1A un1_ACCUMULATOR_m266_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), .B(N_286), .C(N_2), .Y(
        N_286_mux_0));
    MX2 un1_ACCUMULATOR_m252_0 (.A(N_250), .B(N_252), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_253_0));
    MX2 un1_ACCUMULATOR_m92_0 (.A(N_88), .B(N_92_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(\INSTRUCTION[31] ));
    XOR2 \un1_ACCUMULATOR_xhdl_31.ALUOUT_5[0]  (.A(
        \UROM.INSTR_DATA[0]_net_1 ), .B(\ACCUMULATOR[0]_net_1 ), .Y(
        \xhdl_31.ALUOUT_5[0] ));
    NOR2B un1_ACCUMULATOR_m133_0 (.A(N_133_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_134_0));
    DFN1 \UROM.INSTR_DATA[1]  (.D(\INSTRUCTION[27] ), .CLK(PCLK), .Q(
        \UROM.INSTR_DATA[1]_net_1 ));
    NOR3C \un1_ACCUMULATOR_PRDATA_M_m_RNIESGKS[0]  (.A(
        \un1_ACCUMULATOR.to_logic_2.tmp_4_3[0] ), .B(
        \un1_ACCUMULATOR.to_logic_2.tmp_4_2[0] ), .C(
        \un1_ACCUMULATOR.to_logic_2.tmp_4_4[0] ), .Y(
        \to_logic_2.tmp_4[0] ));
    NOR3B \un1_PWDATA_M_1_PRDATA_M_m[2]  (.A(\UROM.INSTR_CMD[1]_net_1 )
        , .B(PRDATA_M[2]), .C(\UROM.INSTR_CMD[0]_net_1 ), .Y(
        \PRDATA_M_m[2] ));
    NOR3C \un1_ACCUMULATOR_xhdl_31.ALUOUT_3_m[4]  (.A(
        \ACCUMULATOR[4]_net_1 ), .B(\UROM.INSTR_DATA[4]_net_1 ), .C(
        ALUOUT_1_sqmuxa), .Y(\xhdl_31.ALUOUT_3_m[4] ));
    NOR2 un1_ACCUMULATOR_m17_0 (.A(\FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), .Y(N_18_1));
    XNOR3 un1_PWDATA_M_0_m9 (.A(\UROM.INSTR_DATA[3]_net_1 ), .B(
        \un1_FSM_WITH_ONEHOT.ZREGISTER_0[3] ), .C(
        \un1_PWDATA_M_0.i4_mux ), .Y(\un1_PWDATA_M_0.N_10_i ));
    MX2A un1_ACCUMULATOR_m130_0 (.A(N_124_0), .B(N_130_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(N_131_0));
    XA1 \un1_ACCUMULATOR_ICYCLE_5_i_a3[3]  (.A(
        \FSM_WITH_ONEHOT.ICYCLE[3]_net_1 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE[0]_net_1 ), .C(N_263_1), .Y(N_263));
    MX2 \un1_PWDATA_M_1_un1_PWDATA_M_m[4]  (.A(\un1_PWDATA_M0[4] ), .B(
        \un1_PWDATA_M1[4] ), .S(USE_ACC), .Y(\un1_PWDATA_M[4] ));
    MX2 un1_ACCUMULATOR_m276 (.A(N_133_0), .B(N_3_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_277));
    AO12 un1_ACCUMULATOR_m81_0 (.A(\FSM_WITH_ONEHOT.SMADDR[2]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), .Y(N_82_0));
    NOR3A un1_ACCUMULATOR_m207_0 (.A(N_206), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(\INSTRUCTION[7] ));
    DFN1 \UROM.INSTR_ADDR[4]  (.D(\INSTRUCTION[14] ), .CLK(PCLK), .Q(
        PADDR_M[4]));
    MX2 un1_ACCUMULATOR_m201_0 (.A(N_200_0), .B(N_201_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(\INSTRUCTION[10] ));
    NOR2B un1_ACCUMULATOR_m183_0 (.A(N_289_0), .B(N_3_0), .Y(
        N_285_mux_0));
    MX2 un1_ACCUMULATOR_m76_0 (.A(N_72_0), .B(N_76_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_77_0));
    MX2 un1_ACCUMULATOR_m222_0 (.A(N_219_0), .B(N_222_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(N_223));
    MX2 un1_ACCUMULATOR_m106_0 (.A(N_100_0), .B(N_106), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(N_107_0));
    MX2 un1_ACCUMULATOR_m180_0 (.A(N_165_0), .B(i4_mux_0), .S(N_287_0), 
        .Y(i3_mux_1_0));
    MX2C un1_ACCUMULATOR_m179_0 (.A(N_82_0), .B(N_179_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .Y(i4_mux_0));
    AX1D un1_ACCUMULATOR_m178_0 (.A(\FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), .Y(N_179_0));
    XA1A un1_ACCUMULATOR_m131_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .C(N_18_1), .Y(N_132_0));
    NOR3C \un1_ACCUMULATOR_xhdl_31.ALUOUT_3_m[7]  (.A(
        \ACCUMULATOR[7]_net_1 ), .B(\UROM.INSTR_DATA[7]_net_1 ), .C(
        ALUOUT_1_sqmuxa), .Y(\xhdl_31.ALUOUT_3_m[7] ));
    NOR2A un1_ACCUMULATOR_m135_0 (.A(N_135_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_136_0));
    MX2 un1_ACCUMULATOR_m63_0 (.A(N_62_0), .B(N_63_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(N_64_0));
    DFN1 \UROM.INSTR_SCMD[1]  (.D(\INSTRUCTION[4] ), .CLK(PCLK), .Q(
        \UROM.INSTR_SCMD[1]_net_1 ));
    MX2A un1_ACCUMULATOR_m168_0 (.A(N_162), .B(N_168_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_169_0));
    NOR2 \un1_PWDATA_M_1_FSM_WITH_ONEHOT.b8  (.A(
        \UROM.INSTR_SCMD[1]_net_1 ), .B(\UROM.INSTR_SCMD[0]_net_1 ), 
        .Y(\FSM_WITH_ONEHOT.b8 ));
    NOR2B un1_ACCUMULATOR_m60_0 (.A(N_18_1), .B(
        \FSM_WITH_ONEHOT.SMADDR[2]_net_1 ), .Y(N_61_0));
    MX2A un1_ACCUMULATOR_m181_0 (.A(N_177_0), .B(i3_mux_1_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(N_182_0));
    XA1B un1_ACCUMULATOR_m114_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), .Y(N_115_0));
    AO1 un1_ACCUMULATOR_USE_ACC_0_iv (.A(
        \un1_ACCUMULATOR.USE_ACC_1_sqmuxa_1 ), .B(
        \un1_ACCUMULATOR.USE_ACC_1_sqmuxa_0 ), .C(USE_ACC_1_sqmuxa_1), 
        .Y(USE_ACC));
    MX2 un1_ACCUMULATOR_m29_0 (.A(N_28_1), .B(PADDR_M[1]), .S(N_294), 
        .Y(N_30_1));
    MX2 un1_ACCUMULATOR_m185_0 (.A(N_60_0), .B(N_3_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_186_0));
    NOR2 \un1_ACCUMULATOR_ICYCLE_5_i[3]  (.A(N_263), .B(\ICYCLE_5[2] ), 
        .Y(\ICYCLE_5_i[3] ));
    NOR2A \un1_PWDATA_M_1_FSM_WITH_ONEHOT.ICYCLE50_0  (.A(
        \FSM_WITH_ONEHOT.ICYCLE[1]_net_1 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE[0]_net_1 ), .Y(
        \un1_PWDATA_M_1.FSM_WITH_ONEHOT.ICYCLE50_0 ));
    NOR3B un1_PWDATA_M_1_m1 (.A(\FSM_WITH_ONEHOT.ZREGISTER[0]_net_1 ), 
        .B(\ACCUMULATOR[0]_net_1 ), .C(\FSM_WITH_ONEHOT.b8 ), .Y(
        \un1_PWDATA_M_1.N_2_i ));
    XOR2 \un1_ACCUMULATOR_xhdl_31.ALUOUT_5[4]  (.A(
        \UROM.INSTR_DATA[4]_net_1 ), .B(\ACCUMULATOR[4]_net_1 ), .Y(
        \xhdl_31.ALUOUT_5[4] ));
    MX2 un1_ACCUMULATOR_m210_0 (.A(N_209), .B(N_210), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(N_211_0));
    NOR2B un1_ACCUMULATOR_ALUOUT_3_sqmuxa_0 (.A(
        \UROM.INSTR_SCMD[1]_net_1 ), .B(\UROM.INSTR_SCMD[0]_net_1 ), 
        .Y(\un1_ACCUMULATOR.ALUOUT_3_sqmuxa_0 ));
    DFN1E0C0 \FSM_WITH_ONEHOT.ZREGISTER[3]  (.D(\un1_PWDATA_M[3] ), 
        .CLK(PCLK), .CLR(PRESETN), .E(un1_ICYCLE50_2), .Q(
        \FSM_WITH_ONEHOT.ZREGISTER[3]_net_1 ));
    NOR3C un1_ACCUMULATOR_m46_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .Y(N_47_i));
    DFN1E0C0 \FSM_WITH_ONEHOT.ZREGISTER[2]  (.D(\un1_PWDATA_M[2] ), 
        .CLK(PCLK), .CLR(PRESETN), .E(un1_ICYCLE50_2), .Q(
        \FSM_WITH_ONEHOT.ZREGISTER[2]_net_1 ));
    OR3 \un1_ACCUMULATOR_PRDATA_M_m_RNIF1MC3[5]  (.A(
        \un1_ACCUMULATOR_m[5] ), .B(
        \un1_ACCUMULATOR.ACCUM_NEXT_0_iv_1[5] ), .C(\PRDATA_M_m[5] ), 
        .Y(\ACCUM_NEXT[5] ));
    NOR2B un1_ACCUMULATOR_m75_0 (.A(N_75_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .Y(N_76_0));
    OAI1 un1_ACCUMULATOR_m216_0 (.A(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), .Y(N_217_0));
    MX2A un1_ACCUMULATOR_m143_0 (.A(N_141_0), .B(N_143_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(N_144_0));
    AO16 un1_ACCUMULATOR_m13_0 (.A(\FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 )
        , .B(\FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .Y(N_14_1));
    AX1 \un1_ACCUMULATOR_FSM_WITH_ONEHOT.SMADDR_491x  (.A(
        \FSM_WITH_ONEHOT.DOJMP_net_1 ), .B(\FSM_WITH_ONEHOT.ICYCLE52 ), 
        .C(\FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(
        \FSM_WITH_ONEHOT.SMADDRe_mux ));
    MX2 un1_ACCUMULATOR_m271_0 (.A(N_48_i), .B(N_271_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_272_0));
    MX2 un1_ACCUMULATOR_m22_0 (.A(i6_mux), .B(i6_mux_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(\INSTRUCTION[29] ));
    NOR2A un1_ACCUMULATOR_m10_0 (.A(N_10_1), .B(
        \FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_11_1));
    NOR2A \un1_PWDATA_M_1_un1_PWDATA_M_v_0[1]  (.A(
        \FSM_WITH_ONEHOT.ZREGISTER[1]_net_1 ), .B(\FSM_WITH_ONEHOT.b8 )
        , .Y(\un1_FSM_WITH_ONEHOT.ZREGISTER_0[1] ));
    MX2 un1_ACCUMULATOR_m140_0 (.A(N_139_0), .B(N_140), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_141_0));
    DFN1E1C0 \ACCUMULATOR[0]  (.D(\ACCUM_NEXT[0] ), .CLK(PCLK), .CLR(
        \genblk2.RSTSYNC2_0_net_1 ), .E(ACCUMULATOR4), .Q(
        \ACCUMULATOR[0]_net_1 ));
    MX2A un1_ACCUMULATOR_m176_0 (.A(N_174), .B(N_176_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .Y(N_177_0));
    AO1A \un1_ACCUMULATOR_FSM_WITH_ONEHOT.SMADDRlde  (.A(
        \FSM_WITH_ONEHOT.DOJMP_net_1 ), .B(\FSM_WITH_ONEHOT.ICYCLE52 ), 
        .C(N_294), .Y(\FSM_WITH_ONEHOT.SMADDRe ));
    NOR2A un1_ACCUMULATOR_m203_0 (.A(N_203_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_204_0));
    XA1B un1_ACCUMULATOR_m102_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .Y(N_103_0));
    OA1 \un1_PWDATA_M_1_xhdl_31.ALUOUT_4_m[2]  (.A(
        \ACCUMULATOR[2]_net_1 ), .B(\UROM.INSTR_DATA[2]_net_1 ), .C(
        ALUOUT_2_sqmuxa), .Y(\xhdl_31.ALUOUT_4_m[2] ));
    DFN1E1C0 \ACCUMULATOR[6]  (.D(\ACCUM_NEXT[6] ), .CLK(PCLK), .CLR(
        \genblk2.RSTSYNC2_0_net_1 ), .E(ACCUMULATOR4), .Q(
        \ACCUMULATOR[6]_net_1 ));
    DFN1 \UROM.INSTR_CMD[0]  (.D(N_27_0), .CLK(PCLK), .Q(
        \UROM.INSTR_CMD[0]_net_1 ));
    MX2 un1_ACCUMULATOR_m166_0 (.A(N_165_0), .B(N_166_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_167_0));
    NOR2A \un1_PWDATA_M_1_un1_PWDATA_M_v_0[2]  (.A(
        \FSM_WITH_ONEHOT.ZREGISTER[2]_net_1 ), .B(\FSM_WITH_ONEHOT.b8 )
        , .Y(\un1_FSM_WITH_ONEHOT.ZREGISTER_0[2] ));
    AO18 un1_PWDATA_M_1_m17 (.A(\ACCUMULATOR[3]_net_1 ), .B(
        \un1_PWDATA_M_1.i4_mux ), .C(
        \un1_FSM_WITH_ONEHOT.ZREGISTER_0[3] ), .Y(
        \un1_PWDATA_M_1.i6_mux ));
    DFN1C0 \FSM_WITH_ONEHOT.PSELI  (.D(\ICYCLE_5[2] ), .CLK(PCLK), 
        .CLR(PRESETN), .Q(PSEL_M));
    MX2 un1_ACCUMULATOR_m84_0 (.A(N_84_0), .B(N_3_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_85_0));
    NOR2 \un1_PWDATA_M_1_FSM_WITH_ONEHOT.ICYCLE49_2  (.A(
        \FSM_WITH_ONEHOT.ICYCLE[2]_net_1 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE[3]_net_1 ), .Y(
        \FSM_WITH_ONEHOT.ICYCLE49_2 ));
    XA1A \un1_ACCUMULATOR_un1_ACCUMULATOR_m[5]  (.A(
        \un1_ACCUMULATOR.i8_mux ), .B(\un1_ACCUMULATOR.N_38 ), .C(
        un1_ACCUM_NEXT9), .Y(\un1_ACCUMULATOR_m[5] ));
    MX2C un1_ACCUMULATOR_m153_0 (.A(N_115_0), .B(N_151_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_154));
    MX2 un1_ACCUMULATOR_m51_0 (.A(N_50_0), .B(PADDR_M[5]), .S(N_294), 
        .Y(N_52_0));
    AX1 un1_ACCUMULATOR_m18_0_0 (.A(\FSM_WITH_ONEHOT.b8 ), .B(
        \UROM.INSTR_DATA[6]_net_1 ), .C(\ACCUMULATOR[6]_net_1 ), .Y(
        \un1_ACCUMULATOR.m18_0 ));
    AO12 un1_ACCUMULATOR_m141_0 (.A(\FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .Y(N_142));
    DFN1 \UROM.INSTR_ADDR[2]  (.D(\INSTRUCTION[12] ), .CLK(PCLK), .Q(
        PADDR_M[2]));
    MX2 un1_ACCUMULATOR_m39_0 (.A(N_38_0), .B(PADDR_M[3]), .S(N_294), 
        .Y(N_40));
    NOR2B un1_ACCUMULATOR_m150_0 (.A(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 )
        , .B(\FSM_WITH_ONEHOT.SMADDR[2]_net_1 ), .Y(N_151_0));
    NOR2A un1_ACCUMULATOR_m77_0 (.A(N_19_1), .B(
        \FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_78_0));
    OR3 \un1_ACCUMULATOR_PRDATA_M_m_RNIOU4K3[6]  (.A(
        \un1_ACCUMULATOR_m[6] ), .B(
        \un1_ACCUMULATOR.ACCUM_NEXT_0_iv_1[6] ), .C(\PRDATA_M_m[6] ), 
        .Y(\ACCUM_NEXT[6] ));
    MX2 un1_ACCUMULATOR_m45_0 (.A(N_283_mux_0), .B(PADDR_M[4]), .S(
        N_294), .Y(N_46));
    NOR2A un1_ACCUMULATOR_m119_0 (.A(N_119), .B(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_120_0));
    MX2 un1_ACCUMULATOR_m118_0 (.A(N_70_0), .B(N_66_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(N_119));
    OA1 un1_ACCUMULATOR_m1 (.A(\FSM_WITH_ONEHOT.b8 ), .B(
        \UROM.INSTR_DATA[0]_net_1 ), .C(\ACCUMULATOR[0]_net_1 ), .Y(
        \un1_ACCUMULATOR.N_2_i ));
    MX2C un1_ACCUMULATOR_m123_0 (.A(N_123_0), .B(N_48_i), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(N_124_0));
    MX2 un1_ACCUMULATOR_m193_0 (.A(N_191_0), .B(N_291_mux), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(\INSTRUCTION[11] ));
    NOR2B un1_ACCUMULATOR_m88_0 (.A(N_2), .B(
        \FSM_WITH_ONEHOT.SMADDR[2]_net_1 ), .Y(N_89));
    MX2C un1_ACCUMULATOR_m151_0 (.A(N_151_0), .B(N_47_i), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_152_0));
    MX2A un1_ACCUMULATOR_m155_0 (.A(N_154), .B(N_155), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(N_156));
    MX2 un1_ACCUMULATOR_m120_0 (.A(N_118), .B(N_120_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(\INSTRUCTION[27] ));
    NOR3A un1_ACCUMULATOR_ALUOUT_1_sqmuxa (.A(
        \UROM.INSTR_SCMD[0]_net_1 ), .B(\UROM.INSTR_SCMD[1]_net_1 ), 
        .C(\UROM.INSTR_CMD[1]_net_1 ), .Y(ALUOUT_1_sqmuxa));
    AX1C un1_ACCUMULATOR_m32_0 (.A(\FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 )
        , .B(\FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), .Y(N_33_0));
    MX2 un1_ACCUMULATOR_m190_0 (.A(N_188_0), .B(N_190_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(N_191_0));
    OA1 \un1_ACCUMULATOR_xhdl_31.ALUOUT_4_m[3]  (.A(
        \ACCUMULATOR[3]_net_1 ), .B(\UROM.INSTR_DATA[3]_net_1 ), .C(
        ALUOUT_2_sqmuxa), .Y(\xhdl_31.ALUOUT_4_m[3] ));
    AX1 un1_PWDATA_M_0_m14 (.A(\FSM_WITH_ONEHOT.b8 ), .B(
        \FSM_WITH_ONEHOT.ZREGISTER[0]_net_1 ), .C(
        \UROM.INSTR_DATA[0]_net_1 ), .Y(\un1_PWDATA_M0[0] ));
    MX2 un1_ACCUMULATOR_m273_0 (.A(N_3_0), .B(N_104_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_274_0));
    AO1C un1_ACCUMULATOR_m172_0 (.A(\FSM_WITH_ONEHOT.SMADDR[2]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), .Y(N_173_0));
    NOR2A \un1_ACCUMULATOR_FSM_WITH_ONEHOT.ICYCLE52_0  (.A(
        \FSM_WITH_ONEHOT.ICYCLE[3]_net_1 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE[0]_net_1 ), .Y(
        \un1_ACCUMULATOR.FSM_WITH_ONEHOT.ICYCLE52_0 ));
    DFN1E1P0 \FSM_WITH_ONEHOT.SMADDR[2]  (.D(N_35_0), .CLK(PCLK), .PRE(
        PRESETN), .E(\FSM_WITH_ONEHOT.SMADDRe ), .Q(
        \FSM_WITH_ONEHOT.SMADDR[2]_net_1 ));
    OR3 \un1_ACCUMULATOR_PRDATA_M_m_RNI27V13[0]  (.A(
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_2[0] ), .B(
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_1[0] ), .C(\PRDATA_M_m[0] ), .Y(
        \ACCUM_NEXT[0] ));
    NOR3B \un1_ACCUMULATOR_PRDATA_M_m[3]  (.A(
        \UROM.INSTR_CMD[1]_net_1 ), .B(PRDATA_M[3]), .C(
        \UROM.INSTR_CMD[0]_net_1 ), .Y(\PRDATA_M_m[3] ));
    NOR3B \un1_ACCUMULATOR_PRDATA_M_m[7]  (.A(
        \UROM.INSTR_CMD[1]_net_1 ), .B(PRDATA_M[7]), .C(
        \UROM.INSTR_CMD[0]_net_1 ), .Y(\PRDATA_M_m[7] ));
    MX2A un1_ACCUMULATOR_m10 (.A(\ACCUMULATOR[3]_net_1 ), .B(
        \un1_ACCUMULATOR.i4_mux ), .S(\un1_ACCUMULATOR.N_36 ), .Y(
        \un1_ACCUMULATOR.i6_mux ));
    AXO2 un1_ACCUMULATOR_m162_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), .Y(N_163_0));
    MX2 un1_ACCUMULATOR_m134_0 (.A(N_132_0), .B(N_134_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(N_135_0));
    NOR2B un1_ACCUMULATOR_m47_0 (.A(N_47_i), .B(
        \FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_48_i));
    OA1C un1_ACCUMULATOR_m121_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .Y(N_122_0));
    XAI1A un1_ACCUMULATOR_m125_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .Y(N_126_0));
    DFN1C0 \genblk2.RSTSYNC2  (.D(\genblk2.RSTSYNC1_net_1 ), .CLK(PCLK)
        , .CLR(NSYSRESET), .Q(PRESETN));
    MX2B un1_ACCUMULATOR_m195_0 (.A(N_195_0), .B(N_47_i), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_196_0));
    NOR2B \un1_PWDATA_M_1_un1_PWDATA_M_v_0[4]  (.A(
        \FSM_WITH_ONEHOT.ZREGISTER[4]_net_1 ), .B(
        \UROM.INSTR_SCMD[0]_net_1 ), .Y(
        \un1_FSM_WITH_ONEHOT.ZREGISTER_0[4] ));
    NOR2B un1_ACCUMULATOR_m230_0 (.A(N_229_0), .B(N_288_0), .Y(
        N_293_mux));
    OA1B un1_ACCUMULATOR_m217_0 (.A(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), .Y(N_218_0));
    MX2 \un1_ACCUMULATOR_PWDATA_M[5]  (.A(\UROM.INSTR_DATA[5]_net_1 ), 
        .B(\ACCUMULATOR[5]_net_1 ), .S(USE_ACC), .Y(PWDATA_M[5]));
    NOR2B un1_ACCUMULATOR_m211_0 (.A(N_132_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .Y(N_212_0));
    MX2 un1_ACCUMULATOR_m204_0 (.A(N_61_0), .B(N_84_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_205_0));
    MX2 un1_ACCUMULATOR_m184_0 (.A(N_182_0), .B(N_285_mux_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(\INSTRUCTION[12] ));
    NOR2B \un1_ACCUMULATOR_xhdl_31.ALUOUT_3_m_1[1]  (.A(
        \UROM.INSTR_DATA[1]_net_1 ), .B(\ACCUMULATOR[1]_net_1 ), .Y(
        \xhdl_31.ALUOUT_3_m_1[1] ));
    NOR2A \un1_ACCUMULATOR_ICYCLE_5_0_a2_1[2]  (.A(
        \FSM_WITH_ONEHOT.ICYCLE[1]_net_1 ), .B(
        \UROM.INSTR_CMD[2]_net_1 ), .Y(
        \un1_ACCUMULATOR.ICYCLE_5_0_a2_1[2] ));
    NOR3B un1_PWDATA_M_0_m1 (.A(\FSM_WITH_ONEHOT.ZREGISTER[0]_net_1 ), 
        .B(\UROM.INSTR_DATA[0]_net_1 ), .C(\FSM_WITH_ONEHOT.b8 ), .Y(
        \un1_PWDATA_M_0.N_2_i ));
    XA1 un1_ACCUMULATOR_m73_0 (.A(\FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR[2]_net_1 ), .Y(N_74_0));
    NOR2A un1_ACCUMULATOR_m4_0 (.A(N_3_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_5_1));
    XOR2 un1_ACCUMULATOR_m236_0 (.A(\FSM_WITH_ONEHOT.SMADDR[2]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_282_0));
    NOR2B un1_ACCUMULATOR_m70_0 (.A(N_60_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_71_0));
    NOR3C \un1_PWDATA_M_1_xhdl_31.ALUOUT_3_m[2]  (.A(
        \ACCUMULATOR[2]_net_1 ), .B(\UROM.INSTR_DATA[2]_net_1 ), .C(
        ALUOUT_1_sqmuxa), .Y(\xhdl_31.ALUOUT_3_m[2] ));
    DFN1 \UROM.INSTR_SLOT[1]  (.D(\INSTRUCTION[7] ), .CLK(PCLK), .Q(
        PADDR_M[9]));
    NOR2B un1_ACCUMULATOR_USE_ACC_1_sqmuxa_1 (.A(USE_ACC17), .B(
        PADDR_M[8]), .Y(USE_ACC_1_sqmuxa_1));
    OR2 \un1_ACCUMULATOR_PRDATA_M_m_RNI7BAI3[7]  (.A(
        \un1_ACCUMULATOR.ACCUM_NEXT_0_iv_2[7] ), .B(\PRDATA_M_m[7] ), 
        .Y(\ACCUM_NEXT[7] ));
    MX2 un1_ACCUMULATOR_m251 (.A(N_251_i), .B(N_3_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_252));
    MX2 un1_ACCUMULATOR_m69_0 (.A(N_19_1), .B(N_3_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_70_0));
    NOR2A un1_ACCUMULATOR_m2_0 (.A(N_2), .B(
        \FSM_WITH_ONEHOT.SMADDR[2]_net_1 ), .Y(N_3_0));
    NOR3C \un1_ACCUMULATOR_xhdl_31.ALUOUT_3_m[3]  (.A(
        \ACCUMULATOR[3]_net_1 ), .B(\UROM.INSTR_DATA[3]_net_1 ), .C(
        ALUOUT_1_sqmuxa), .Y(\xhdl_31.ALUOUT_3_m[3] ));
    MX2 un1_ACCUMULATOR_m116 (.A(N_114_0), .B(N_116_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_117));
    NOR3C \un1_ACCUMULATOR_IO_IN_m[1]  (.A(\UROM.INSTR_CMD[1]_net_1 ), 
        .B(\UROM.INSTR_CMD[0]_net_1 ), .C(IO_IN[1]), .Y(\IO_IN_m[1] ));
    MX2 un1_ACCUMULATOR_m275_0 (.A(N_272_0), .B(N_275), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(N_276));
    AX1 un1_PWDATA_M_1_m14 (.A(\FSM_WITH_ONEHOT.b8 ), .B(
        \FSM_WITH_ONEHOT.ZREGISTER[0]_net_1 ), .C(
        \ACCUMULATOR[0]_net_1 ), .Y(\un1_PWDATA_M1[0] ));
    NOR3C un1_ACCUMULATOR_m58_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .C(N_57_0), .Y(N_284_mux)
        );
    MX2 un1_ACCUMULATOR_m62_0 (.A(N_3_0), .B(N_60_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_2[0]_net_1 ), .Y(N_63_0));
    NOR2 \un1_ACCUMULATOR_PRDATA_M_m_RNIAU0U6[1]  (.A(\ACCUM_NEXT[2] ), 
        .B(\ACCUM_NEXT[1] ), .Y(
        \un1_ACCUMULATOR.to_logic_2.tmp_4_2[0] ));
    AX1C un1_ACCUMULATOR_m43_0 (.A(\FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 )
        , .B(N_283_0), .C(\FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .Y(
        N_283_mux_0));
    MX2 un1_ACCUMULATOR_m255 (.A(N_255_0), .B(N_19_1), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_256));
    NOR2A un1_ACCUMULATOR_m154 (.A(N_47_i), .B(
        \FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_155));
    DFN1E1P0 \FSM_WITH_ONEHOT.SMADDR_0[4]  (.D(N_46), .CLK(PCLK), .PRE(
        \genblk2.RSTSYNC2_0_net_1 ), .E(\FSM_WITH_ONEHOT.SMADDRe ), .Q(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ));
    DFN1E1C0 \ACCUMULATOR[4]  (.D(\ACCUM_NEXT[4] ), .CLK(PCLK), .CLR(
        \genblk2.RSTSYNC2_0_net_1 ), .E(ACCUMULATOR4), .Q(
        \ACCUMULATOR[4]_net_1 ));
    MX2A un1_ACCUMULATOR_m144_0 (.A(N_138_0), .B(N_144_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(N_145_0));
    AO18 un1_ACCUMULATOR_m139_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .Y(N_140));
    AXOI1 un1_ACCUMULATOR_m138_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .Y(N_139_0));
    DFN1E1C0 \ACCUMULATOR[1]  (.D(\ACCUM_NEXT[1] ), .CLK(PCLK), .CLR(
        \genblk2.RSTSYNC2_0_net_1 ), .E(ACCUMULATOR4), .Q(
        \ACCUMULATOR[1]_net_1 ));
    MX2 un1_ACCUMULATOR_m19_0 (.A(N_3_0), .B(N_19_1), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_20_1));
    NOR3C un1_ACCUMULATOR_m43_e (.A(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_283_0));
    MX2 un1_ACCUMULATOR_m240_0 (.A(N_235_0), .B(N_240), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(N_241_0));
    MX2 un1_ACCUMULATOR_m112_0 (.A(N_78_0), .B(N_112_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .Y(N_113_0));
    NOR3A \un1_ACCUMULATOR_ICYCLE_5_0_a2_2[2]  (.A(
        \UROM.INSTR_CMD[1]_net_1 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE[2]_net_1 ), .C(
        \UROM.INSTR_CMD[0]_net_1 ), .Y(
        \un1_ACCUMULATOR.ICYCLE_5_0_a2_2[2] ));
    DFN1E0C0 \FSM_WITH_ONEHOT.ZREGISTER[1]  (.D(\un1_PWDATA_M[1] ), 
        .CLK(PCLK), .CLR(PRESETN), .E(un1_ICYCLE50_2), .Q(
        \FSM_WITH_ONEHOT.ZREGISTER[1]_net_1 ));
    NOR2A un1_ACCUMULATOR_m91_0 (.A(N_91_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_92_0));
    NOR3B \un1_ACCUMULATOR_PRDATA_M_m[5]  (.A(
        \UROM.INSTR_CMD[1]_net_1 ), .B(PRDATA_M[5]), .C(
        \UROM.INSTR_CMD[0]_net_1 ), .Y(\PRDATA_M_m[5] ));
    AX1A un1_ACCUMULATOR_m261 (.A(\FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .Y(N_262));
    MX2A un1_ACCUMULATOR_m248 (.A(N_247), .B(N_248_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_249));
    MX2 un1_ACCUMULATOR_m189_0 (.A(N_189_0), .B(N_4_1), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[3]_net_1 ), .Y(N_190_0));
    MX2 un1_ACCUMULATOR_m188_0 (.A(N_47_i), .B(N_60_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_189_0));
    NOR3C \un1_ACCUMULATOR_xhdl_31.ALUOUT_3_m[5]  (.A(
        \ACCUMULATOR[5]_net_1 ), .B(\UROM.INSTR_DATA[5]_net_1 ), .C(
        ALUOUT_1_sqmuxa), .Y(\xhdl_31.ALUOUT_3_m[5] ));
    NOR2B un1_ACCUMULATOR_m107_0 (.A(N_61_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_108_0));
    XA1 un1_ACCUMULATOR_m5_0 (.A(\FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ), .C(N_3_0), .Y(N_6_1));
    OR3 \un1_ACCUMULATOR_ACCUM_NEXT_iv_2[4]  (.A(
        \xhdl_31.ALUOUT_4_m[4] ), .B(\xhdl_31.ALUOUT_3_m[4] ), .C(
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_0[4] ), .Y(
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_2[4] ));
    DFN1E0C0 \FSM_WITH_ONEHOT.ZREGISTER[0]  (.D(\un1_PWDATA_M[0] ), 
        .CLK(PCLK), .CLR(PRESETN), .E(un1_ICYCLE50_2), .Q(
        \FSM_WITH_ONEHOT.ZREGISTER[0]_net_1 ));
    OR3 \un1_PWDATA_M_1_xhdl_41.flagvalue  (.A(
        \un1_PWDATA_M_1.xhdl_41.flagvalue_2 ), .B(
        \xhdl_41.xhdl_40_l3.un13_flagvalue ), .C(
        \un1_PWDATA_M_1.xhdl_41.flagvalue_3 ), .Y(\xhdl_41.flagvalue ));
    XOR3 un1_PWDATA_M_1_m13 (.A(\un1_FSM_WITH_ONEHOT.ZREGISTER_0[1] ), 
        .B(\ACCUMULATOR[1]_net_1 ), .C(\un1_PWDATA_M_1.N_2_i ), .Y(
        \un1_PWDATA_M_1.N_14_i ));
    NOR3B un1_ACCUMULATOR_m9_0 (.A(\FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 )
        , .B(\FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), .Y(N_10_1));
    INV un1_PWDATA_M_1_un1_PWRITE_M_i (.A(
        \un1_ACCUMULATOR.ALUOUT_3_sqmuxa_0 ), .Y(PWRITE_M));
    AO1 \un1_ACCUMULATOR_ACCUM_NEXT_0_iv_2[7]  (.A(
        \un1_ACCUMULATOR[7] ), .B(un1_ACCUM_NEXT9), .C(
        \un1_ACCUMULATOR.ACCUM_NEXT_0_iv_1[7] ), .Y(
        \un1_ACCUMULATOR.ACCUM_NEXT_0_iv_2[7] ));
    NOR2B \un1_PWDATA_M_1_FSM_WITH_ONEHOT.ICYCLE50  (.A(
        \un1_PWDATA_M_1.FSM_WITH_ONEHOT.ICYCLE50_0 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE49_2 ), .Y(\FSM_WITH_ONEHOT.ICYCLE50 ));
    DFN1E1P0 \FSM_WITH_ONEHOT.SMADDR_0[2]  (.D(N_35_0), .CLK(PCLK), 
        .PRE(\genblk2.RSTSYNC2_0_net_1 ), .E(\FSM_WITH_ONEHOT.SMADDRe )
        , .Q(\FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ));
    DFN1E1P0 \FSM_WITH_ONEHOT.SMADDR_1[3]  (.D(N_40), .CLK(PCLK), .PRE(
        \genblk2.RSTSYNC2_0_net_1 ), .E(\FSM_WITH_ONEHOT.SMADDRe ), .Q(
        \FSM_WITH_ONEHOT.SMADDR_1[3]_net_1 ));
    NOR2 un1_ACCUMULATOR_USE_ACC_1_sqmuxa_0 (.A(
        \UROM.INSTR_CMD[0]_net_1 ), .B(\UROM.INSTR_CMD[2]_net_1 ), .Y(
        \un1_ACCUMULATOR.USE_ACC_1_sqmuxa_0 ));
    XA1A un1_ACCUMULATOR_m250_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), .Y(N_251_i));
    NOR2A un1_ACCUMULATOR_m278 (.A(N_278_0), .B(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_279_0));
    OR2A \un1_ACCUMULATOR_ICYCLE52.ICYCLE52  (.A(
        \FSM_WITH_ONEHOT.ICYCLE[3]_net_1 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE[1]_net_1 ), .Y(\ICYCLE52.ICYCLE52 ));
    DFN1 \UROM.INSTR_SCMD[0]  (.D(N_77), .CLK(PCLK), .Q(
        \UROM.INSTR_SCMD[0]_net_1 ));
    DFN1C0 \genblk2.RSTSYNC2_0  (.D(\genblk2.RSTSYNC1_net_1 ), .CLK(
        PCLK), .CLR(NSYSRESET), .Q(\genblk2.RSTSYNC2_0_net_1 ));
    XA1 \un1_ACCUMULATOR_xhdl_31.ALUOUT_5_m[6]  (.A(
        \ACCUMULATOR[6]_net_1 ), .B(\UROM.INSTR_DATA[6]_net_1 ), .C(
        ALUOUT_3_sqmuxa), .Y(\xhdl_31.ALUOUT_5_m[6] ));
    MX2 un1_ACCUMULATOR_m231_0 (.A(N_227_0), .B(N_293_mux), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(\INSTRUCTION[4] ));
    NOR2A un1_ACCUMULATOR_m256_0 (.A(N_256), .B(
        \FSM_WITH_ONEHOT.SMADDR[5]_net_1 ), .Y(N_257));
    MAJ3X un1_ACCUMULATOR_m124_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), .Y(N_125_0));
    OAI1 un1_ACCUMULATOR_m194_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[2]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .Y(N_195_0));
    MX2 un1_ACCUMULATOR_m136_0 (.A(N_131_0), .B(N_136_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(\INSTRUCTION[26] ));
    MX2 \un1_ACCUMULATOR_PWDATA_M[0]  (.A(\UROM.INSTR_DATA[0]_net_1 ), 
        .B(\ACCUMULATOR[0]_net_1 ), .S(USE_ACC), .Y(PWDATA_M[0]));
    OA1C un1_ACCUMULATOR_m220_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), .Y(N_221_0));
    XNOR3 un1_PWDATA_M_1_m11 (.A(\un1_FSM_WITH_ONEHOT.ZREGISTER_0[2] ), 
        .B(\ACCUMULATOR[2]_net_1 ), .C(\un1_PWDATA_M_1.i2_mux ), .Y(
        \un1_PWDATA_M_1.N_12_i ));
    MX2 \un1_ACCUMULATOR_PWDATA_M[2]  (.A(\UROM.INSTR_DATA[2]_net_1 ), 
        .B(\ACCUMULATOR[2]_net_1 ), .S(USE_ACC), .Y(PWDATA_M[2]));
    MX2 un1_ACCUMULATOR_m85_0 (.A(N_83_i), .B(N_85_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .Y(N_86_0));
    NOR3B un1_ACCUMULATOR_m186_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_0[4]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR_0[1]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR_0[0]_net_1 ), .Y(N_187));
    MX2 un1_ACCUMULATOR_m149_0 (.A(N_149_0), .B(N_19_1), .S(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ), .Y(N_150_0));
    AOI1B un1_ACCUMULATOR_m148_0 (.A(
        \FSM_WITH_ONEHOT.SMADDR_1[2]_net_1 ), .B(
        \FSM_WITH_ONEHOT.SMADDR[4]_net_1 ), .C(
        \FSM_WITH_ONEHOT.SMADDR[1]_net_1 ), .Y(N_149_0));
    DFN1C0 \FSM_WITH_ONEHOT.STBFLAG  (.D(\FSM_WITH_ONEHOT.STBFLAG_5 ), 
        .CLK(PCLK), .CLR(PRESETN), .Q(\FSM_WITH_ONEHOT.STBFLAG_net_1 ));
    MX2B un1_ACCUMULATOR_m257 (.A(N_254), .B(N_257), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(N_59));
    NOR2 un1_ACCUMULATOR_ICYCLE_1_sqmuxa_1 (.A(
        \FSM_WITH_ONEHOT.ICYCLE[0]_net_1 ), .B(
        \FSM_WITH_ONEHOT.ICYCLE[1]_net_1 ), .Y(
        \un1_ACCUMULATOR.ICYCLE_1_sqmuxa_1 ));
    MX2 un1_ACCUMULATOR_m226_0 (.A(N_223), .B(N_226_0), .S(
        \FSM_WITH_ONEHOT.SMADDR_0[5]_net_1 ), .Y(N_227_0));
    MX2 un1_ACCUMULATOR_m215_0 (.A(N_213_0), .B(N_292_mux), .S(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(\INSTRUCTION[6] ));
    XOR2 un1_ACCUMULATOR_m177_0 (.A(\FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), 
        .B(\FSM_WITH_ONEHOT.SMADDR[0]_net_1 ), .Y(N_287_0));
    OR3 \un1_ACCUMULATOR_ACCUM_NEXT_iv_2[0]  (.A(
        \xhdl_31.ALUOUT_3_m[0] ), .B(\IO_IN_m[0] ), .C(
        \un1_ACCUMULATOR_m[0] ), .Y(
        \un1_ACCUMULATOR.ACCUM_NEXT_iv_2[0] ));
    DFN1 \UROM.INSTR_CMD[1]  (.D(m268_0), .CLK(PCLK), .Q(
        \UROM.INSTR_CMD[1]_net_1 ));
    MX2 \un1_ACCUMULATOR_PWDATA_M[3]  (.A(\UROM.INSTR_DATA[3]_net_1 ), 
        .B(\ACCUMULATOR[3]_net_1 ), .S(USE_ACC), .Y(PWDATA_M[3]));
    DFN1 \UROM.INSTR_CMD[2]  (.D(N_59), .CLK(PCLK), .Q(
        \UROM.INSTR_CMD[2]_net_1 ));
    DFN1P0 \FSM_WITH_ONEHOT.SMADDR_1[0]  (.D(N_812_mux), .CLK(PCLK), 
        .PRE(\genblk2.RSTSYNC2_0_net_1 ), .Q(
        \FSM_WITH_ONEHOT.SMADDR_1[0]_net_1 ));
    MX2 un1_ACCUMULATOR_m167_0 (.A(N_164), .B(N_167_0), .S(
        \FSM_WITH_ONEHOT.SMADDR[3]_net_1 ), .Y(N_168_0));
    NOR3B \un1_ACCUMULATOR_PRDATA_M_m[4]  (.A(
        \UROM.INSTR_CMD[1]_net_1 ), .B(PRDATA_M[4]), .C(
        \UROM.INSTR_CMD[0]_net_1 ), .Y(\PRDATA_M_m[4] ));
    NOR2B \un1_ACCUMULATOR_ICYCLE_5_0_a3[2]  (.A(
        \un1_ACCUMULATOR.ICYCLE_5_0_a3_0[2] ), .B(N_259), .Y(
        \ICYCLE_5[2] ));
    NOR2B un1_ACCUMULATOR_m214_0 (.A(N_78_0), .B(N_289_0), .Y(
        N_292_mux));
    NOR3C \un1_PWDATA_M_1_IO_IN_m[2]  (.A(\UROM.INSTR_CMD[1]_net_1 ), 
        .B(\UROM.INSTR_CMD[0]_net_1 ), .C(IO_IN[2]), .Y(\IO_IN_m[2] ));
    NOR2A un1_ACCUMULATOR_m21_0 (.A(N_16_1), .B(
        \FSM_WITH_ONEHOT.SMADDR[6]_net_1 ), .Y(i6_mux_0));
    NOR2B un1_ACCUMULATOR_m94_0 (.A(N_294_0), .B(N_66_0), .Y(i6_mux_1));
    
endmodule


module top_m1(
       CLK_X2_5MHz,
       FRAME1N,
       FRAME1P,
       LCLKOUTN_TDC,
       LCLKOUTP_TDC,
       RX,
       SDO1N,
       SDO1P,
       SPISDI,
       LCLKINN_TDC,
       LCLKINP_TDC,
       OSC_EN,
       SPISCLKO,
       SPISDO,
       SPISS,
       TX
    );
input  CLK_X2_5MHz;
input  FRAME1N;
input  FRAME1P;
input  LCLKOUTN_TDC;
input  LCLKOUTP_TDC;
input  RX;
input  SDO1N;
input  SDO1P;
input  SPISDI;
output LCLKINN_TDC;
output LCLKINP_TDC;
output OSC_EN;
output SPISCLKO;
output SPISDO;
output SPISS;
output TX;

    wire \IO_OUT[0] , FAULT_DET, DB_DETECT, SB_CORRECT, DB_DETECT_IRAM, 
        SB_CORRECT_IRAM, INTACT, \PRDATA_S[0] , \PRDATA_S[1] , 
        \PRDATA_S[2] , \PRDATA_S[3] , \PRDATA_S[4] , \PRDATA_S[5] , 
        \PRDATA_S[6] , \PRDATA_S[7] , PSLVERR_S, PREADY_S, 
        \INREG_CH1_0_Q[0] , \INREG_CH1_0_Q[1] , \INREG_CH1_0_Q[2] , 
        \INREG_CH1_0_Q[3] , \INREG_CH1_0_Q[4] , \INREG_CH1_0_Q[5] , 
        \INREG_CH1_0_Q[6] , \INREG_CH1_0_Q[7] , \INREG_CH1_0_Q[8] , 
        \INREG_CH1_0_Q[9] , \INREG_CH1_0_Q[10] , \INREG_CH1_0_Q[11] , 
        \INREG_CH1_0_Q[12] , \INREG_CH1_0_Q[13] , \INREG_CH1_0_Q[14] , 
        \INREG_CH1_0_Q[15] , \INREG_CH1_0_Q[16] , \INREG_CH1_0_Q[17] , 
        \INREG_CH1_0_Q[18] , \INREG_CH1_0_Q[19] , \INREG_CH1_0_Q[20] , 
        \INREG_CH1_0_Q[21] , \INREG_CH1_0_Q[22] , \INREG_CH1_0_Q[23] , 
        \INREG_CH1_0_Q[24] , \INREG_CH1_0_Q[25] , \INREG_CH1_0_Q[26] , 
        \INREG_CH1_0_Q[27] , \INREG_CH1_0_Q[28] , \INREG_CH1_0_Q[29] , 
        \INREG_CH1_0_Q[30] , \INREG_CH1_0_Q[31] , CLKINT_0_Y, 
        INBUF_LVDS_2_Y, GLA, PLL_clock_0_LOCK, COREABC_0_PRESETN, 
        CoreAPB3_0_APBmslave0_PENABLE, CoreAPB3_0_APBmslave0_PWRITE, 
        COREABC_0_APB3Initiator_PSELx, 
        \COREABC_0_APB3Initiator_PADDR[0] , 
        \COREABC_0_APB3Initiator_PADDR[1] , 
        \CoreAPB3_0_APBmslave0_PADDR[2] , 
        \CoreAPB3_0_APBmslave0_PADDR[3] , 
        \CoreAPB3_0_APBmslave0_PADDR[4] , 
        \CoreAPB3_0_APBmslave0_PADDR[5] , 
        \CoreAPB3_0_APBmslave0_PADDR[6] , 
        \COREABC_0_APB3Initiator_PADDR[7] , 
        \COREABC_0_APB3Initiator_PADDR[8] , 
        \COREABC_0_APB3Initiator_PADDR[9] , 
        \COREABC_0_APB3Initiator_PADDR[10] , 
        \COREABC_0_APB3Initiator_PADDR[11] , 
        \COREABC_0_APB3Initiator_PADDR[12] , 
        \COREABC_0_APB3Initiator_PADDR[13] , 
        \COREABC_0_APB3Initiator_PADDR[14] , 
        \COREABC_0_APB3Initiator_PADDR[15] , 
        \COREABC_0_APB3Initiator_PADDR[16] , 
        \COREABC_0_APB3Initiator_PADDR[17] , 
        \COREABC_0_APB3Initiator_PADDR[18] , 
        \COREABC_0_APB3Initiator_PADDR[19] , 
        \CoreAPB3_0_APBmslave0_PWDATA[0] , 
        \CoreAPB3_0_APBmslave0_PWDATA[1] , 
        \CoreAPB3_0_APBmslave0_PWDATA[2] , 
        \CoreAPB3_0_APBmslave0_PWDATA[3] , 
        \CoreAPB3_0_APBmslave0_PWDATA[4] , 
        \CoreAPB3_0_APBmslave0_PWDATA[5] , 
        \CoreAPB3_0_APBmslave0_PWDATA[6] , 
        \CoreAPB3_0_APBmslave0_PWDATA[7] , CoreUARTapb_0_RXRDY, 
        CoreUARTapb_0_TXRDY, GND, \CoreAPB3_0_APBmslave1_PRDATA[0] , 
        \CoreAPB3_0_APBmslave1_PRDATA[1] , 
        \CoreAPB3_0_APBmslave1_PRDATA[2] , 
        \CoreAPB3_0_APBmslave1_PRDATA[3] , 
        \CoreAPB3_0_APBmslave1_PRDATA[4] , 
        \CoreAPB3_0_APBmslave1_PRDATA[5] , 
        \CoreAPB3_0_APBmslave1_PRDATA[6] , 
        \CoreAPB3_0_APBmslave1_PRDATA[7] , INBUF_LVDS_1_Y, 
        falling_edge_detector_0_shift_reg_en, \INFRAME_FIFO1_0_Q[0] , 
        \INFRAME_FIFO1_0_Q[1] , \INFRAME_FIFO1_0_Q[2] , 
        \INFRAME_FIFO1_0_Q[3] , \INFRAME_FIFO1_0_Q[4] , 
        \INFRAME_FIFO1_0_Q[5] , \INFRAME_FIFO1_0_Q[6] , 
        \INFRAME_FIFO1_0_Q[7] , \INFRAME_FIFO1_0_Q[8] , 
        \INFRAME_FIFO1_0_Q[9] , \INFRAME_FIFO1_0_Q[10] , 
        \INFRAME_FIFO1_0_Q[11] , \INFRAME_FIFO1_0_Q[12] , 
        \INFRAME_FIFO1_0_Q[13] , \INFRAME_FIFO1_0_Q[14] , 
        \INFRAME_FIFO1_0_Q[15] , \INFRAME_FIFO1_0_Q[16] , 
        \INFRAME_FIFO1_0_Q[17] , \INFRAME_FIFO1_0_Q[18] , 
        \INFRAME_FIFO1_0_Q[19] , \INFRAME_FIFO1_0_Q[20] , 
        \INFRAME_FIFO1_0_Q[21] , \INFRAME_FIFO1_0_Q[22] , 
        \INFRAME_FIFO1_0_Q[23] , \INFRAME_FIFO1_0_Q[24] , 
        \INFRAME_FIFO1_0_Q[25] , \INFRAME_FIFO1_0_Q[26] , 
        \INFRAME_FIFO1_0_Q[27] , \INFRAME_FIFO1_0_Q[28] , 
        \INFRAME_FIFO1_0_Q[29] , \INFRAME_FIFO1_0_Q[30] , 
        \INFRAME_FIFO1_0_Q[31] , \INFRAME_FIFO1_0_Q[32] , 
        \INFRAME_FIFO1_0_Q[33] , \INFRAME_FIFO1_0_Q[34] , 
        \INFRAME_FIFO1_0_Q[35] , INFRAME_FIFO1_0_EMPTY, 
        fifo_apb_bridge_0_FIFO_RE, INBUF_LVDS_0_Y, PLL_clock_0_GLB, 
        \INFRAME_FIFO1_0.WEP , N_7, N_9, N_11, N_13, N_15, N_17, N_19, 
        \PRDATA_0_iv_i[0] , CLK_X2_5MHz_c, RX_c, SPISDI_c, VCC, 
        SPISCLKO_c, SPISDO_c, SPISS_c, TX_c, 
        \CoreAPB3_0_APBmslave2_PRDATA[5] , N_57, 
        \CoreAPB3_0_APBmslave0_PRDATA[5] , CoreAPB3_0_APBmslave1_PSELx, 
        N_58, \CoreAPB3_0_APBmslave0_PRDATA[6] , 
        \CoreAPB3_0_APBmslave2_PRDATA[6] , \CoreUARTapb_0.N_15_0 , 
        \CoreAPB3_0_APBmslave0_PRDATA[3] , 
        \CoreAPB3_0_APBmslave2_PRDATA[3] , 
        \CoreAPB3_0_APBmslave0_PRDATA[2] , 
        \CoreAPB3_0_APBmslave2_PRDATA[2] , 
        \CoreAPB3_0_APBmslave0_PRDATA[1] , 
        \CoreAPB3_0_APBmslave2_PRDATA[1] , 
        \CoreAPB3_0_APBmslave0_PRDATA[0] , 
        \CoreAPB3_0_APBmslave2_PRDATA[0] , 
        \CoreAPB3_0_APBmslave0_PRDATA[4] , 
        \CoreAPB3_0_APBmslave2_PRDATA[4] , 
        \CoreAPB3_0_APBmslave0_PRDATA[7] , 
        \CoreAPB3_0_APBmslave2_PRDATA[7] , INFRAME_FIFO1_0_EMPTY_i, 
        PRESETN, \CoreAPB3_0_APBmslave0_PWDATA_0[7] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[6] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[5] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[4] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[3] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[2] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[1] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[0] , 
        \CoreAPB3_0_APBmslave0_PADDR_0[4] , 
        \CoreAPB3_0_APBmslave0_PADDR_0[3] , 
        \CoreAPB3_0_APBmslave0_PADDR_0[2] , 
        \CoreAPB3_0_APBmslave0_PADDR_1[2] ;
    
    CLKINT CLKINT_0 (.A(INBUF_LVDS_2_Y), .Y(CLKINT_0_Y));
    OUTBUF SPISCLKO_pad (.D(SPISCLKO_c), .PAD(SPISCLKO));
    BUFF \COREABC_0_PWDATA_M_RNIN4A5[5]  (.A(
        \CoreAPB3_0_APBmslave0_PWDATA[5] ), .Y(
        \CoreAPB3_0_APBmslave0_PWDATA_0[5] ));
    BUFF \COREABC_0_PWDATA_M_RNIIV95[0]  (.A(
        \CoreAPB3_0_APBmslave0_PWDATA[0] ), .Y(
        \CoreAPB3_0_APBmslave0_PWDATA_0[0] ));
    fifo_apb_bridge fifo_apb_bridge_0 (.INFRAME_FIFO1_0_Q({
        \INFRAME_FIFO1_0_Q[35] , \INFRAME_FIFO1_0_Q[34] , 
        \INFRAME_FIFO1_0_Q[33] , \INFRAME_FIFO1_0_Q[32] , 
        \INFRAME_FIFO1_0_Q[31] , \INFRAME_FIFO1_0_Q[30] , 
        \INFRAME_FIFO1_0_Q[29] , \INFRAME_FIFO1_0_Q[28] , 
        \INFRAME_FIFO1_0_Q[27] , \INFRAME_FIFO1_0_Q[26] , 
        \INFRAME_FIFO1_0_Q[25] , \INFRAME_FIFO1_0_Q[24] , 
        \INFRAME_FIFO1_0_Q[23] , \INFRAME_FIFO1_0_Q[22] , 
        \INFRAME_FIFO1_0_Q[21] , \INFRAME_FIFO1_0_Q[20] , 
        \INFRAME_FIFO1_0_Q[19] , \INFRAME_FIFO1_0_Q[18] , 
        \INFRAME_FIFO1_0_Q[17] , \INFRAME_FIFO1_0_Q[16] , 
        \INFRAME_FIFO1_0_Q[15] , \INFRAME_FIFO1_0_Q[14] , 
        \INFRAME_FIFO1_0_Q[13] , \INFRAME_FIFO1_0_Q[12] , 
        \INFRAME_FIFO1_0_Q[11] , \INFRAME_FIFO1_0_Q[10] , 
        \INFRAME_FIFO1_0_Q[9] , \INFRAME_FIFO1_0_Q[8] , 
        \INFRAME_FIFO1_0_Q[7] , \INFRAME_FIFO1_0_Q[6] , 
        \INFRAME_FIFO1_0_Q[5] , \INFRAME_FIFO1_0_Q[4] , 
        \INFRAME_FIFO1_0_Q[3] , \INFRAME_FIFO1_0_Q[2] , 
        \INFRAME_FIFO1_0_Q[1] , \INFRAME_FIFO1_0_Q[0] }), 
        .CoreAPB3_0_APBmslave2_PRDATA({
        \CoreAPB3_0_APBmslave2_PRDATA[7] , 
        \CoreAPB3_0_APBmslave2_PRDATA[6] , 
        \CoreAPB3_0_APBmslave2_PRDATA[5] , 
        \CoreAPB3_0_APBmslave2_PRDATA[4] , 
        \CoreAPB3_0_APBmslave2_PRDATA[3] , 
        \CoreAPB3_0_APBmslave2_PRDATA[2] , 
        \CoreAPB3_0_APBmslave2_PRDATA[1] , 
        \CoreAPB3_0_APBmslave2_PRDATA[0] }), 
        .CoreAPB3_0_APBmslave0_PADDR_0({
        \CoreAPB3_0_APBmslave0_PADDR_0[4] , 
        \CoreAPB3_0_APBmslave0_PADDR_0[3] , 
        \CoreAPB3_0_APBmslave0_PADDR_0[2] }), 
        .CoreAPB3_0_APBmslave0_PADDR({\CoreAPB3_0_APBmslave0_PADDR[4] , 
        \CoreAPB3_0_APBmslave0_PADDR[3] }), 
        .CoreAPB3_0_APBmslave0_PADDR_1_0(
        \CoreAPB3_0_APBmslave0_PADDR_1[2] ), 
        .COREABC_0_APB3Initiator_PADDR({
        \COREABC_0_APB3Initiator_PADDR[9] , 
        \COREABC_0_APB3Initiator_PADDR[8] }), 
        .fifo_apb_bridge_0_FIFO_RE(fifo_apb_bridge_0_FIFO_RE), 
        .INFRAME_FIFO1_0_EMPTY(INFRAME_FIFO1_0_EMPTY), 
        .CoreAPB3_0_APBmslave0_PENABLE(CoreAPB3_0_APBmslave0_PENABLE), 
        .N_58(N_58), .CoreAPB3_0_APBmslave0_PWRITE(
        CoreAPB3_0_APBmslave0_PWRITE));
    CLKINT COREABC_0_PRESETN_RNIUAJ1 (.A(PRESETN), .Y(
        COREABC_0_PRESETN));
    INBUF SPISDI_pad (.PAD(SPISDI), .Y(SPISDI_c));
    VCC VCC_i (.Y(VCC));
    CoreAPB3_Z3 CoreAPB3_0 (.CoreAPB3_0_APBmslave2_PRDATA({
        \CoreAPB3_0_APBmslave2_PRDATA[7] , 
        \CoreAPB3_0_APBmslave2_PRDATA[6] , 
        \CoreAPB3_0_APBmslave2_PRDATA[5] , 
        \CoreAPB3_0_APBmslave2_PRDATA[4] , 
        \CoreAPB3_0_APBmslave2_PRDATA[3] , 
        \CoreAPB3_0_APBmslave2_PRDATA[2] , 
        \CoreAPB3_0_APBmslave2_PRDATA[1] , 
        \CoreAPB3_0_APBmslave2_PRDATA[0] }), .PRDATA_0_iv_i_0(
        \PRDATA_0_iv_i[0] ), .CoreAPB3_0_APBmslave0_PRDATA({
        \CoreAPB3_0_APBmslave0_PRDATA[7] , 
        \CoreAPB3_0_APBmslave0_PRDATA[6] , 
        \CoreAPB3_0_APBmslave0_PRDATA[5] , 
        \CoreAPB3_0_APBmslave0_PRDATA[4] , 
        \CoreAPB3_0_APBmslave0_PRDATA[3] , 
        \CoreAPB3_0_APBmslave0_PRDATA[2] , 
        \CoreAPB3_0_APBmslave0_PRDATA[1] , 
        \CoreAPB3_0_APBmslave0_PRDATA[0] }), 
        .CoreAPB3_0_APBmslave1_PRDATA({
        \CoreAPB3_0_APBmslave1_PRDATA[7] , 
        \CoreAPB3_0_APBmslave1_PRDATA[6] , 
        \CoreAPB3_0_APBmslave1_PRDATA[5] , 
        \CoreAPB3_0_APBmslave1_PRDATA[4] , 
        \CoreAPB3_0_APBmslave1_PRDATA[3] , 
        \CoreAPB3_0_APBmslave1_PRDATA[2] , 
        \CoreAPB3_0_APBmslave1_PRDATA[1] , 
        \CoreAPB3_0_APBmslave1_PRDATA[0] }), 
        .COREABC_0_APB3Initiator_PADDR({
        \COREABC_0_APB3Initiator_PADDR[11] , 
        \COREABC_0_APB3Initiator_PADDR[10] , 
        \COREABC_0_APB3Initiator_PADDR[9] , 
        \COREABC_0_APB3Initiator_PADDR[8] }), .N_11(N_11), .N_9(N_9), 
        .N_15(N_15), .N_17(N_17), .N_19(N_19), .N_7(N_7), .N_13(N_13), 
        .COREABC_0_APB3Initiator_PSELx(COREABC_0_APB3Initiator_PSELx), 
        .N_57(N_57), .N_58(N_58), .CoreAPB3_0_APBmslave1_PSELx(
        CoreAPB3_0_APBmslave1_PSELx));
    OUTBUF TX_pad (.D(TX_c), .PAD(TX));
    PLL_clock PLL_clock_0 (.PLL_clock_0_LOCK(PLL_clock_0_LOCK), 
        .PLL_clock_0_GLB(PLL_clock_0_GLB), .CLK_X2_5MHz_c(
        CLK_X2_5MHz_c), .GLA(GLA));
    OUTBUF OSC_EN_pad (.D(VCC), .PAD(OSC_EN));
    BUFF \COREABC_0_PADDR_M_RNIUKR2[2]  (.A(
        \CoreAPB3_0_APBmslave0_PADDR[2] ), .Y(
        \CoreAPB3_0_APBmslave0_PADDR_0[2] ));
    OUTBUF_LVDS OUTBUF_LVDS_0 (.D(PLL_clock_0_GLB), .PADP(LCLKINP_TDC), 
        .PADN(LCLKINN_TDC));
    BUFF \COREABC_0_PWDATA_M_RNIO5A5[6]  (.A(
        \CoreAPB3_0_APBmslave0_PWDATA[6] ), .Y(
        \CoreAPB3_0_APBmslave0_PWDATA_0[6] ));
    INBUF RX_pad (.PAD(RX), .Y(RX_c));
    CORESPI_Z5 CORESPI_0 (.CoreAPB3_0_APBmslave0_PWDATA_0({
        \CoreAPB3_0_APBmslave0_PWDATA_0[7] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[6] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[5] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[4] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[3] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[2] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[1] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[0] }), 
        .CoreAPB3_0_APBmslave0_PWDATA({
        \CoreAPB3_0_APBmslave0_PWDATA[7] , 
        \CoreAPB3_0_APBmslave0_PWDATA[6] , 
        \CoreAPB3_0_APBmslave0_PWDATA[5] , 
        \CoreAPB3_0_APBmslave0_PWDATA[4] , 
        \CoreAPB3_0_APBmslave0_PWDATA[3] , 
        \CoreAPB3_0_APBmslave0_PWDATA[2] , 
        \CoreAPB3_0_APBmslave0_PWDATA[1] , 
        \CoreAPB3_0_APBmslave0_PWDATA[0] }), 
        .CoreAPB3_0_APBmslave0_PRDATA({
        \CoreAPB3_0_APBmslave0_PRDATA[7] , 
        \CoreAPB3_0_APBmslave0_PRDATA[6] , 
        \CoreAPB3_0_APBmslave0_PRDATA[5] , 
        \CoreAPB3_0_APBmslave0_PRDATA[4] , 
        \CoreAPB3_0_APBmslave0_PRDATA[3] , 
        \CoreAPB3_0_APBmslave0_PRDATA[2] , 
        \CoreAPB3_0_APBmslave0_PRDATA[1] , 
        \CoreAPB3_0_APBmslave0_PRDATA[0] }), 
        .CoreAPB3_0_APBmslave0_PADDR_0({
        \CoreAPB3_0_APBmslave0_PADDR_0[4] , 
        \CoreAPB3_0_APBmslave0_PADDR_0[3] , 
        \CoreAPB3_0_APBmslave0_PADDR_0[2] }), 
        .CoreAPB3_0_APBmslave0_PADDR_1_0(
        \CoreAPB3_0_APBmslave0_PADDR_1[2] ), 
        .CoreAPB3_0_APBmslave0_PADDR({\CoreAPB3_0_APBmslave0_PADDR[6] , 
        \CoreAPB3_0_APBmslave0_PADDR[5] , 
        \CoreAPB3_0_APBmslave0_PADDR[4] , 
        \CoreAPB3_0_APBmslave0_PADDR[3] }), .COREABC_0_PRESETN(
        COREABC_0_PRESETN), .GLA(GLA), .CoreAPB3_0_APBmslave0_PWRITE(
        CoreAPB3_0_APBmslave0_PWRITE), .N_15_0(\CoreUARTapb_0.N_15_0 ), 
        .N_57(N_57), .CoreAPB3_0_APBmslave0_PENABLE(
        CoreAPB3_0_APBmslave0_PENABLE), .N_58(N_58), .SPISCLKO_c(
        SPISCLKO_c), .SPISDI_c(SPISDI_c), .SPISDO_c(SPISDO_c), 
        .SPISS_c(SPISS_c));
    BUFF \COREABC_0_PWDATA_M_RNIM3A5[4]  (.A(
        \CoreAPB3_0_APBmslave0_PWDATA[4] ), .Y(
        \CoreAPB3_0_APBmslave0_PWDATA_0[4] ));
    GND GND_i (.Y(GND));
    OUTBUF SPISS_pad (.D(SPISS_c), .PAD(SPISS));
    BUFF \COREABC_0_PADDR_M_RNIUKR2_0[2]  (.A(
        \CoreAPB3_0_APBmslave0_PADDR[2] ), .Y(
        \CoreAPB3_0_APBmslave0_PADDR_1[2] ));
    INBUF_LVDS INBUF_LVDS_0 (.PADP(SDO1P), .PADN(SDO1N), .Y(
        INBUF_LVDS_0_Y));
    INFRAME_FIFO1 INFRAME_FIFO1_0 (.INFRAME_FIFO1_0_Q({
        \INFRAME_FIFO1_0_Q[35] , \INFRAME_FIFO1_0_Q[34] , 
        \INFRAME_FIFO1_0_Q[33] , \INFRAME_FIFO1_0_Q[32] , 
        \INFRAME_FIFO1_0_Q[31] , \INFRAME_FIFO1_0_Q[30] , 
        \INFRAME_FIFO1_0_Q[29] , \INFRAME_FIFO1_0_Q[28] , 
        \INFRAME_FIFO1_0_Q[27] , \INFRAME_FIFO1_0_Q[26] , 
        \INFRAME_FIFO1_0_Q[25] , \INFRAME_FIFO1_0_Q[24] , 
        \INFRAME_FIFO1_0_Q[23] , \INFRAME_FIFO1_0_Q[22] , 
        \INFRAME_FIFO1_0_Q[21] , \INFRAME_FIFO1_0_Q[20] , 
        \INFRAME_FIFO1_0_Q[19] , \INFRAME_FIFO1_0_Q[18] , 
        \INFRAME_FIFO1_0_Q[17] , \INFRAME_FIFO1_0_Q[16] , 
        \INFRAME_FIFO1_0_Q[15] , \INFRAME_FIFO1_0_Q[14] , 
        \INFRAME_FIFO1_0_Q[13] , \INFRAME_FIFO1_0_Q[12] , 
        \INFRAME_FIFO1_0_Q[11] , \INFRAME_FIFO1_0_Q[10] , 
        \INFRAME_FIFO1_0_Q[9] , \INFRAME_FIFO1_0_Q[8] , 
        \INFRAME_FIFO1_0_Q[7] , \INFRAME_FIFO1_0_Q[6] , 
        \INFRAME_FIFO1_0_Q[5] , \INFRAME_FIFO1_0_Q[4] , 
        \INFRAME_FIFO1_0_Q[3] , \INFRAME_FIFO1_0_Q[2] , 
        \INFRAME_FIFO1_0_Q[1] , \INFRAME_FIFO1_0_Q[0] }), 
        .INREG_CH1_0_Q({\INREG_CH1_0_Q[31] , \INREG_CH1_0_Q[30] , 
        \INREG_CH1_0_Q[29] , \INREG_CH1_0_Q[28] , \INREG_CH1_0_Q[27] , 
        \INREG_CH1_0_Q[26] , \INREG_CH1_0_Q[25] , \INREG_CH1_0_Q[24] , 
        \INREG_CH1_0_Q[23] , \INREG_CH1_0_Q[22] , \INREG_CH1_0_Q[21] , 
        \INREG_CH1_0_Q[20] , \INREG_CH1_0_Q[19] , \INREG_CH1_0_Q[18] , 
        \INREG_CH1_0_Q[17] , \INREG_CH1_0_Q[16] , \INREG_CH1_0_Q[15] , 
        \INREG_CH1_0_Q[14] , \INREG_CH1_0_Q[13] , \INREG_CH1_0_Q[12] , 
        \INREG_CH1_0_Q[11] , \INREG_CH1_0_Q[10] , \INREG_CH1_0_Q[9] , 
        \INREG_CH1_0_Q[8] , \INREG_CH1_0_Q[7] , \INREG_CH1_0_Q[6] , 
        \INREG_CH1_0_Q[5] , \INREG_CH1_0_Q[4] , \INREG_CH1_0_Q[3] , 
        \INREG_CH1_0_Q[2] , \INREG_CH1_0_Q[1] , \INREG_CH1_0_Q[0] }), 
        .fifo_apb_bridge_0_FIFO_RE(fifo_apb_bridge_0_FIFO_RE), 
        .INFRAME_FIFO1_0_EMPTY(INFRAME_FIFO1_0_EMPTY), 
        .INFRAME_FIFO1_0_EMPTY_i(INFRAME_FIFO1_0_EMPTY_i), .WEP(
        \INFRAME_FIFO1_0.WEP ), .CLKINT_0_Y(CLKINT_0_Y), 
        .COREABC_0_PRESETN(COREABC_0_PRESETN), .GLA(GLA));
    INREG_CH1 INREG_CH1_0 (.INREG_CH1_0_Q({\INREG_CH1_0_Q[31] , 
        \INREG_CH1_0_Q[30] , \INREG_CH1_0_Q[29] , \INREG_CH1_0_Q[28] , 
        \INREG_CH1_0_Q[27] , \INREG_CH1_0_Q[26] , \INREG_CH1_0_Q[25] , 
        \INREG_CH1_0_Q[24] , \INREG_CH1_0_Q[23] , \INREG_CH1_0_Q[22] , 
        \INREG_CH1_0_Q[21] , \INREG_CH1_0_Q[20] , \INREG_CH1_0_Q[19] , 
        \INREG_CH1_0_Q[18] , \INREG_CH1_0_Q[17] , \INREG_CH1_0_Q[16] , 
        \INREG_CH1_0_Q[15] , \INREG_CH1_0_Q[14] , \INREG_CH1_0_Q[13] , 
        \INREG_CH1_0_Q[12] , \INREG_CH1_0_Q[11] , \INREG_CH1_0_Q[10] , 
        \INREG_CH1_0_Q[9] , \INREG_CH1_0_Q[8] , \INREG_CH1_0_Q[7] , 
        \INREG_CH1_0_Q[6] , \INREG_CH1_0_Q[5] , \INREG_CH1_0_Q[4] , 
        \INREG_CH1_0_Q[3] , \INREG_CH1_0_Q[2] , \INREG_CH1_0_Q[1] , 
        \INREG_CH1_0_Q[0] }), .INBUF_LVDS_0_Y(INBUF_LVDS_0_Y), 
        .COREABC_0_PRESETN(COREABC_0_PRESETN), .CLKINT_0_Y(CLKINT_0_Y), 
        .falling_edge_detector_0_shift_reg_en(
        falling_edge_detector_0_shift_reg_en));
    falling_edge_detector_32s falling_edge_detector_0 (
        .COREABC_0_PRESETN(COREABC_0_PRESETN), .CLKINT_0_Y(CLKINT_0_Y), 
        .WEP(\INFRAME_FIFO1_0.WEP ), .INBUF_LVDS_1_Y(INBUF_LVDS_1_Y), 
        .falling_edge_detector_0_shift_reg_en(
        falling_edge_detector_0_shift_reg_en));
    top_m1_CoreUARTapb_0_CoreUARTapb_Z6 CoreUARTapb_0 (
        .CoreAPB3_0_APBmslave0_PWDATA_0({
        \CoreAPB3_0_APBmslave0_PWDATA_0[7] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[6] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[5] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[4] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[3] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[2] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[1] , 
        \CoreAPB3_0_APBmslave0_PWDATA_0[0] }), 
        .CoreAPB3_0_APBmslave1_PRDATA({
        \CoreAPB3_0_APBmslave1_PRDATA[7] , 
        \CoreAPB3_0_APBmslave1_PRDATA[6] , 
        \CoreAPB3_0_APBmslave1_PRDATA[5] , 
        \CoreAPB3_0_APBmslave1_PRDATA[4] , 
        \CoreAPB3_0_APBmslave1_PRDATA[3] , 
        \CoreAPB3_0_APBmslave1_PRDATA[2] , 
        \CoreAPB3_0_APBmslave1_PRDATA[1] , 
        \CoreAPB3_0_APBmslave1_PRDATA[0] }), 
        .CoreAPB3_0_APBmslave0_PADDR({\CoreAPB3_0_APBmslave0_PADDR[4] , 
        \CoreAPB3_0_APBmslave0_PADDR[3] }), 
        .CoreAPB3_0_APBmslave0_PADDR_0({
        \CoreAPB3_0_APBmslave0_PADDR_0[4] , 
        \CoreAPB3_0_APBmslave0_PADDR_0[3] , 
        \CoreAPB3_0_APBmslave0_PADDR_0[2] }), 
        .CoreAPB3_0_APBmslave0_PADDR_1_0(
        \CoreAPB3_0_APBmslave0_PADDR_1[2] ), .TX_c(TX_c), .RX_c(RX_c), 
        .COREABC_0_PRESETN(COREABC_0_PRESETN), .GLA(GLA), 
        .CoreUARTapb_0_RXRDY(CoreUARTapb_0_RXRDY), .N_15_0(
        \CoreUARTapb_0.N_15_0 ), .CoreUARTapb_0_TXRDY(
        CoreUARTapb_0_TXRDY), .CoreAPB3_0_APBmslave1_PSELx(
        CoreAPB3_0_APBmslave1_PSELx), .CoreAPB3_0_APBmslave0_PENABLE(
        CoreAPB3_0_APBmslave0_PENABLE), .CoreAPB3_0_APBmslave0_PWRITE(
        CoreAPB3_0_APBmslave0_PWRITE));
    INBUF CLK_X2_5MHz_pad (.PAD(CLK_X2_5MHz), .Y(CLK_X2_5MHz_c));
    BUFF \COREABC_0_PADDR_M_RNIVLR2[3]  (.A(
        \CoreAPB3_0_APBmslave0_PADDR[3] ), .Y(
        \CoreAPB3_0_APBmslave0_PADDR_0[3] ));
    BUFF \COREABC_0_PWDATA_M_RNIJ0A5[1]  (.A(
        \CoreAPB3_0_APBmslave0_PWDATA[1] ), .Y(
        \CoreAPB3_0_APBmslave0_PWDATA_0[1] ));
    BUFF \COREABC_0_PWDATA_M_RNIK1A5[2]  (.A(
        \CoreAPB3_0_APBmslave0_PWDATA[2] ), .Y(
        \CoreAPB3_0_APBmslave0_PWDATA_0[2] ));
    top_m1_COREABC_0_COREABC_Z1 COREABC_0 (.PCLK(GLA), .NSYSRESET(
        PLL_clock_0_LOCK), .PRESETN(PRESETN), .PENABLE_M(
        CoreAPB3_0_APBmslave0_PENABLE), .PWRITE_M(
        CoreAPB3_0_APBmslave0_PWRITE), .PSEL_M(
        COREABC_0_APB3Initiator_PSELx), .PADDR_M({
        \COREABC_0_APB3Initiator_PADDR[19] , 
        \COREABC_0_APB3Initiator_PADDR[18] , 
        \COREABC_0_APB3Initiator_PADDR[17] , 
        \COREABC_0_APB3Initiator_PADDR[16] , 
        \COREABC_0_APB3Initiator_PADDR[15] , 
        \COREABC_0_APB3Initiator_PADDR[14] , 
        \COREABC_0_APB3Initiator_PADDR[13] , 
        \COREABC_0_APB3Initiator_PADDR[12] , 
        \COREABC_0_APB3Initiator_PADDR[11] , 
        \COREABC_0_APB3Initiator_PADDR[10] , 
        \COREABC_0_APB3Initiator_PADDR[9] , 
        \COREABC_0_APB3Initiator_PADDR[8] , 
        \COREABC_0_APB3Initiator_PADDR[7] , 
        \CoreAPB3_0_APBmslave0_PADDR[6] , 
        \CoreAPB3_0_APBmslave0_PADDR[5] , 
        \CoreAPB3_0_APBmslave0_PADDR[4] , 
        \CoreAPB3_0_APBmslave0_PADDR[3] , 
        \CoreAPB3_0_APBmslave0_PADDR[2] , 
        \COREABC_0_APB3Initiator_PADDR[1] , 
        \COREABC_0_APB3Initiator_PADDR[0] }), .PWDATA_M({
        \CoreAPB3_0_APBmslave0_PWDATA[7] , 
        \CoreAPB3_0_APBmslave0_PWDATA[6] , 
        \CoreAPB3_0_APBmslave0_PWDATA[5] , 
        \CoreAPB3_0_APBmslave0_PWDATA[4] , 
        \CoreAPB3_0_APBmslave0_PWDATA[3] , 
        \CoreAPB3_0_APBmslave0_PWDATA[2] , 
        \CoreAPB3_0_APBmslave0_PWDATA[1] , 
        \CoreAPB3_0_APBmslave0_PWDATA[0] }), .PRDATA_M({N_7, N_9, N_11, 
        N_13, N_15, N_17, N_19, \PRDATA_0_iv_i[0] }), .PREADY_M(VCC), 
        .PSLVERR_M(GND), .IO_IN({GND, GND, INFRAME_FIFO1_0_EMPTY_i, 
        CoreUARTapb_0_TXRDY, CoreUARTapb_0_RXRDY}), .IO_OUT({
        \IO_OUT[0] }), .FAULT_DET(FAULT_DET), .DB_DETECT(DB_DETECT), 
        .SB_CORRECT(SB_CORRECT), .DB_DETECT_IRAM(DB_DETECT_IRAM), 
        .SB_CORRECT_IRAM(SB_CORRECT_IRAM), .INTREQ(GND), .INTACT(
        INTACT), .INITDATVAL(GND), .INITDONE(VCC), .INITADDR({GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND}), .INITDATA({GND, 
        GND, GND, GND, GND, GND, GND, GND, GND}), .PSEL_S(GND), 
        .PENABLE_S(GND), .PWRITE_S(GND), .PADDR_S({GND, GND, GND, GND, 
        GND, GND, GND, GND}), .PWDATA_S({GND, GND, GND, GND, GND, GND, 
        GND, GND}), .PRDATA_S({\PRDATA_S[7] , \PRDATA_S[6] , 
        \PRDATA_S[5] , \PRDATA_S[4] , \PRDATA_S[3] , \PRDATA_S[2] , 
        \PRDATA_S[1] , \PRDATA_S[0] }), .PSLVERR_S(PSLVERR_S), 
        .PREADY_S(PREADY_S));
    OUTBUF SPISDO_pad (.D(SPISDO_c), .PAD(SPISDO));
    INBUF_LVDS INBUF_LVDS_1 (.PADP(FRAME1P), .PADN(FRAME1N), .Y(
        INBUF_LVDS_1_Y));
    BUFF \COREABC_0_PWDATA_M_RNIL2A5[3]  (.A(
        \CoreAPB3_0_APBmslave0_PWDATA[3] ), .Y(
        \CoreAPB3_0_APBmslave0_PWDATA_0[3] ));
    BUFF \COREABC_0_PWDATA_M_RNIP6A5[7]  (.A(
        \CoreAPB3_0_APBmslave0_PWDATA[7] ), .Y(
        \CoreAPB3_0_APBmslave0_PWDATA_0[7] ));
    INBUF_LVDS INBUF_LVDS_2 (.PADP(LCLKOUTN_TDC), .PADN(LCLKOUTP_TDC), 
        .Y(INBUF_LVDS_2_Y));
    BUFF \COREABC_0_PADDR_M_RNI0NR2[4]  (.A(
        \CoreAPB3_0_APBmslave0_PADDR[4] ), .Y(
        \CoreAPB3_0_APBmslave0_PADDR_0[4] ));
    
endmodule
