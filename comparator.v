////////////////////////////////////////////////////////////////////////////////
// Copyright (c) 1995-2008 Xilinx, Inc.  All rights reserved.
////////////////////////////////////////////////////////////////////////////////
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /    Vendor: Xilinx 
// \   \   \/     Version : 10.1
//  \   \         Application : sch2verilog
//  /   /         Filename : comparator.vf
// /___/   /\     Timestamp : 02/12/2026 02:11:34
// \   \  /  \ 
//  \___\/\___\ 
//
//Command: C:\Xilinx\10.1\ISE\bin\nt\unwrapped\sch2verilog.exe -intstyle ise -family virtex2p -w "C:/Documents and Settings/student/EE533_lab3/comparator.sch" comparator.vf
//Design Name: comparator
//Device: virtex2p
//Purpose:
//    This verilog netlist is translated from an ECS schematic.It can be 
//    synthesized and simulated, but it should not be modified. 
//
`timescale 1ns / 1ps

module AND7_MXILINX_comparator(I0, 
                               I1, 
                               I2, 
                               I3, 
                               I4, 
                               I5, 
                               I6, 
                               O);

    input I0;
    input I1;
    input I2;
    input I3;
    input I4;
    input I5;
    input I6;
   output O;
   
   wire I36;
   wire O_DUMMY;
   
   assign O = O_DUMMY;
   AND4 I_36_69 (.I0(I3), 
                 .I1(I4), 
                 .I2(I5), 
                 .I3(I6), 
                 .O(I36));
   AND4 I_36_85 (.I0(I0), 
                 .I1(I1), 
                 .I2(I2), 
                 .I3(I36), 
                 .O(O_DUMMY));
   FMAP I_36_98 (.I1(I0), 
                 .I2(I1), 
                 .I3(I2), 
                 .I4(I36), 
                 .O(O_DUMMY));
   // synthesis attribute RLOC of I_36_98 is "X0Y0"
   FMAP I_36_110 (.I1(I3), 
                  .I2(I4), 
                  .I3(I5), 
                  .I4(I6), 
                  .O(I36));
   // synthesis attribute RLOC of I_36_110 is "X0Y0"
endmodule
`timescale 1ns / 1ps

module COMP8_MXILINX_comparator(A, 
                                B, 
                                EQ);

    input [7:0] A;
    input [7:0] B;
   output EQ;
   
   wire AB0;
   wire AB1;
   wire AB2;
   wire AB3;
   wire AB4;
   wire AB5;
   wire AB6;
   wire AB7;
   wire AB03;
   wire AB47;
   
   AND4 I_36_32 (.I0(AB7), 
                 .I1(AB6), 
                 .I2(AB5), 
                 .I3(AB4), 
                 .O(AB47));
   XNOR2 I_36_33 (.I0(B[6]), 
                  .I1(A[6]), 
                  .O(AB6));
   XNOR2 I_36_34 (.I0(B[7]), 
                  .I1(A[7]), 
                  .O(AB7));
   XNOR2 I_36_35 (.I0(B[5]), 
                  .I1(A[5]), 
                  .O(AB5));
   XNOR2 I_36_36 (.I0(B[4]), 
                  .I1(A[4]), 
                  .O(AB4));
   AND4 I_36_41 (.I0(AB3), 
                 .I1(AB2), 
                 .I2(AB1), 
                 .I3(AB0), 
                 .O(AB03));
   XNOR2 I_36_42 (.I0(B[2]), 
                  .I1(A[2]), 
                  .O(AB2));
   XNOR2 I_36_43 (.I0(B[3]), 
                  .I1(A[3]), 
                  .O(AB3));
   XNOR2 I_36_44 (.I0(B[1]), 
                  .I1(A[1]), 
                  .O(AB1));
   XNOR2 I_36_45 (.I0(B[0]), 
                  .I1(A[0]), 
                  .O(AB0));
   AND2 I_36_50 (.I0(AB47), 
                 .I1(AB03), 
                 .O(EQ));
