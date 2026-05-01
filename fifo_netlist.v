/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : T-2022.03-SP5
// Date      : Fri May  1 08:39:57 2026
/////////////////////////////////////////////////////////////


module fifo ( clk_i, rst_i, wr_en_i, wdata_i, rd_en_i, rdata_o, full_o, 
        empty_o, error_o );
  input [7:0] wdata_i;
  output [7:0] rdata_o;
  input clk_i, rst_i, wr_en_i, rd_en_i;
  output full_o, empty_o, error_o;
  wire   N23, \wr_ptr[0] , wr_toggle_f, rd_toggle_f, \fifo[15][7] ,
         \fifo[15][6] , \fifo[15][5] , \fifo[15][4] , \fifo[15][3] ,
         \fifo[15][2] , \fifo[15][1] , \fifo[15][0] , \fifo[14][7] ,
         \fifo[14][6] , \fifo[14][5] , \fifo[14][4] , \fifo[14][3] ,
         \fifo[14][2] , \fifo[14][1] , \fifo[14][0] , \fifo[13][7] ,
         \fifo[13][6] , \fifo[13][5] , \fifo[13][4] , \fifo[13][3] ,
         \fifo[13][2] , \fifo[13][1] , \fifo[13][0] , \fifo[12][7] ,
         \fifo[12][6] , \fifo[12][5] , \fifo[12][4] , \fifo[12][3] ,
         \fifo[12][2] , \fifo[12][1] , \fifo[12][0] , \fifo[11][7] ,
         \fifo[11][6] , \fifo[11][5] , \fifo[11][4] , \fifo[11][3] ,
         \fifo[11][2] , \fifo[11][1] , \fifo[11][0] , \fifo[10][7] ,
         \fifo[10][6] , \fifo[10][5] , \fifo[10][4] , \fifo[10][3] ,
         \fifo[10][2] , \fifo[10][1] , \fifo[10][0] , \fifo[9][7] ,
         \fifo[9][6] , \fifo[9][5] , \fifo[9][4] , \fifo[9][3] , \fifo[9][2] ,
         \fifo[9][1] , \fifo[9][0] , \fifo[8][7] , \fifo[8][6] , \fifo[8][5] ,
         \fifo[8][4] , \fifo[8][3] , \fifo[8][2] , \fifo[8][1] , \fifo[8][0] ,
         \fifo[7][7] , \fifo[7][6] , \fifo[7][5] , \fifo[7][4] , \fifo[7][3] ,
         \fifo[7][2] , \fifo[7][1] , \fifo[7][0] , \fifo[6][7] , \fifo[6][6] ,
         \fifo[6][5] , \fifo[6][4] , \fifo[6][3] , \fifo[6][2] , \fifo[6][1] ,
         \fifo[6][0] , \fifo[5][7] , \fifo[5][6] , \fifo[5][5] , \fifo[5][4] ,
         \fifo[5][3] , \fifo[5][2] , \fifo[5][1] , \fifo[5][0] , \fifo[4][7] ,
         \fifo[4][6] , \fifo[4][5] , \fifo[4][4] , \fifo[4][3] , \fifo[4][2] ,
         \fifo[4][1] , \fifo[4][0] , \fifo[3][7] , \fifo[3][6] , \fifo[3][5] ,
         \fifo[3][4] , \fifo[3][3] , \fifo[3][2] , \fifo[3][1] , \fifo[3][0] ,
         \fifo[2][7] , \fifo[2][6] , \fifo[2][5] , \fifo[2][4] , \fifo[2][3] ,
         \fifo[2][2] , \fifo[2][1] , \fifo[2][0] , \fifo[1][7] , \fifo[1][6] ,
         \fifo[1][5] , \fifo[1][4] , \fifo[1][3] , \fifo[1][2] , \fifo[1][1] ,
         \fifo[1][0] , \fifo[0][7] , \fifo[0][6] , \fifo[0][5] , \fifo[0][4] ,
         \fifo[0][3] , \fifo[0][2] , \fifo[0][1] , \fifo[0][0] , n31, n32, n33,
         n95, n102, n103, n104, n105, n106, n107, n108, n109, n110, n111, n112,
         n113, n114, n115, n116, n117, n118, n119, n120, n121, n122, n123,
         n124, n125, n126, n127, n128, n129, n130, n131, n132, n133, n134,
         n135, n136, n137, n138, n139, n140, n141, n142, n143, n144, n145,
         n146, n147, n148, n149, n150, n151, n152, n153, n154, n155, n156,
         n157, n158, n159, n160, n161, n162, n163, n164, n165, n166, n167,
         n168, n169, n170, n171, n172, n173, n174, n175, n176, n177, n178,
         n179, n180, n181, n182, n183, n184, n185, n186, n187, n188, n189,
         n190, n191, n192, n193, n194, n195, n196, n197, n198, n199, n200,
         n201, n202, n203, n204, n205, n206, n207, n208, n209, n210, n211,
         n212, n213, n214, n215, n216, n217, n218, n219, n220, n221, n222,
         n223, n224, n225, n226, n227, n228, n229, n230, n231, n232, n233,
         n234, n235, n236, n237, n238, n239, n240, n241, n242, n243, n244,
         n245, n246, n247, n248, n251, n557, n558, n559, n560, n561, n562,
         n563, n564, n565, n566, n567, n568, n569, n570, n571, n572, n573,
         n574, n575, n576, n577, n578, n579, n580, n581, n582, n583, n584,
         n585, n586, n587, n588, n589, n590, n591, n592, n593, n594, n595,
         n596, n597, n598, n599, n600, n601, n602, n603, n604, n605, n606,
         n607, n608, n609, n610, n611, n612, n613, n614, n615, n616, n617,
         n618, n619, n620, n621, n622, n623, n624, n625, n626, n627, n628,
         n629, n630, n631, n632, n633, n634, n635, n636, n637, n638, n639,
         n640, n641, n642, n643, n644, n645, n646, n647, n648, n649, n650,
         n651, n652, n653, n654, n655, n656, n657, n658, n659, n660, n661,
         n662, n663, n664, n665, n666, n667, n668, n669, n670, n671, n672,
         n673, n674, n675, n676, n677, n678, n679, n680, n681, n682, n683,
         n684, n685, n686, n687, n688, n689, n690, n691, n692, n693, n694,
         n695, n696, n697, n698, n699, n700, n701, n702, n703, n704, n705,
         n706, n707, n708, n709, n710, n711, n712, n713, n714, n715, n716,
         n717, n718, n719, n720, n721, n722, n723, n724, n725;

  DFFX1_RVT wr_toggle_f_reg ( .D(n238), .CLK(clk_i), .Q(wr_toggle_f), .QN(n725) );
  DFFX1_RVT \rd_ptr_reg[2]  ( .D(n243), .CLK(clk_i), .Q(n723), .QN(n248) );
  DFFX1_RVT \rd_ptr_reg[3]  ( .D(n242), .CLK(clk_i), .Q(n715), .QN(n251) );
  DFFX1_RVT rd_toggle_f_reg ( .D(n241), .CLK(clk_i), .Q(rd_toggle_f), .QN(n724) );
  DFFX1_RVT \rdata_o_reg[7]  ( .D(n237), .CLK(clk_i), .Q(rdata_o[7]) );
  DFFX1_RVT \rdata_o_reg[6]  ( .D(n236), .CLK(clk_i), .Q(rdata_o[6]) );
  DFFX1_RVT \rdata_o_reg[5]  ( .D(n235), .CLK(clk_i), .Q(rdata_o[5]) );
  DFFX1_RVT \rdata_o_reg[4]  ( .D(n234), .CLK(clk_i), .Q(rdata_o[4]) );
  DFFX1_RVT \rdata_o_reg[3]  ( .D(n233), .CLK(clk_i), .Q(rdata_o[3]) );
  DFFX1_RVT \rdata_o_reg[2]  ( .D(n232), .CLK(clk_i), .Q(rdata_o[2]) );
  DFFX1_RVT \rdata_o_reg[1]  ( .D(n231), .CLK(clk_i), .Q(rdata_o[1]) );
  DFFX1_RVT \rdata_o_reg[0]  ( .D(n230), .CLK(clk_i), .Q(rdata_o[0]) );
  DFFX1_RVT \fifo_reg[15][7]  ( .D(n229), .CLK(clk_i), .Q(\fifo[15][7] ) );
  DFFX1_RVT \fifo_reg[15][6]  ( .D(n228), .CLK(clk_i), .Q(\fifo[15][6] ) );
  DFFX1_RVT \fifo_reg[15][5]  ( .D(n227), .CLK(clk_i), .Q(\fifo[15][5] ) );
  DFFX1_RVT \fifo_reg[15][4]  ( .D(n226), .CLK(clk_i), .Q(\fifo[15][4] ) );
  DFFX1_RVT \fifo_reg[15][3]  ( .D(n225), .CLK(clk_i), .Q(\fifo[15][3] ) );
  DFFX1_RVT \fifo_reg[15][2]  ( .D(n224), .CLK(clk_i), .Q(\fifo[15][2] ) );
  DFFX1_RVT \fifo_reg[15][1]  ( .D(n223), .CLK(clk_i), .Q(\fifo[15][1] ) );
  DFFX1_RVT \fifo_reg[15][0]  ( .D(n222), .CLK(clk_i), .Q(\fifo[15][0] ) );
  DFFX1_RVT \fifo_reg[14][7]  ( .D(n221), .CLK(clk_i), .Q(\fifo[14][7] ) );
  DFFX1_RVT \fifo_reg[14][6]  ( .D(n220), .CLK(clk_i), .Q(\fifo[14][6] ) );
  DFFX1_RVT \fifo_reg[14][5]  ( .D(n219), .CLK(clk_i), .Q(\fifo[14][5] ) );
  DFFX1_RVT \fifo_reg[14][4]  ( .D(n218), .CLK(clk_i), .Q(\fifo[14][4] ) );
  DFFX1_RVT \fifo_reg[14][3]  ( .D(n217), .CLK(clk_i), .Q(\fifo[14][3] ) );
  DFFX1_RVT \fifo_reg[14][2]  ( .D(n216), .CLK(clk_i), .Q(\fifo[14][2] ) );
  DFFX1_RVT \fifo_reg[14][1]  ( .D(n215), .CLK(clk_i), .Q(\fifo[14][1] ) );
  DFFX1_RVT \fifo_reg[14][0]  ( .D(n214), .CLK(clk_i), .Q(\fifo[14][0] ) );
  DFFX1_RVT \fifo_reg[13][7]  ( .D(n213), .CLK(clk_i), .Q(\fifo[13][7] ) );
  DFFX1_RVT \fifo_reg[13][6]  ( .D(n212), .CLK(clk_i), .Q(\fifo[13][6] ) );
  DFFX1_RVT \fifo_reg[13][5]  ( .D(n211), .CLK(clk_i), .Q(\fifo[13][5] ) );
  DFFX1_RVT \fifo_reg[13][4]  ( .D(n210), .CLK(clk_i), .Q(\fifo[13][4] ) );
  DFFX1_RVT \fifo_reg[13][3]  ( .D(n209), .CLK(clk_i), .Q(\fifo[13][3] ) );
  DFFX1_RVT \fifo_reg[13][2]  ( .D(n208), .CLK(clk_i), .Q(\fifo[13][2] ) );
  DFFX1_RVT \fifo_reg[13][1]  ( .D(n207), .CLK(clk_i), .Q(\fifo[13][1] ) );
  DFFX1_RVT \fifo_reg[13][0]  ( .D(n206), .CLK(clk_i), .Q(\fifo[13][0] ) );
  DFFX1_RVT \fifo_reg[12][7]  ( .D(n205), .CLK(clk_i), .Q(\fifo[12][7] ) );
  DFFX1_RVT \fifo_reg[12][6]  ( .D(n204), .CLK(clk_i), .Q(\fifo[12][6] ) );
  DFFX1_RVT \fifo_reg[12][5]  ( .D(n203), .CLK(clk_i), .Q(\fifo[12][5] ) );
  DFFX1_RVT \fifo_reg[12][4]  ( .D(n202), .CLK(clk_i), .Q(\fifo[12][4] ) );
  DFFX1_RVT \fifo_reg[12][3]  ( .D(n201), .CLK(clk_i), .Q(\fifo[12][3] ) );
  DFFX1_RVT \fifo_reg[12][2]  ( .D(n200), .CLK(clk_i), .Q(\fifo[12][2] ) );
  DFFX1_RVT \fifo_reg[12][1]  ( .D(n199), .CLK(clk_i), .Q(\fifo[12][1] ) );
  DFFX1_RVT \fifo_reg[12][0]  ( .D(n198), .CLK(clk_i), .Q(\fifo[12][0] ) );
  DFFX1_RVT \fifo_reg[11][7]  ( .D(n197), .CLK(clk_i), .Q(\fifo[11][7] ) );
  DFFX1_RVT \fifo_reg[11][6]  ( .D(n196), .CLK(clk_i), .Q(\fifo[11][6] ) );
  DFFX1_RVT \fifo_reg[11][5]  ( .D(n195), .CLK(clk_i), .Q(\fifo[11][5] ) );
  DFFX1_RVT \fifo_reg[11][4]  ( .D(n194), .CLK(clk_i), .Q(\fifo[11][4] ) );
  DFFX1_RVT \fifo_reg[11][3]  ( .D(n193), .CLK(clk_i), .Q(\fifo[11][3] ) );
  DFFX1_RVT \fifo_reg[11][2]  ( .D(n192), .CLK(clk_i), .Q(\fifo[11][2] ) );
  DFFX1_RVT \fifo_reg[11][1]  ( .D(n191), .CLK(clk_i), .Q(\fifo[11][1] ) );
  DFFX1_RVT \fifo_reg[11][0]  ( .D(n190), .CLK(clk_i), .Q(\fifo[11][0] ) );
  DFFX1_RVT \fifo_reg[10][7]  ( .D(n189), .CLK(clk_i), .Q(\fifo[10][7] ) );
  DFFX1_RVT \fifo_reg[10][6]  ( .D(n188), .CLK(clk_i), .Q(\fifo[10][6] ) );
  DFFX1_RVT \fifo_reg[10][5]  ( .D(n187), .CLK(clk_i), .Q(\fifo[10][5] ) );
  DFFX1_RVT \fifo_reg[10][4]  ( .D(n186), .CLK(clk_i), .Q(\fifo[10][4] ) );
  DFFX1_RVT \fifo_reg[10][3]  ( .D(n185), .CLK(clk_i), .Q(\fifo[10][3] ) );
  DFFX1_RVT \fifo_reg[10][2]  ( .D(n184), .CLK(clk_i), .Q(\fifo[10][2] ) );
  DFFX1_RVT \fifo_reg[10][1]  ( .D(n183), .CLK(clk_i), .Q(\fifo[10][1] ) );
  DFFX1_RVT \fifo_reg[10][0]  ( .D(n182), .CLK(clk_i), .Q(\fifo[10][0] ) );
  DFFX1_RVT \fifo_reg[9][7]  ( .D(n181), .CLK(clk_i), .Q(\fifo[9][7] ) );
  DFFX1_RVT \fifo_reg[9][6]  ( .D(n180), .CLK(clk_i), .Q(\fifo[9][6] ) );
  DFFX1_RVT \fifo_reg[9][5]  ( .D(n179), .CLK(clk_i), .Q(\fifo[9][5] ) );
  DFFX1_RVT \fifo_reg[9][4]  ( .D(n178), .CLK(clk_i), .Q(\fifo[9][4] ) );
  DFFX1_RVT \fifo_reg[9][3]  ( .D(n177), .CLK(clk_i), .Q(\fifo[9][3] ) );
  DFFX1_RVT \fifo_reg[9][2]  ( .D(n176), .CLK(clk_i), .Q(\fifo[9][2] ) );
  DFFX1_RVT \fifo_reg[9][1]  ( .D(n175), .CLK(clk_i), .Q(\fifo[9][1] ) );
  DFFX1_RVT \fifo_reg[9][0]  ( .D(n174), .CLK(clk_i), .Q(\fifo[9][0] ) );
  DFFX1_RVT \fifo_reg[8][7]  ( .D(n173), .CLK(clk_i), .Q(\fifo[8][7] ) );
  DFFX1_RVT \fifo_reg[8][6]  ( .D(n172), .CLK(clk_i), .Q(\fifo[8][6] ) );
  DFFX1_RVT \fifo_reg[8][5]  ( .D(n171), .CLK(clk_i), .Q(\fifo[8][5] ) );
  DFFX1_RVT \fifo_reg[8][4]  ( .D(n170), .CLK(clk_i), .Q(\fifo[8][4] ) );
  DFFX1_RVT \fifo_reg[8][3]  ( .D(n169), .CLK(clk_i), .Q(\fifo[8][3] ) );
  DFFX1_RVT \fifo_reg[8][2]  ( .D(n168), .CLK(clk_i), .Q(\fifo[8][2] ) );
  DFFX1_RVT \fifo_reg[8][1]  ( .D(n167), .CLK(clk_i), .Q(\fifo[8][1] ) );
  DFFX1_RVT \fifo_reg[8][0]  ( .D(n166), .CLK(clk_i), .Q(\fifo[8][0] ) );
  DFFX1_RVT \fifo_reg[7][7]  ( .D(n165), .CLK(clk_i), .Q(\fifo[7][7] ) );
  DFFX1_RVT \fifo_reg[7][6]  ( .D(n164), .CLK(clk_i), .Q(\fifo[7][6] ) );
  DFFX1_RVT \fifo_reg[7][5]  ( .D(n163), .CLK(clk_i), .Q(\fifo[7][5] ) );
  DFFX1_RVT \fifo_reg[7][4]  ( .D(n162), .CLK(clk_i), .Q(\fifo[7][4] ) );
  DFFX1_RVT \fifo_reg[7][3]  ( .D(n161), .CLK(clk_i), .Q(\fifo[7][3] ) );
  DFFX1_RVT \fifo_reg[7][2]  ( .D(n160), .CLK(clk_i), .Q(\fifo[7][2] ) );
  DFFX1_RVT \fifo_reg[7][1]  ( .D(n159), .CLK(clk_i), .Q(\fifo[7][1] ) );
  DFFX1_RVT \fifo_reg[7][0]  ( .D(n158), .CLK(clk_i), .Q(\fifo[7][0] ) );
  DFFX1_RVT \fifo_reg[6][7]  ( .D(n157), .CLK(clk_i), .Q(\fifo[6][7] ) );
  DFFX1_RVT \fifo_reg[6][6]  ( .D(n156), .CLK(clk_i), .Q(\fifo[6][6] ) );
  DFFX1_RVT \fifo_reg[6][5]  ( .D(n155), .CLK(clk_i), .Q(\fifo[6][5] ) );
  DFFX1_RVT \fifo_reg[6][4]  ( .D(n154), .CLK(clk_i), .Q(\fifo[6][4] ) );
  DFFX1_RVT \fifo_reg[6][3]  ( .D(n153), .CLK(clk_i), .Q(\fifo[6][3] ) );
  DFFX1_RVT \fifo_reg[6][2]  ( .D(n152), .CLK(clk_i), .Q(\fifo[6][2] ) );
  DFFX1_RVT \fifo_reg[6][1]  ( .D(n151), .CLK(clk_i), .Q(\fifo[6][1] ) );
  DFFX1_RVT \fifo_reg[6][0]  ( .D(n150), .CLK(clk_i), .Q(\fifo[6][0] ) );
  DFFX1_RVT \fifo_reg[5][7]  ( .D(n149), .CLK(clk_i), .Q(\fifo[5][7] ) );
  DFFX1_RVT \fifo_reg[5][6]  ( .D(n148), .CLK(clk_i), .Q(\fifo[5][6] ) );
  DFFX1_RVT \fifo_reg[5][5]  ( .D(n147), .CLK(clk_i), .Q(\fifo[5][5] ) );
  DFFX1_RVT \fifo_reg[5][4]  ( .D(n146), .CLK(clk_i), .Q(\fifo[5][4] ) );
  DFFX1_RVT \fifo_reg[5][3]  ( .D(n145), .CLK(clk_i), .Q(\fifo[5][3] ) );
  DFFX1_RVT \fifo_reg[5][2]  ( .D(n144), .CLK(clk_i), .Q(\fifo[5][2] ) );
  DFFX1_RVT \fifo_reg[5][1]  ( .D(n143), .CLK(clk_i), .Q(\fifo[5][1] ) );
  DFFX1_RVT \fifo_reg[5][0]  ( .D(n142), .CLK(clk_i), .Q(\fifo[5][0] ) );
  DFFX1_RVT \fifo_reg[4][7]  ( .D(n141), .CLK(clk_i), .Q(\fifo[4][7] ) );
  DFFX1_RVT \fifo_reg[4][6]  ( .D(n140), .CLK(clk_i), .Q(\fifo[4][6] ) );
  DFFX1_RVT \fifo_reg[4][5]  ( .D(n139), .CLK(clk_i), .Q(\fifo[4][5] ) );
  DFFX1_RVT \fifo_reg[4][4]  ( .D(n138), .CLK(clk_i), .Q(\fifo[4][4] ) );
  DFFX1_RVT \fifo_reg[4][3]  ( .D(n137), .CLK(clk_i), .Q(\fifo[4][3] ) );
  DFFX1_RVT \fifo_reg[4][2]  ( .D(n136), .CLK(clk_i), .Q(\fifo[4][2] ) );
  DFFX1_RVT \fifo_reg[4][1]  ( .D(n135), .CLK(clk_i), .Q(\fifo[4][1] ) );
  DFFX1_RVT \fifo_reg[4][0]  ( .D(n134), .CLK(clk_i), .Q(\fifo[4][0] ) );
  DFFX1_RVT \fifo_reg[3][7]  ( .D(n133), .CLK(clk_i), .Q(\fifo[3][7] ) );
  DFFX1_RVT \fifo_reg[3][6]  ( .D(n132), .CLK(clk_i), .Q(\fifo[3][6] ) );
  DFFX1_RVT \fifo_reg[3][5]  ( .D(n131), .CLK(clk_i), .Q(\fifo[3][5] ) );
  DFFX1_RVT \fifo_reg[3][4]  ( .D(n130), .CLK(clk_i), .Q(\fifo[3][4] ) );
  DFFX1_RVT \fifo_reg[3][3]  ( .D(n129), .CLK(clk_i), .Q(\fifo[3][3] ) );
  DFFX1_RVT \fifo_reg[3][2]  ( .D(n128), .CLK(clk_i), .Q(\fifo[3][2] ) );
  DFFX1_RVT \fifo_reg[3][1]  ( .D(n127), .CLK(clk_i), .Q(\fifo[3][1] ) );
  DFFX1_RVT \fifo_reg[3][0]  ( .D(n126), .CLK(clk_i), .Q(\fifo[3][0] ) );
  DFFX1_RVT \fifo_reg[2][7]  ( .D(n125), .CLK(clk_i), .Q(\fifo[2][7] ) );
  DFFX1_RVT \fifo_reg[2][6]  ( .D(n124), .CLK(clk_i), .Q(\fifo[2][6] ) );
  DFFX1_RVT \fifo_reg[2][5]  ( .D(n123), .CLK(clk_i), .Q(\fifo[2][5] ) );
  DFFX1_RVT \fifo_reg[2][4]  ( .D(n122), .CLK(clk_i), .Q(\fifo[2][4] ) );
  DFFX1_RVT \fifo_reg[2][3]  ( .D(n121), .CLK(clk_i), .Q(\fifo[2][3] ) );
  DFFX1_RVT \fifo_reg[2][2]  ( .D(n120), .CLK(clk_i), .Q(\fifo[2][2] ) );
  DFFX1_RVT \fifo_reg[2][1]  ( .D(n119), .CLK(clk_i), .Q(\fifo[2][1] ) );
  DFFX1_RVT \fifo_reg[2][0]  ( .D(n118), .CLK(clk_i), .Q(\fifo[2][0] ) );
  DFFX1_RVT \fifo_reg[1][7]  ( .D(n117), .CLK(clk_i), .Q(\fifo[1][7] ) );
  DFFX1_RVT \fifo_reg[1][6]  ( .D(n116), .CLK(clk_i), .Q(\fifo[1][6] ) );
  DFFX1_RVT \fifo_reg[1][5]  ( .D(n115), .CLK(clk_i), .Q(\fifo[1][5] ) );
  DFFX1_RVT \fifo_reg[1][4]  ( .D(n114), .CLK(clk_i), .Q(\fifo[1][4] ) );
  DFFX1_RVT \fifo_reg[1][3]  ( .D(n113), .CLK(clk_i), .Q(\fifo[1][3] ) );
  DFFX1_RVT \fifo_reg[1][2]  ( .D(n112), .CLK(clk_i), .Q(\fifo[1][2] ) );
  DFFX1_RVT \fifo_reg[1][1]  ( .D(n111), .CLK(clk_i), .Q(\fifo[1][1] ) );
  DFFX1_RVT \fifo_reg[1][0]  ( .D(n110), .CLK(clk_i), .Q(\fifo[1][0] ) );
  DFFX1_RVT \fifo_reg[0][7]  ( .D(n109), .CLK(clk_i), .Q(\fifo[0][7] ) );
  DFFX1_RVT \fifo_reg[0][6]  ( .D(n108), .CLK(clk_i), .Q(\fifo[0][6] ) );
  DFFX1_RVT \fifo_reg[0][5]  ( .D(n107), .CLK(clk_i), .Q(\fifo[0][5] ) );
  DFFX1_RVT \fifo_reg[0][4]  ( .D(n106), .CLK(clk_i), .Q(\fifo[0][4] ) );
  DFFX1_RVT \fifo_reg[0][3]  ( .D(n105), .CLK(clk_i), .Q(\fifo[0][3] ) );
  DFFX1_RVT \fifo_reg[0][2]  ( .D(n104), .CLK(clk_i), .Q(\fifo[0][2] ) );
  DFFX1_RVT \fifo_reg[0][1]  ( .D(n103), .CLK(clk_i), .Q(\fifo[0][1] ) );
  DFFX1_RVT \fifo_reg[0][0]  ( .D(n102), .CLK(clk_i), .Q(\fifo[0][0] ) );
  DFFX1_RVT \rd_ptr_reg[0]  ( .D(n245), .CLK(clk_i), .Q(n719), .QN(n720) );
  DFFX1_RVT \wr_ptr_reg[0]  ( .D(n247), .CLK(clk_i), .Q(\wr_ptr[0] ), .QN(n722) );
  DFFX1_RVT \rd_ptr_reg[1]  ( .D(n244), .CLK(clk_i), .Q(N23), .QN(n716) );
  DFFX1_RVT \wr_ptr_reg[1]  ( .D(n239), .CLK(clk_i), .Q(n717), .QN(n33) );
  DFFX1_RVT \wr_ptr_reg[2]  ( .D(n240), .CLK(clk_i), .Q(n718), .QN(n32) );
  DFFX1_RVT \wr_ptr_reg[3]  ( .D(n246), .CLK(clk_i), .Q(n721), .QN(n31) );
  DFFSSRX1_RVT error_o_reg ( .D(1'b0), .SETB(rst_i), .RSTB(n95), .CLK(clk_i), 
        .Q(error_o) );
  INVX0_RVT U578 ( .A(n560), .Y(n561) );
  INVX0_RVT U579 ( .A(n689), .Y(empty_o) );
  INVX0_RVT U580 ( .A(n563), .Y(full_o) );
  INVX0_RVT U581 ( .A(n694), .Y(n690) );
  INVX0_RVT U582 ( .A(n578), .Y(n579) );
  INVX0_RVT U583 ( .A(n598), .Y(n599) );
  HADDX1_RVT U584 ( .A0(rd_toggle_f), .B0(wr_toggle_f), .SO(n560) );
  INVX8_RVT U585 ( .A(n720), .Y(n704) );
  INVX4_RVT U586 ( .A(N23), .Y(n672) );
  OA22X1_RVT U587 ( .A1(n31), .A2(n715), .A3(n672), .A4(n717), .Y(n557) );
  OA221X1_RVT U588 ( .A1(n721), .A2(n251), .A3(N23), .A4(n33), .A5(n557), .Y(
        n558) );
  OA221X1_RVT U589 ( .A1(\wr_ptr[0] ), .A2(n720), .A3(n722), .A4(n704), .A5(
        n558), .Y(n559) );
  OA221X1_RVT U590 ( .A1(n32), .A2(n723), .A3(n718), .A4(n248), .A5(n559), .Y(
        n562) );
  NAND2X0_RVT U591 ( .A1(n560), .A2(n562), .Y(n563) );
  NAND2X0_RVT U592 ( .A1(n562), .A2(n561), .Y(n689) );
  AO21X1_RVT U593 ( .A1(n33), .A2(n722), .A3(rst_i), .Y(n594) );
  NAND2X0_RVT U594 ( .A1(wr_en_i), .A2(n563), .Y(n605) );
  INVX0_RVT U595 ( .A(n605), .Y(n711) );
  OA222X1_RVT U596 ( .A1(rst_i), .A2(n31), .A3(rst_i), .A4(n32), .A5(rst_i), 
        .A6(n711), .Y(n570) );
  NAND2X0_RVT U597 ( .A1(n594), .A2(n570), .Y(n564) );
  INVX0_RVT U598 ( .A(n564), .Y(n565) );
  INVX2_RVT U599 ( .A(rst_i), .Y(n712) );
  AND2X1_RVT U600 ( .A1(wdata_i[0]), .A2(n712), .Y(n606) );
  AO22X1_RVT U601 ( .A1(n565), .A2(n606), .A3(n564), .A4(\fifo[0][0] ), .Y(
        n102) );
  AND2X1_RVT U602 ( .A1(wdata_i[1]), .A2(n712), .Y(n607) );
  AO22X1_RVT U603 ( .A1(n565), .A2(n607), .A3(n564), .A4(\fifo[0][1] ), .Y(
        n103) );
  AND2X1_RVT U604 ( .A1(wdata_i[2]), .A2(n712), .Y(n608) );
  AO22X1_RVT U605 ( .A1(n565), .A2(n608), .A3(n564), .A4(\fifo[0][2] ), .Y(
        n104) );
  AND2X1_RVT U606 ( .A1(wdata_i[3]), .A2(n712), .Y(n609) );
  AO22X1_RVT U607 ( .A1(n565), .A2(n609), .A3(n564), .A4(\fifo[0][3] ), .Y(
        n105) );
  AND2X1_RVT U608 ( .A1(wdata_i[4]), .A2(n712), .Y(n610) );
  AO22X1_RVT U609 ( .A1(n565), .A2(n610), .A3(n564), .A4(\fifo[0][4] ), .Y(
        n106) );
  AND2X1_RVT U610 ( .A1(wdata_i[5]), .A2(n712), .Y(n611) );
  AO22X1_RVT U611 ( .A1(n565), .A2(n611), .A3(n564), .A4(\fifo[0][5] ), .Y(
        n107) );
  AND2X1_RVT U612 ( .A1(wdata_i[6]), .A2(n712), .Y(n612) );
  AO22X1_RVT U613 ( .A1(n565), .A2(n612), .A3(n564), .A4(\fifo[0][6] ), .Y(
        n108) );
  AND2X1_RVT U614 ( .A1(wdata_i[7]), .A2(n712), .Y(n613) );
  AO22X1_RVT U615 ( .A1(n565), .A2(n613), .A3(n564), .A4(\fifo[0][7] ), .Y(
        n109) );
  NAND2X0_RVT U616 ( .A1(n33), .A2(\wr_ptr[0] ), .Y(n688) );
  NAND2X0_RVT U617 ( .A1(n712), .A2(n688), .Y(n597) );
  NAND2X0_RVT U618 ( .A1(n570), .A2(n597), .Y(n566) );
  INVX0_RVT U619 ( .A(n566), .Y(n567) );
  AO22X1_RVT U620 ( .A1(n567), .A2(n606), .A3(n566), .A4(\fifo[1][0] ), .Y(
        n110) );
  AO22X1_RVT U621 ( .A1(n567), .A2(n607), .A3(n566), .A4(\fifo[1][1] ), .Y(
        n111) );
  AO22X1_RVT U622 ( .A1(n567), .A2(n608), .A3(n566), .A4(\fifo[1][2] ), .Y(
        n112) );
  AO22X1_RVT U623 ( .A1(n567), .A2(n609), .A3(n566), .A4(\fifo[1][3] ), .Y(
        n113) );
  AO22X1_RVT U624 ( .A1(n567), .A2(n610), .A3(n566), .A4(\fifo[1][4] ), .Y(
        n114) );
  AO22X1_RVT U625 ( .A1(n567), .A2(n611), .A3(n566), .A4(\fifo[1][5] ), .Y(
        n115) );
  AO22X1_RVT U626 ( .A1(n567), .A2(n612), .A3(n566), .A4(\fifo[1][6] ), .Y(
        n116) );
  AO22X1_RVT U627 ( .A1(n567), .A2(n613), .A3(n566), .A4(\fifo[1][7] ), .Y(
        n117) );
  NAND2X0_RVT U628 ( .A1(n717), .A2(n722), .Y(n687) );
  NAND2X0_RVT U629 ( .A1(n712), .A2(n687), .Y(n601) );
  NAND2X0_RVT U630 ( .A1(n570), .A2(n601), .Y(n568) );
  INVX0_RVT U631 ( .A(n568), .Y(n569) );
  AO22X1_RVT U632 ( .A1(n569), .A2(n606), .A3(n568), .A4(\fifo[2][0] ), .Y(
        n118) );
  AO22X1_RVT U633 ( .A1(n569), .A2(n607), .A3(n568), .A4(\fifo[2][1] ), .Y(
        n119) );
  AO22X1_RVT U634 ( .A1(n569), .A2(n608), .A3(n568), .A4(\fifo[2][2] ), .Y(
        n120) );
  AO22X1_RVT U635 ( .A1(n569), .A2(n609), .A3(n568), .A4(\fifo[2][3] ), .Y(
        n121) );
  AO22X1_RVT U636 ( .A1(n569), .A2(n610), .A3(n568), .A4(\fifo[2][4] ), .Y(
        n122) );
  AO22X1_RVT U637 ( .A1(n569), .A2(n611), .A3(n568), .A4(\fifo[2][5] ), .Y(
        n123) );
  AO22X1_RVT U638 ( .A1(n569), .A2(n612), .A3(n568), .A4(\fifo[2][6] ), .Y(
        n124) );
  AO22X1_RVT U639 ( .A1(n569), .A2(n613), .A3(n568), .A4(\fifo[2][7] ), .Y(
        n125) );
  NAND2X0_RVT U640 ( .A1(\wr_ptr[0] ), .A2(n717), .Y(n706) );
  NAND2X0_RVT U641 ( .A1(n712), .A2(n706), .Y(n604) );
  NAND2X0_RVT U642 ( .A1(n570), .A2(n604), .Y(n571) );
  INVX0_RVT U643 ( .A(n571), .Y(n572) );
  AO22X1_RVT U644 ( .A1(n572), .A2(n606), .A3(n571), .A4(\fifo[3][0] ), .Y(
        n126) );
  AO22X1_RVT U645 ( .A1(n572), .A2(n607), .A3(n571), .A4(\fifo[3][1] ), .Y(
        n127) );
  AO22X1_RVT U646 ( .A1(n572), .A2(n608), .A3(n571), .A4(\fifo[3][2] ), .Y(
        n128) );
  AO22X1_RVT U647 ( .A1(n572), .A2(n609), .A3(n571), .A4(\fifo[3][3] ), .Y(
        n129) );
  AO22X1_RVT U648 ( .A1(n572), .A2(n610), .A3(n571), .A4(\fifo[3][4] ), .Y(
        n130) );
  AO22X1_RVT U649 ( .A1(n572), .A2(n611), .A3(n571), .A4(\fifo[3][5] ), .Y(
        n131) );
  AO22X1_RVT U650 ( .A1(n572), .A2(n612), .A3(n571), .A4(\fifo[3][6] ), .Y(
        n132) );
  AO22X1_RVT U651 ( .A1(n572), .A2(n613), .A3(n571), .A4(\fifo[3][7] ), .Y(
        n133) );
  NAND3X0_RVT U652 ( .A1(n31), .A2(n711), .A3(n718), .Y(n573) );
  NAND2X0_RVT U653 ( .A1(n712), .A2(n573), .Y(n580) );
  NAND2X0_RVT U654 ( .A1(n594), .A2(n580), .Y(n574) );
  INVX0_RVT U655 ( .A(n574), .Y(n575) );
  AO22X1_RVT U656 ( .A1(n575), .A2(n606), .A3(n574), .A4(\fifo[4][0] ), .Y(
        n134) );
  AO22X1_RVT U657 ( .A1(n575), .A2(n607), .A3(n574), .A4(\fifo[4][1] ), .Y(
        n135) );
  AO22X1_RVT U658 ( .A1(n575), .A2(n608), .A3(n574), .A4(\fifo[4][2] ), .Y(
        n136) );
  AO22X1_RVT U659 ( .A1(n575), .A2(n609), .A3(n574), .A4(\fifo[4][3] ), .Y(
        n137) );
  AO22X1_RVT U660 ( .A1(n575), .A2(n610), .A3(n574), .A4(\fifo[4][4] ), .Y(
        n138) );
  AO22X1_RVT U661 ( .A1(n575), .A2(n611), .A3(n574), .A4(\fifo[4][5] ), .Y(
        n139) );
  AO22X1_RVT U662 ( .A1(n575), .A2(n612), .A3(n574), .A4(\fifo[4][6] ), .Y(
        n140) );
  AO22X1_RVT U663 ( .A1(n575), .A2(n613), .A3(n574), .A4(\fifo[4][7] ), .Y(
        n141) );
  NAND2X0_RVT U664 ( .A1(n597), .A2(n580), .Y(n576) );
  INVX0_RVT U665 ( .A(n576), .Y(n577) );
  AO22X1_RVT U666 ( .A1(n577), .A2(n606), .A3(n576), .A4(\fifo[5][0] ), .Y(
        n142) );
  AO22X1_RVT U667 ( .A1(n577), .A2(n607), .A3(n576), .A4(\fifo[5][1] ), .Y(
        n143) );
  AO22X1_RVT U668 ( .A1(n577), .A2(n608), .A3(n576), .A4(\fifo[5][2] ), .Y(
        n144) );
  AO22X1_RVT U669 ( .A1(n577), .A2(n609), .A3(n576), .A4(\fifo[5][3] ), .Y(
        n145) );
  AO22X1_RVT U670 ( .A1(n577), .A2(n610), .A3(n576), .A4(\fifo[5][4] ), .Y(
        n146) );
  AO22X1_RVT U671 ( .A1(n577), .A2(n611), .A3(n576), .A4(\fifo[5][5] ), .Y(
        n147) );
  AO22X1_RVT U672 ( .A1(n577), .A2(n612), .A3(n576), .A4(\fifo[5][6] ), .Y(
        n148) );
  AO22X1_RVT U673 ( .A1(n577), .A2(n613), .A3(n576), .A4(\fifo[5][7] ), .Y(
        n149) );
  NAND2X0_RVT U674 ( .A1(n601), .A2(n580), .Y(n578) );
  AO22X1_RVT U675 ( .A1(n579), .A2(n606), .A3(n578), .A4(\fifo[6][0] ), .Y(
        n150) );
  AO22X1_RVT U676 ( .A1(n579), .A2(n607), .A3(n578), .A4(\fifo[6][1] ), .Y(
        n151) );
  AO22X1_RVT U677 ( .A1(n579), .A2(n608), .A3(n578), .A4(\fifo[6][2] ), .Y(
        n152) );
  AO22X1_RVT U678 ( .A1(n579), .A2(n609), .A3(n578), .A4(\fifo[6][3] ), .Y(
        n153) );
  AO22X1_RVT U679 ( .A1(n579), .A2(n610), .A3(n578), .A4(\fifo[6][4] ), .Y(
        n154) );
  AO22X1_RVT U680 ( .A1(n579), .A2(n611), .A3(n578), .A4(\fifo[6][5] ), .Y(
        n155) );
  AO22X1_RVT U681 ( .A1(n579), .A2(n612), .A3(n578), .A4(\fifo[6][6] ), .Y(
        n156) );
  AO22X1_RVT U682 ( .A1(n579), .A2(n613), .A3(n578), .A4(\fifo[6][7] ), .Y(
        n157) );
  NAND2X0_RVT U683 ( .A1(n604), .A2(n580), .Y(n581) );
  INVX0_RVT U684 ( .A(n581), .Y(n582) );
  AO22X1_RVT U685 ( .A1(n582), .A2(n606), .A3(n581), .A4(\fifo[7][0] ), .Y(
        n158) );
  AO22X1_RVT U686 ( .A1(n582), .A2(n607), .A3(n581), .A4(\fifo[7][1] ), .Y(
        n159) );
  AO22X1_RVT U687 ( .A1(n582), .A2(n608), .A3(n581), .A4(\fifo[7][2] ), .Y(
        n160) );
  AO22X1_RVT U688 ( .A1(n582), .A2(n609), .A3(n581), .A4(\fifo[7][3] ), .Y(
        n161) );
  AO22X1_RVT U689 ( .A1(n582), .A2(n610), .A3(n581), .A4(\fifo[7][4] ), .Y(
        n162) );
  AO22X1_RVT U690 ( .A1(n582), .A2(n611), .A3(n581), .A4(\fifo[7][5] ), .Y(
        n163) );
  AO22X1_RVT U691 ( .A1(n582), .A2(n612), .A3(n581), .A4(\fifo[7][6] ), .Y(
        n164) );
  AO22X1_RVT U692 ( .A1(n582), .A2(n613), .A3(n581), .A4(\fifo[7][7] ), .Y(
        n165) );
  NAND3X0_RVT U693 ( .A1(n32), .A2(n711), .A3(n721), .Y(n583) );
  NAND2X0_RVT U694 ( .A1(n712), .A2(n583), .Y(n590) );
  NAND2X0_RVT U695 ( .A1(n594), .A2(n590), .Y(n584) );
  INVX0_RVT U696 ( .A(n584), .Y(n585) );
  AO22X1_RVT U697 ( .A1(n585), .A2(n606), .A3(n584), .A4(\fifo[8][0] ), .Y(
        n166) );
  AO22X1_RVT U698 ( .A1(n585), .A2(n607), .A3(n584), .A4(\fifo[8][1] ), .Y(
        n167) );
  AO22X1_RVT U699 ( .A1(n585), .A2(n608), .A3(n584), .A4(\fifo[8][2] ), .Y(
        n168) );
  AO22X1_RVT U700 ( .A1(n585), .A2(n609), .A3(n584), .A4(\fifo[8][3] ), .Y(
        n169) );
  AO22X1_RVT U701 ( .A1(n585), .A2(n610), .A3(n584), .A4(\fifo[8][4] ), .Y(
        n170) );
  AO22X1_RVT U702 ( .A1(n585), .A2(n611), .A3(n584), .A4(\fifo[8][5] ), .Y(
        n171) );
  AO22X1_RVT U703 ( .A1(n585), .A2(n612), .A3(n584), .A4(\fifo[8][6] ), .Y(
        n172) );
  AO22X1_RVT U704 ( .A1(n585), .A2(n613), .A3(n584), .A4(\fifo[8][7] ), .Y(
        n173) );
  NAND2X0_RVT U705 ( .A1(n597), .A2(n590), .Y(n586) );
  INVX0_RVT U706 ( .A(n586), .Y(n587) );
  AO22X1_RVT U707 ( .A1(n587), .A2(n606), .A3(n586), .A4(\fifo[9][0] ), .Y(
        n174) );
  AO22X1_RVT U708 ( .A1(n587), .A2(n607), .A3(n586), .A4(\fifo[9][1] ), .Y(
        n175) );
  AO22X1_RVT U709 ( .A1(n587), .A2(n608), .A3(n586), .A4(\fifo[9][2] ), .Y(
        n176) );
  AO22X1_RVT U710 ( .A1(n587), .A2(n609), .A3(n586), .A4(\fifo[9][3] ), .Y(
        n177) );
  AO22X1_RVT U711 ( .A1(n587), .A2(n610), .A3(n586), .A4(\fifo[9][4] ), .Y(
        n178) );
  AO22X1_RVT U712 ( .A1(n587), .A2(n611), .A3(n586), .A4(\fifo[9][5] ), .Y(
        n179) );
  AO22X1_RVT U713 ( .A1(n587), .A2(n612), .A3(n586), .A4(\fifo[9][6] ), .Y(
        n180) );
  AO22X1_RVT U714 ( .A1(n587), .A2(n613), .A3(n586), .A4(\fifo[9][7] ), .Y(
        n181) );
  NAND2X0_RVT U715 ( .A1(n601), .A2(n590), .Y(n588) );
  INVX0_RVT U716 ( .A(n588), .Y(n589) );
  AO22X1_RVT U717 ( .A1(n589), .A2(n606), .A3(n588), .A4(\fifo[10][0] ), .Y(
        n182) );
  AO22X1_RVT U718 ( .A1(n589), .A2(n607), .A3(n588), .A4(\fifo[10][1] ), .Y(
        n183) );
  AO22X1_RVT U719 ( .A1(n589), .A2(n608), .A3(n588), .A4(\fifo[10][2] ), .Y(
        n184) );
  AO22X1_RVT U720 ( .A1(n589), .A2(n609), .A3(n588), .A4(\fifo[10][3] ), .Y(
        n185) );
  AO22X1_RVT U721 ( .A1(n589), .A2(n610), .A3(n588), .A4(\fifo[10][4] ), .Y(
        n186) );
  AO22X1_RVT U722 ( .A1(n589), .A2(n611), .A3(n588), .A4(\fifo[10][5] ), .Y(
        n187) );
  AO22X1_RVT U723 ( .A1(n589), .A2(n612), .A3(n588), .A4(\fifo[10][6] ), .Y(
        n188) );
  AO22X1_RVT U724 ( .A1(n589), .A2(n613), .A3(n588), .A4(\fifo[10][7] ), .Y(
        n189) );
  NAND2X0_RVT U725 ( .A1(n604), .A2(n590), .Y(n591) );
  INVX0_RVT U726 ( .A(n591), .Y(n592) );
  AO22X1_RVT U727 ( .A1(n592), .A2(n606), .A3(n591), .A4(\fifo[11][0] ), .Y(
        n190) );
  AO22X1_RVT U728 ( .A1(n592), .A2(n607), .A3(n591), .A4(\fifo[11][1] ), .Y(
        n191) );
  AO22X1_RVT U729 ( .A1(n592), .A2(n608), .A3(n591), .A4(\fifo[11][2] ), .Y(
        n192) );
  AO22X1_RVT U730 ( .A1(n592), .A2(n609), .A3(n591), .A4(\fifo[11][3] ), .Y(
        n193) );
  AO22X1_RVT U731 ( .A1(n592), .A2(n610), .A3(n591), .A4(\fifo[11][4] ), .Y(
        n194) );
  AO22X1_RVT U732 ( .A1(n592), .A2(n611), .A3(n591), .A4(\fifo[11][5] ), .Y(
        n195) );
  AO22X1_RVT U733 ( .A1(n592), .A2(n612), .A3(n591), .A4(\fifo[11][6] ), .Y(
        n196) );
  AO22X1_RVT U734 ( .A1(n592), .A2(n613), .A3(n591), .A4(\fifo[11][7] ), .Y(
        n197) );
  NAND3X0_RVT U735 ( .A1(n718), .A2(n711), .A3(n721), .Y(n593) );
  NAND2X0_RVT U736 ( .A1(n712), .A2(n593), .Y(n600) );
  NAND2X0_RVT U737 ( .A1(n594), .A2(n600), .Y(n595) );
  INVX0_RVT U738 ( .A(n595), .Y(n596) );
  AO22X1_RVT U739 ( .A1(n596), .A2(n606), .A3(n595), .A4(\fifo[12][0] ), .Y(
        n198) );
  AO22X1_RVT U740 ( .A1(n596), .A2(n607), .A3(n595), .A4(\fifo[12][1] ), .Y(
        n199) );
  AO22X1_RVT U741 ( .A1(n596), .A2(n608), .A3(n595), .A4(\fifo[12][2] ), .Y(
        n200) );
  AO22X1_RVT U742 ( .A1(n596), .A2(n609), .A3(n595), .A4(\fifo[12][3] ), .Y(
        n201) );
  AO22X1_RVT U743 ( .A1(n596), .A2(n610), .A3(n595), .A4(\fifo[12][4] ), .Y(
        n202) );
  AO22X1_RVT U744 ( .A1(n596), .A2(n611), .A3(n595), .A4(\fifo[12][5] ), .Y(
        n203) );
  AO22X1_RVT U745 ( .A1(n596), .A2(n612), .A3(n595), .A4(\fifo[12][6] ), .Y(
        n204) );
  AO22X1_RVT U746 ( .A1(n596), .A2(n613), .A3(n595), .A4(\fifo[12][7] ), .Y(
        n205) );
  NAND2X0_RVT U747 ( .A1(n597), .A2(n600), .Y(n598) );
  AO22X1_RVT U748 ( .A1(n599), .A2(n606), .A3(n598), .A4(\fifo[13][0] ), .Y(
        n206) );
  AO22X1_RVT U749 ( .A1(n599), .A2(n607), .A3(n598), .A4(\fifo[13][1] ), .Y(
        n207) );
  AO22X1_RVT U750 ( .A1(n599), .A2(n608), .A3(n598), .A4(\fifo[13][2] ), .Y(
        n208) );
  AO22X1_RVT U751 ( .A1(n599), .A2(n609), .A3(n598), .A4(\fifo[13][3] ), .Y(
        n209) );
  AO22X1_RVT U752 ( .A1(n599), .A2(n610), .A3(n598), .A4(\fifo[13][4] ), .Y(
        n210) );
  AO22X1_RVT U753 ( .A1(n599), .A2(n611), .A3(n598), .A4(\fifo[13][5] ), .Y(
        n211) );
  AO22X1_RVT U754 ( .A1(n599), .A2(n612), .A3(n598), .A4(\fifo[13][6] ), .Y(
        n212) );
  AO22X1_RVT U755 ( .A1(n599), .A2(n613), .A3(n598), .A4(\fifo[13][7] ), .Y(
        n213) );
  NAND2X0_RVT U756 ( .A1(n601), .A2(n600), .Y(n602) );
  INVX0_RVT U757 ( .A(n602), .Y(n603) );
  AO22X1_RVT U758 ( .A1(n603), .A2(n606), .A3(n602), .A4(\fifo[14][0] ), .Y(
        n214) );
  AO22X1_RVT U759 ( .A1(n603), .A2(n607), .A3(n602), .A4(\fifo[14][1] ), .Y(
        n215) );
  AO22X1_RVT U760 ( .A1(n603), .A2(n608), .A3(n602), .A4(\fifo[14][2] ), .Y(
        n216) );
  AO22X1_RVT U761 ( .A1(n603), .A2(n609), .A3(n602), .A4(\fifo[14][3] ), .Y(
        n217) );
  AO22X1_RVT U762 ( .A1(n603), .A2(n610), .A3(n602), .A4(\fifo[14][4] ), .Y(
        n218) );
  AO22X1_RVT U763 ( .A1(n603), .A2(n611), .A3(n602), .A4(\fifo[14][5] ), .Y(
        n219) );
  AO22X1_RVT U764 ( .A1(n603), .A2(n612), .A3(n602), .A4(\fifo[14][6] ), .Y(
        n220) );
  AO22X1_RVT U765 ( .A1(n603), .A2(n613), .A3(n602), .A4(\fifo[14][7] ), .Y(
        n221) );
  OA221X1_RVT U766 ( .A1(rst_i), .A2(n721), .A3(rst_i), .A4(n718), .A5(n604), 
        .Y(n686) );
  NAND2X0_RVT U767 ( .A1(n712), .A2(n605), .Y(n710) );
  NAND2X0_RVT U768 ( .A1(n686), .A2(n710), .Y(n685) );
  INVX0_RVT U769 ( .A(n685), .Y(n708) );
  AO22X1_RVT U770 ( .A1(n708), .A2(n606), .A3(n685), .A4(\fifo[15][0] ), .Y(
        n222) );
  AO22X1_RVT U771 ( .A1(n708), .A2(n607), .A3(n685), .A4(\fifo[15][1] ), .Y(
        n223) );
  AO22X1_RVT U772 ( .A1(n708), .A2(n608), .A3(n685), .A4(\fifo[15][2] ), .Y(
        n224) );
  AO22X1_RVT U773 ( .A1(n708), .A2(n609), .A3(n685), .A4(\fifo[15][3] ), .Y(
        n225) );
  AO22X1_RVT U774 ( .A1(n708), .A2(n610), .A3(n685), .A4(\fifo[15][4] ), .Y(
        n226) );
  AO22X1_RVT U775 ( .A1(n708), .A2(n611), .A3(n685), .A4(\fifo[15][5] ), .Y(
        n227) );
  AO22X1_RVT U776 ( .A1(n708), .A2(n612), .A3(n685), .A4(\fifo[15][6] ), .Y(
        n228) );
  AO22X1_RVT U777 ( .A1(n708), .A2(n613), .A3(n685), .A4(\fifo[15][7] ), .Y(
        n229) );
  NAND2X0_RVT U778 ( .A1(rd_en_i), .A2(n689), .Y(n614) );
  NAND2X0_RVT U779 ( .A1(n712), .A2(n614), .Y(n615) );
  INVX0_RVT U780 ( .A(n615), .Y(n703) );
  AND2X1_RVT U781 ( .A1(n712), .A2(n615), .Y(n702) );
  AND2X1_RVT U782 ( .A1(n251), .A2(n723), .Y(n696) );
  MUX41X1_RVT U783 ( .A1(\fifo[6][0] ), .A3(\fifo[4][0] ), .A2(\fifo[7][0] ), 
        .A4(\fifo[5][0] ), .S0(n672), .S1(n704), .Y(n617) );
  AND2X1_RVT U784 ( .A1(n248), .A2(n251), .Y(n674) );
  MUX41X1_RVT U785 ( .A1(\fifo[2][0] ), .A3(\fifo[0][0] ), .A2(\fifo[3][0] ), 
        .A4(\fifo[1][0] ), .S0(n672), .S1(n704), .Y(n616) );
  AOI22X1_RVT U786 ( .A1(n696), .A2(n617), .A3(n674), .A4(n616), .Y(n622) );
  NAND2X0_RVT U787 ( .A1(N23), .A2(n704), .Y(n697) );
  INVX0_RVT U788 ( .A(n697), .Y(n693) );
  AND2X1_RVT U789 ( .A1(n723), .A2(n715), .Y(n680) );
  NAND2X0_RVT U790 ( .A1(n693), .A2(n680), .Y(n694) );
  AND2X1_RVT U791 ( .A1(n248), .A2(n715), .Y(n677) );
  MUX41X1_RVT U792 ( .A1(\fifo[10][0] ), .A3(\fifo[8][0] ), .A2(\fifo[11][0] ), 
        .A4(\fifo[9][0] ), .S0(n716), .S1(n704), .Y(n618) );
  AOI22X1_RVT U793 ( .A1(n690), .A2(\fifo[15][0] ), .A3(n677), .A4(n618), .Y(
        n621) );
  AND2X1_RVT U794 ( .A1(n672), .A2(n720), .Y(n678) );
  AND2X1_RVT U795 ( .A1(N23), .A2(n720), .Y(n701) );
  AND2X1_RVT U796 ( .A1(n704), .A2(n672), .Y(n700) );
  AO222X1_RVT U797 ( .A1(\fifo[12][0] ), .A2(n678), .A3(\fifo[14][0] ), .A4(
        n701), .A5(n700), .A6(\fifo[13][0] ), .Y(n619) );
  NAND2X0_RVT U798 ( .A1(n680), .A2(n619), .Y(n620) );
  NAND3X0_RVT U799 ( .A1(n622), .A2(n621), .A3(n620), .Y(n623) );
  AO22X1_RVT U800 ( .A1(n703), .A2(rdata_o[0]), .A3(n702), .A4(n623), .Y(n230)
         );
  MUX41X1_RVT U801 ( .A1(\fifo[6][1] ), .A3(\fifo[4][1] ), .A2(\fifo[7][1] ), 
        .A4(\fifo[5][1] ), .S0(n672), .S1(n704), .Y(n625) );
  MUX41X1_RVT U802 ( .A1(\fifo[2][1] ), .A3(\fifo[0][1] ), .A2(\fifo[3][1] ), 
        .A4(\fifo[1][1] ), .S0(n672), .S1(n704), .Y(n624) );
  AOI22X1_RVT U803 ( .A1(n696), .A2(n625), .A3(n674), .A4(n624), .Y(n630) );
  MUX41X1_RVT U804 ( .A1(\fifo[10][1] ), .A3(\fifo[8][1] ), .A2(\fifo[11][1] ), 
        .A4(\fifo[9][1] ), .S0(n716), .S1(n704), .Y(n626) );
  AOI22X1_RVT U805 ( .A1(n690), .A2(\fifo[15][1] ), .A3(n677), .A4(n626), .Y(
        n629) );
  AO222X1_RVT U806 ( .A1(\fifo[12][1] ), .A2(n678), .A3(\fifo[14][1] ), .A4(
        n701), .A5(n700), .A6(\fifo[13][1] ), .Y(n627) );
  NAND2X0_RVT U807 ( .A1(n680), .A2(n627), .Y(n628) );
  NAND3X0_RVT U808 ( .A1(n630), .A2(n629), .A3(n628), .Y(n631) );
  AO22X1_RVT U809 ( .A1(n703), .A2(rdata_o[1]), .A3(n702), .A4(n631), .Y(n231)
         );
  MUX41X1_RVT U810 ( .A1(\fifo[6][2] ), .A3(\fifo[4][2] ), .A2(\fifo[7][2] ), 
        .A4(\fifo[5][2] ), .S0(n672), .S1(n704), .Y(n633) );
  MUX41X1_RVT U811 ( .A1(\fifo[2][2] ), .A3(\fifo[0][2] ), .A2(\fifo[3][2] ), 
        .A4(\fifo[1][2] ), .S0(n672), .S1(n704), .Y(n632) );
  AOI22X1_RVT U812 ( .A1(n696), .A2(n633), .A3(n674), .A4(n632), .Y(n638) );
  MUX41X1_RVT U813 ( .A1(\fifo[10][2] ), .A3(\fifo[8][2] ), .A2(\fifo[11][2] ), 
        .A4(\fifo[9][2] ), .S0(n716), .S1(n704), .Y(n634) );
  AOI22X1_RVT U814 ( .A1(n690), .A2(\fifo[15][2] ), .A3(n677), .A4(n634), .Y(
        n637) );
  AO222X1_RVT U815 ( .A1(\fifo[12][2] ), .A2(n678), .A3(\fifo[14][2] ), .A4(
        n701), .A5(n700), .A6(\fifo[13][2] ), .Y(n635) );
  NAND2X0_RVT U816 ( .A1(n680), .A2(n635), .Y(n636) );
  NAND3X0_RVT U817 ( .A1(n638), .A2(n637), .A3(n636), .Y(n639) );
  AO22X1_RVT U818 ( .A1(n703), .A2(rdata_o[2]), .A3(n702), .A4(n639), .Y(n232)
         );
  MUX41X1_RVT U819 ( .A1(\fifo[6][3] ), .A3(\fifo[4][3] ), .A2(\fifo[7][3] ), 
        .A4(\fifo[5][3] ), .S0(n672), .S1(n704), .Y(n641) );
  MUX41X1_RVT U820 ( .A1(\fifo[2][3] ), .A3(\fifo[0][3] ), .A2(\fifo[3][3] ), 
        .A4(\fifo[1][3] ), .S0(n672), .S1(n704), .Y(n640) );
  AOI22X1_RVT U821 ( .A1(n696), .A2(n641), .A3(n674), .A4(n640), .Y(n646) );
  MUX41X1_RVT U822 ( .A1(\fifo[10][3] ), .A3(\fifo[8][3] ), .A2(\fifo[11][3] ), 
        .A4(\fifo[9][3] ), .S0(n672), .S1(n704), .Y(n642) );
  AOI22X1_RVT U823 ( .A1(n690), .A2(\fifo[15][3] ), .A3(n677), .A4(n642), .Y(
        n645) );
  AO222X1_RVT U824 ( .A1(\fifo[12][3] ), .A2(n678), .A3(\fifo[14][3] ), .A4(
        n701), .A5(n700), .A6(\fifo[13][3] ), .Y(n643) );
  NAND2X0_RVT U825 ( .A1(n680), .A2(n643), .Y(n644) );
  NAND3X0_RVT U826 ( .A1(n646), .A2(n645), .A3(n644), .Y(n647) );
  AO22X1_RVT U827 ( .A1(n703), .A2(rdata_o[3]), .A3(n702), .A4(n647), .Y(n233)
         );
  MUX41X1_RVT U828 ( .A1(\fifo[6][4] ), .A3(\fifo[4][4] ), .A2(\fifo[7][4] ), 
        .A4(\fifo[5][4] ), .S0(n672), .S1(n704), .Y(n649) );
  MUX41X1_RVT U829 ( .A1(\fifo[2][4] ), .A3(\fifo[0][4] ), .A2(\fifo[3][4] ), 
        .A4(\fifo[1][4] ), .S0(n672), .S1(n704), .Y(n648) );
  AOI22X1_RVT U830 ( .A1(n696), .A2(n649), .A3(n674), .A4(n648), .Y(n654) );
  MUX41X1_RVT U831 ( .A1(\fifo[10][4] ), .A3(\fifo[8][4] ), .A2(\fifo[11][4] ), 
        .A4(\fifo[9][4] ), .S0(n672), .S1(n719), .Y(n650) );
  AOI22X1_RVT U832 ( .A1(n690), .A2(\fifo[15][4] ), .A3(n677), .A4(n650), .Y(
        n653) );
  AO222X1_RVT U833 ( .A1(\fifo[12][4] ), .A2(n678), .A3(\fifo[14][4] ), .A4(
        n701), .A5(n700), .A6(\fifo[13][4] ), .Y(n651) );
  NAND2X0_RVT U834 ( .A1(n680), .A2(n651), .Y(n652) );
  NAND3X0_RVT U835 ( .A1(n654), .A2(n653), .A3(n652), .Y(n655) );
  AO22X1_RVT U836 ( .A1(n703), .A2(rdata_o[4]), .A3(n702), .A4(n655), .Y(n234)
         );
  MUX41X1_RVT U837 ( .A1(\fifo[6][5] ), .A3(\fifo[4][5] ), .A2(\fifo[7][5] ), 
        .A4(\fifo[5][5] ), .S0(n672), .S1(n704), .Y(n657) );
  MUX41X1_RVT U838 ( .A1(\fifo[2][5] ), .A3(\fifo[0][5] ), .A2(\fifo[3][5] ), 
        .A4(\fifo[1][5] ), .S0(n672), .S1(n704), .Y(n656) );
  AOI22X1_RVT U839 ( .A1(n696), .A2(n657), .A3(n674), .A4(n656), .Y(n662) );
  MUX41X1_RVT U840 ( .A1(\fifo[10][5] ), .A3(\fifo[8][5] ), .A2(\fifo[11][5] ), 
        .A4(\fifo[9][5] ), .S0(n672), .S1(n719), .Y(n658) );
  AOI22X1_RVT U841 ( .A1(n690), .A2(\fifo[15][5] ), .A3(n677), .A4(n658), .Y(
        n661) );
  AO222X1_RVT U842 ( .A1(\fifo[12][5] ), .A2(n678), .A3(\fifo[14][5] ), .A4(
        n701), .A5(n700), .A6(\fifo[13][5] ), .Y(n659) );
  NAND2X0_RVT U843 ( .A1(n680), .A2(n659), .Y(n660) );
  NAND3X0_RVT U844 ( .A1(n662), .A2(n661), .A3(n660), .Y(n663) );
  AO22X1_RVT U845 ( .A1(n703), .A2(rdata_o[5]), .A3(n702), .A4(n663), .Y(n235)
         );
  MUX41X1_RVT U846 ( .A1(\fifo[6][6] ), .A3(\fifo[4][6] ), .A2(\fifo[7][6] ), 
        .A4(\fifo[5][6] ), .S0(n672), .S1(n704), .Y(n665) );
  MUX41X1_RVT U847 ( .A1(\fifo[2][6] ), .A3(\fifo[0][6] ), .A2(\fifo[3][6] ), 
        .A4(\fifo[1][6] ), .S0(n672), .S1(n704), .Y(n664) );
  AOI22X1_RVT U848 ( .A1(n696), .A2(n665), .A3(n674), .A4(n664), .Y(n670) );
  MUX41X1_RVT U849 ( .A1(\fifo[10][6] ), .A3(\fifo[8][6] ), .A2(\fifo[11][6] ), 
        .A4(\fifo[9][6] ), .S0(n716), .S1(n719), .Y(n666) );
  AOI22X1_RVT U850 ( .A1(n690), .A2(\fifo[15][6] ), .A3(n677), .A4(n666), .Y(
        n669) );
  AO222X1_RVT U851 ( .A1(\fifo[12][6] ), .A2(n678), .A3(\fifo[14][6] ), .A4(
        n701), .A5(n700), .A6(\fifo[13][6] ), .Y(n667) );
  NAND2X0_RVT U852 ( .A1(n680), .A2(n667), .Y(n668) );
  NAND3X0_RVT U853 ( .A1(n670), .A2(n669), .A3(n668), .Y(n671) );
  AO22X1_RVT U854 ( .A1(n703), .A2(rdata_o[6]), .A3(n702), .A4(n671), .Y(n236)
         );
  MUX41X1_RVT U855 ( .A1(\fifo[6][7] ), .A3(\fifo[4][7] ), .A2(\fifo[7][7] ), 
        .A4(\fifo[5][7] ), .S0(n672), .S1(n704), .Y(n675) );
  MUX41X1_RVT U856 ( .A1(\fifo[2][7] ), .A3(\fifo[0][7] ), .A2(\fifo[3][7] ), 
        .A4(\fifo[1][7] ), .S0(n672), .S1(n704), .Y(n673) );
  AOI22X1_RVT U857 ( .A1(n696), .A2(n675), .A3(n674), .A4(n673), .Y(n683) );
  MUX41X1_RVT U858 ( .A1(\fifo[10][7] ), .A3(\fifo[8][7] ), .A2(\fifo[11][7] ), 
        .A4(\fifo[9][7] ), .S0(n716), .S1(n704), .Y(n676) );
  AOI22X1_RVT U859 ( .A1(n690), .A2(\fifo[15][7] ), .A3(n677), .A4(n676), .Y(
        n682) );
  AO222X1_RVT U860 ( .A1(\fifo[12][7] ), .A2(n678), .A3(\fifo[14][7] ), .A4(
        n701), .A5(n700), .A6(\fifo[13][7] ), .Y(n679) );
  NAND2X0_RVT U861 ( .A1(n680), .A2(n679), .Y(n681) );
  NAND3X0_RVT U862 ( .A1(n683), .A2(n682), .A3(n681), .Y(n684) );
  AO22X1_RVT U863 ( .A1(n703), .A2(rdata_o[7]), .A3(n702), .A4(n684), .Y(n237)
         );
  OA222X1_RVT U864 ( .A1(wr_toggle_f), .A2(n708), .A3(wr_toggle_f), .A4(n712), 
        .A5(n685), .A6(n725), .Y(n238) );
  INVX0_RVT U865 ( .A(n686), .Y(n705) );
  NAND2X0_RVT U866 ( .A1(n710), .A2(n705), .Y(n709) );
  OAI222X1_RVT U867 ( .A1(n688), .A2(n709), .A3(n710), .A4(n33), .A5(n687), 
        .A6(rst_i), .Y(n239) );
  NAND3X0_RVT U868 ( .A1(rd_en_i), .A2(n690), .A3(n689), .Y(n691) );
  INVX0_RVT U869 ( .A(n691), .Y(n692) );
  OA221X1_RVT U870 ( .A1(rd_toggle_f), .A2(n692), .A3(n724), .A4(n691), .A5(
        n712), .Y(n241) );
  AND2X1_RVT U871 ( .A1(n702), .A2(n693), .Y(n699) );
  AO21X1_RVT U872 ( .A1(n712), .A2(n694), .A3(n703), .Y(n695) );
  AO22X1_RVT U873 ( .A1(n696), .A2(n699), .A3(n715), .A4(n695), .Y(n242) );
  AO21X1_RVT U874 ( .A1(n712), .A2(n697), .A3(n703), .Y(n698) );
  AO22X1_RVT U875 ( .A1(n248), .A2(n699), .A3(n723), .A4(n698), .Y(n243) );
  AO222X1_RVT U876 ( .A1(n712), .A2(n701), .A3(N23), .A4(n703), .A5(n702), 
        .A6(n700), .Y(n244) );
  AO22X1_RVT U877 ( .A1(n704), .A2(n703), .A3(n720), .A4(n702), .Y(n245) );
  NAND3X0_RVT U878 ( .A1(n718), .A2(n710), .A3(n705), .Y(n707) );
  OAI22X1_RVT U879 ( .A1(n31), .A2(n708), .A3(n707), .A4(n706), .Y(n246) );
  OAI22X1_RVT U880 ( .A1(n722), .A2(n710), .A3(\wr_ptr[0] ), .A4(n709), .Y(
        n247) );
  AO22X1_RVT U881 ( .A1(full_o), .A2(wr_en_i), .A3(empty_o), .A4(rd_en_i), .Y(
        n95) );
  NAND3X0_RVT U883 ( .A1(\wr_ptr[0] ), .A2(n711), .A3(n717), .Y(n714) );
  INVX0_RVT U884 ( .A(n714), .Y(n713) );
  OA221X1_RVT U885 ( .A1(n32), .A2(n714), .A3(n718), .A4(n713), .A5(n712), .Y(
        n240) );
endmodule

