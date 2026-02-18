////////////////////////////////////////////////////////////////////////////////
// Copyright (c) 1995-2008 Xilinx, Inc.  All rights reserved.
////////////////////////////////////////////////////////////////////////////////
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /    Vendor: Xilinx 
// \   \   \/     Version : 10.1
//  \   \         Application : sch2verilog
//  /   /         Filename : detect7B.vf
// /___/   /\     Timestamp : 02/12/2026 02:11:37
// \   \  /  \ 
//  \___\/\___\ 
//
//Command: C:\Xilinx\10.1\ISE\bin\nt\unwrapped\sch2verilog.exe -intstyle ise -family virtex2p -w "C:/Documents and Settings/student/EE533_lab3/detect7B.sch" detect7B.vf
//Design Name: detect7B
//Device: virtex2p
//Purpose:
//    This verilog netlist is translated from an ECS schematic.It can be 
//    synthesized and simulated, but it should not be modified. 
//
`timescale 1ns / 1ps

module detect7B(ce, 
                clk, 
                hwregA, 
                match_en, 
                mrst, 
                pipe1, 
                match, 
                pipe0);

    input ce;
    input clk;
    input [63:0] hwregA;
    input match_en;
    input mrst;
    input [71:0] pipe1;
   output match;
   output [71:0] pipe0;
   
   wire [111:0] XLXN_1;
   wire XLXN_7;
   wire XLXN_11;
   wire XLXN_14;
   wire match_DUMMY;
   wire [71:0] pipe0_DUMMY;
   
   assign match = match_DUMMY;
   assign pipe0[71:0] = pipe0_DUMMY[71:0];
   busmerge XLXI_1 (.da(pipe0_DUMMY[47:0]), 
                    .db(pipe1[63:0]), 
                    .q(XLXN_1[111:0]));
   reg9B XLXI_2 (.ce(ce), 
                 .clk(clk), 
                 .clr(XLXN_14), 
                 .d(pipe1[71:0]), 
                 .q(pipe0_DUMMY[71:0]));
   wordmatch XLXI_3 (.datacomp(hwregA[55:0]), 
                     .datain(XLXN_1[111:0]), 
                     .wildcard(hwregA[62:56]), 
                     .match(XLXN_7));
   FD XLXI_4 (.C(clk), 
              .D(mrst), 
              .Q(XLXN_14));
   defparam XLXI_4.INIT = 1'b0;
   FDCE XLXI_5 (.C(clk), 
                .CE(XLXN_11), 
                .CLR(XLXN_14), 
                .D(XLXN_11), 
                .Q(match_DUMMY));
   defparam XLXI_5.INIT = 1'b0;
   AND3B1 XLXI_6 (.I0(match_DUMMY), 
                  .I1(match_en), 
                  .I2(XLXN_7), 
                  .O(XLXN_11));
endmodule