endmodule
`timescale 1ns / 1ps

module comparator(a, 
                  amask, 
                  b, 
                  match);

    input [55:0] a;
    input [6:0] amask;
    input [55:0] b;
   output match;
   
   wire XLXN_3;
   wire XLXN_7;
   wire XLXN_11;
   wire XLXN_15;
   wire XLXN_23;
   wire XLXN_27;
   wire XLXN_31;
   wire XLXN_33;
   wire XLXN_34;
   wire XLXN_35;
   wire XLXN_36;
   wire XLXN_37;
   wire XLXN_38;
   wire XLXN_39;
   
   COMP8_MXILINX_comparator XLXI_1 (.A(a[55:48]), 
                                    .B(b[55:48]), 
                                    .EQ(XLXN_3));
   // synthesis attribute HU_SET of XLXI_1 is "XLXI_1_0"
   OR2B1 XLXI_4 (.I0(amask[6]), 
                 .I1(XLXN_3), 
                 .O(XLXN_33));
   COMP8_MXILINX_comparator XLXI_5 (.A(a[47:40]), 
                                    .B(b[47:40]), 
                                    .EQ(XLXN_7));
   // synthesis attribute HU_SET of XLXI_5 is "XLXI_5_1"
   OR2B1 XLXI_6 (.I0(amask[5]), 
                 .I1(XLXN_7), 
                 .O(XLXN_34));
   COMP8_MXILINX_comparator XLXI_7 (.A(a[39:32]), 
                                    .B(b[39:32]), 
                                    .EQ(XLXN_11));
   // synthesis attribute HU_SET of XLXI_7 is "XLXI_7_2"
   OR2B1 XLXI_8 (.I0(amask[4]), 
                 .I1(XLXN_11), 
                 .O(XLXN_35));
   COMP8_MXILINX_comparator XLXI_9 (.A(a[31:24]), 
                                    .B(b[31:24]), 
                                    .EQ(XLXN_15));
   // synthesis attribute HU_SET of XLXI_9 is "XLXI_9_3"
   OR2B1 XLXI_10 (.I0(amask[3]), 
                  .I1(XLXN_15), 
                  .O(XLXN_36));
   COMP8_MXILINX_comparator XLXI_13 (.A(a[23:16]), 
                                     .B(b[23:16]), 
                                     .EQ(XLXN_23));
   // synthesis attribute HU_SET of XLXI_13 is "XLXI_13_4"
   OR2B1 XLXI_14 (.I0(amask[2]), 
                  .I1(XLXN_23), 
                  .O(XLXN_37));
   COMP8_MXILINX_comparator XLXI_15 (.A(a[15:8]), 
                                     .B(b[15:8]), 
                                     .EQ(XLXN_27));
   // synthesis attribute HU_SET of XLXI_15 is "XLXI_15_5"
   OR2B1 XLXI_16 (.I0(amask[1]), 
                  .I1(XLXN_27), 
                  .O(XLXN_38));
   COMP8_MXILINX_comparator XLXI_17 (.A(a[7:0]), 
                                     .B(b[7:0]), 
                                     .EQ(XLXN_31));
   // synthesis attribute HU_SET of XLXI_17 is "XLXI_17_6"
   OR2B1 XLXI_18 (.I0(amask[0]), 
                  .I1(XLXN_31), 
                  .O(XLXN_39));
   AND7_MXILINX_comparator XLXI_19 (.I0(XLXN_39), 
                                    .I1(XLXN_38), 
                                    .I2(XLXN_37), 
                                    .I3(XLXN_36), 
                                    .I4(XLXN_35), 
                                    .I5(XLXN_34), 
                                    .I6(XLXN_33), 
                                    .O(match));
   // synthesis attribute HU_SET of XLXI_19 is "XLXI_19_7"
endmodule
