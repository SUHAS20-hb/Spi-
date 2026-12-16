/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : X-2025.06
// Date      : Wed Aug 26 10:10:00 2026
/////////////////////////////////////////////////////////////


module sc_select ( pclk, preset_n, mstr_i, spiswai_i, spi_mode, send_data, 
        BRvalue, ss, receive_data, tip );
  input [1:0] spi_mode;
  input [12:0] BRvalue;
  input pclk, preset_n, mstr_i, spiswai_i, send_data;
  output ss, receive_data, tip;
  wire   rcv, N85, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67,
         n68, n69, n70, n71, n72, n73, n75, n76, n77, n78, n79, n80, n81, n82,
         n83, n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96,
         n97, n98, n99, n100, n101, n102, n103, n104, n105, n106, n107, n108,
         n109, n110, n111, n112, n113, n114, n115, n116, n117, n118, n119,
         n120, n121, n122, n123, n124, n125, n126, n127, n128, n129, n130,
         n131, n132, n133, n134, n135, n136, n137, n138, n139, n140, n141,
         n142, n143, n144, n145, n146, n147, n148, n149, n150, n151, n152,
         n153, n154, n155, n156, n157, n158, n159, n160, n161, n162, n163,
         n164, n165, n166, n167, n168, n169, n170, n171, n172, n173, n174,
         n175, n176, n177, n178, n179, n180, n181, n182, n183, n184, n185,
         n186, n187, n188, n189, n190, n191, n192, n193, n194, n195, n196,
         n197, n198, n199, n200, n201, n202, n203, n204, n205;
  wire   [15:0] count;

  FD4 \count_reg[15]  ( .D(n72), .CP(pclk), .SD(preset_n), .Q(count[15]), .QN(
        n201) );
  FD4 \count_reg[14]  ( .D(n58), .CP(pclk), .SD(preset_n), .Q(count[14]), .QN(
        n200) );
  FD4 \count_reg[13]  ( .D(n59), .CP(pclk), .SD(preset_n), .Q(count[13]), .QN(
        n204) );
  FD4 \count_reg[12]  ( .D(n60), .CP(pclk), .SD(preset_n), .Q(count[12]), .QN(
        n205) );
  FD4 \count_reg[11]  ( .D(n61), .CP(pclk), .SD(preset_n), .Q(count[11]) );
  FD4 \count_reg[10]  ( .D(n62), .CP(pclk), .SD(preset_n), .Q(count[10]), .QN(
        n196) );
  FD4 \count_reg[9]  ( .D(n63), .CP(pclk), .SD(preset_n), .Q(count[9]) );
  FD4 \count_reg[8]  ( .D(n64), .CP(pclk), .SD(preset_n), .Q(count[8]), .QN(
        n203) );
  FD4 \count_reg[7]  ( .D(n65), .CP(pclk), .SD(preset_n), .Q(count[7]), .QN(
        n197) );
  FD4 \count_reg[6]  ( .D(n66), .CP(pclk), .SD(preset_n), .Q(count[6]) );
  FD4 \count_reg[5]  ( .D(n67), .CP(pclk), .SD(preset_n), .Q(count[5]), .QN(
        n202) );
  FD4 \count_reg[4]  ( .D(n68), .CP(pclk), .SD(preset_n), .Q(count[4]), .QN(
        n198) );
  FD4 \count_reg[3]  ( .D(n69), .CP(pclk), .SD(preset_n), .Q(count[3]), .QN(
        n195) );
  FD4 \count_reg[2]  ( .D(n70), .CP(pclk), .SD(preset_n), .Q(count[2]) );
  FD4 \count_reg[1]  ( .D(n71), .CP(pclk), .SD(preset_n), .Q(count[1]) );
  FD4 \count_reg[0]  ( .D(n73), .CP(pclk), .SD(preset_n), .Q(count[0]), .QN(
        n199) );
  FD4 ss_reg ( .D(n57), .CP(pclk), .SD(preset_n), .Q(ss), .QN(tip) );
  FD2 rcv_reg ( .D(n56), .CP(pclk), .CD(preset_n), .Q(rcv) );
  FD1 receive_data_reg ( .D(N85), .CP(pclk), .Q(receive_data) );
  AN2P U79 ( .A(rcv), .B(preset_n), .Z(N85) );
  IVP U80 ( .A(mstr_i), .Z(n75) );
  AO1P U81 ( .A(spi_mode[0]), .B(spiswai_i), .C(spi_mode[1]), .D(n75), .Z(n176) );
  IVP U82 ( .A(n176), .Z(n192) );
  NR2 U83 ( .A(send_data), .B(n192), .Z(n160) );
  ND2 U84 ( .A(n160), .B(n199), .Z(n125) );
  IVP U85 ( .A(BRvalue[7]), .Z(n78) );
  NR2 U86 ( .A(BRvalue[1]), .B(BRvalue[0]), .Z(n177) );
  IVP U87 ( .A(n177), .Z(n87) );
  NR2 U88 ( .A(n87), .B(BRvalue[2]), .Z(n86) );
  IVP U89 ( .A(n86), .Z(n83) );
  NR2 U90 ( .A(BRvalue[3]), .B(n83), .Z(n91) );
  IVP U91 ( .A(BRvalue[4]), .Z(n92) );
  ND2 U92 ( .A(n91), .B(n92), .Z(n98) );
  NR2 U93 ( .A(BRvalue[5]), .B(n98), .Z(n97) );
  IVP U94 ( .A(n97), .Z(n82) );
  NR2 U95 ( .A(n82), .B(BRvalue[6]), .Z(n81) );
  ND2 U96 ( .A(n78), .B(n81), .Z(n80) );
  NR2 U97 ( .A(n80), .B(BRvalue[8]), .Z(n77) );
  IVP U98 ( .A(n77), .Z(n106) );
  NR2 U99 ( .A(BRvalue[9]), .B(n106), .Z(n105) );
  IVP U100 ( .A(n105), .Z(n76) );
  NR2 U101 ( .A(n76), .B(BRvalue[10]), .Z(n110) );
  AO6 U102 ( .A(BRvalue[10]), .B(n76), .C(n110), .Z(n113) );
  AO6 U103 ( .A(BRvalue[8]), .B(n80), .C(n77), .Z(n191) );
  OR2P U104 ( .A(n78), .B(n81), .Z(n79) );
  ND2 U105 ( .A(n80), .B(n79), .Z(n186) );
  AO6 U106 ( .A(BRvalue[6]), .B(n82), .C(n81), .Z(n183) );
  AO6 U107 ( .A(BRvalue[3]), .B(n83), .C(n91), .Z(n96) );
  AO3 U108 ( .A(n198), .B(BRvalue[1]), .C(BRvalue[0]), .D(n195), .Z(n85) );
  ND2 U109 ( .A(n198), .B(BRvalue[1]), .Z(n84) );
  AO3 U110 ( .A(BRvalue[1]), .B(BRvalue[0]), .C(n85), .D(n84), .Z(n90) );
  AO6 U111 ( .A(BRvalue[2]), .B(n87), .C(n86), .Z(n88) );
  ND2 U112 ( .A(count[5]), .B(n88), .Z(n89) );
  AO4 U113 ( .A(count[6]), .B(n96), .C(n88), .D(count[5]), .Z(n180) );
  AO6 U114 ( .A(n90), .B(n89), .C(n180), .Z(n95) );
  OR2P U115 ( .A(n92), .B(n91), .Z(n93) );
  ND2 U116 ( .A(n98), .B(n93), .Z(n99) );
  NR2 U117 ( .A(n99), .B(n197), .Z(n94) );
  AO1P U118 ( .A(n96), .B(count[6]), .C(n95), .D(n94), .Z(n101) );
  AO6 U119 ( .A(BRvalue[5]), .B(n98), .C(n97), .Z(n100) );
  EON1 U120 ( .A(count[8]), .B(n100), .C(n99), .D(n197), .Z(n185) );
  EON1 U121 ( .A(n101), .B(n185), .C(count[8]), .D(n100), .Z(n102) );
  AO5 U122 ( .A(n183), .B(count[9]), .C(n102), .Z(n103) );
  AO5 U123 ( .A(n196), .B(n186), .C(n103), .Z(n104) );
  AO5 U124 ( .A(count[11]), .B(n191), .C(n104), .Z(n109) );
  AO6 U125 ( .A(BRvalue[9]), .B(n106), .C(n105), .Z(n107) );
  ND2 U126 ( .A(count[12]), .B(n107), .Z(n108) );
  AO4 U127 ( .A(count[13]), .B(n113), .C(n107), .D(count[12]), .Z(n188) );
  AO6 U128 ( .A(n109), .B(n108), .C(n188), .Z(n112) );
  IVP U129 ( .A(n110), .Z(n114) );
  EO U130 ( .A(n114), .B(BRvalue[11]), .Z(n116) );
  AN2P U131 ( .A(n116), .B(count[14]), .Z(n111) );
  AO1P U132 ( .A(n113), .B(count[13]), .C(n112), .D(n111), .Z(n118) );
  NR2 U133 ( .A(BRvalue[11]), .B(n114), .Z(n115) );
  EN U134 ( .A(BRvalue[12]), .B(n115), .Z(n117) );
  AO4 U135 ( .A(count[15]), .B(n117), .C(n116), .D(count[14]), .Z(n194) );
  EON1 U136 ( .A(n118), .B(n194), .C(n117), .D(count[15]), .Z(n187) );
  ND2 U137 ( .A(n160), .B(n187), .Z(n175) );
  AO3 U138 ( .A(n176), .B(n199), .C(n125), .D(n175), .Z(n73) );
  IVP U139 ( .A(n160), .Z(n163) );
  AN2P U140 ( .A(count[0]), .B(count[1]), .Z(n132) );
  ND4 U141 ( .A(count[4]), .B(count[3]), .C(n132), .D(count[2]), .Z(n139) );
  ND2 U142 ( .A(count[6]), .B(count[5]), .Z(n119) );
  NR2 U143 ( .A(n139), .B(n119), .Z(n146) );
  AN3 U144 ( .A(count[8]), .B(count[7]), .C(n146), .Z(n153) );
  AN3 U145 ( .A(count[10]), .B(count[9]), .C(n153), .Z(n161) );
  AN3 U146 ( .A(count[12]), .B(count[11]), .C(n161), .Z(n121) );
  NR2 U147 ( .A(send_data), .B(n121), .Z(n120) );
  NR2 U148 ( .A(n192), .B(n120), .Z(n171) );
  AO7 U149 ( .A(count[13]), .B(n163), .C(n171), .Z(n172) );
  AO6 U150 ( .A(n160), .B(n200), .C(n172), .Z(n124) );
  AN2P U151 ( .A(n160), .B(n121), .Z(n169) );
  ND2 U152 ( .A(count[13]), .B(n169), .Z(n174) );
  NR2 U153 ( .A(n200), .B(n174), .Z(n122) );
  ND2 U154 ( .A(n201), .B(n122), .Z(n123) );
  AO3 U155 ( .A(n124), .B(n201), .C(n123), .D(n175), .Z(n72) );
  ND2 U156 ( .A(n160), .B(count[0]), .Z(n128) );
  ND2 U157 ( .A(n176), .B(n125), .Z(n126) );
  ND2 U158 ( .A(n126), .B(count[1]), .Z(n127) );
  AO3 U159 ( .A(count[1]), .B(n128), .C(n127), .D(n175), .Z(n71) );
  ND2 U160 ( .A(n160), .B(n132), .Z(n131) );
  AO7 U161 ( .A(send_data), .B(n132), .C(n176), .Z(n129) );
  ND2 U162 ( .A(n129), .B(count[2]), .Z(n130) );
  AO3 U163 ( .A(count[2]), .B(n131), .C(n130), .D(n175), .Z(n70) );
  ND2 U164 ( .A(n132), .B(count[2]), .Z(n133) );
  AO6 U165 ( .A(n160), .B(n133), .C(n192), .Z(n135) );
  NR2 U166 ( .A(n163), .B(n133), .Z(n182) );
  ND2 U167 ( .A(n195), .B(n182), .Z(n134) );
  AO3 U168 ( .A(n135), .B(n195), .C(n134), .D(n175), .Z(n69) );
  ND2 U169 ( .A(count[3]), .B(n182), .Z(n138) );
  AO7 U170 ( .A(count[3]), .B(n163), .C(n135), .Z(n136) );
  ND2 U171 ( .A(n136), .B(count[4]), .Z(n137) );
  AO3 U172 ( .A(count[4]), .B(n138), .C(n137), .D(n175), .Z(n68) );
  AO6 U173 ( .A(n160), .B(n139), .C(n192), .Z(n142) );
  NR2 U174 ( .A(n163), .B(n139), .Z(n141) );
  ND2 U175 ( .A(n202), .B(n141), .Z(n140) );
  AO3 U176 ( .A(n142), .B(n202), .C(n140), .D(n175), .Z(n67) );
  ND2 U177 ( .A(count[5]), .B(n141), .Z(n145) );
  AO7 U178 ( .A(count[5]), .B(n163), .C(n142), .Z(n143) );
  ND2 U179 ( .A(n143), .B(count[6]), .Z(n144) );
  AO3 U180 ( .A(count[6]), .B(n145), .C(n144), .D(n175), .Z(n66) );
  ND2 U181 ( .A(n160), .B(n146), .Z(n149) );
  AO7 U182 ( .A(send_data), .B(n146), .C(n176), .Z(n148) );
  ND2 U183 ( .A(n148), .B(count[7]), .Z(n147) );
  AO3 U184 ( .A(count[7]), .B(n149), .C(n147), .D(n175), .Z(n65) );
  AO6 U185 ( .A(n160), .B(n197), .C(n148), .Z(n152) );
  NR2 U186 ( .A(n197), .B(n149), .Z(n150) );
  ND2 U187 ( .A(n203), .B(n150), .Z(n151) );
  AO3 U188 ( .A(n152), .B(n203), .C(n151), .D(n175), .Z(n64) );
  ND2 U189 ( .A(n160), .B(n153), .Z(n159) );
  AO7 U190 ( .A(send_data), .B(n153), .C(n176), .Z(n156) );
  ND2 U191 ( .A(n156), .B(count[9]), .Z(n154) );
  AO3 U192 ( .A(count[9]), .B(n159), .C(n154), .D(n175), .Z(n63) );
  ND2 U193 ( .A(count[9]), .B(n196), .Z(n158) );
  NR2 U194 ( .A(n163), .B(count[9]), .Z(n155) );
  AO7 U195 ( .A(n156), .B(n155), .C(count[10]), .Z(n157) );
  AO3 U196 ( .A(n159), .B(n158), .C(n175), .D(n157), .Z(n62) );
  ND2 U197 ( .A(n160), .B(n161), .Z(n168) );
  AO7 U198 ( .A(send_data), .B(n161), .C(n176), .Z(n165) );
  ND2 U199 ( .A(n165), .B(count[11]), .Z(n162) );
  AO3 U200 ( .A(count[11]), .B(n168), .C(n162), .D(n175), .Z(n61) );
  ND2 U201 ( .A(count[11]), .B(n205), .Z(n167) );
  NR2 U202 ( .A(n163), .B(count[11]), .Z(n164) );
  AO7 U203 ( .A(n165), .B(n164), .C(count[12]), .Z(n166) );
  AO3 U204 ( .A(n168), .B(n167), .C(n175), .D(n166), .Z(n60) );
  ND2 U205 ( .A(n204), .B(n169), .Z(n170) );
  AO3 U206 ( .A(n171), .B(n204), .C(n170), .D(n175), .Z(n59) );
  ND2 U207 ( .A(n172), .B(count[14]), .Z(n173) );
  AO3 U208 ( .A(count[14]), .B(n174), .C(n173), .D(n175), .Z(n58) );
  AO7 U209 ( .A(n176), .B(tip), .C(n175), .Z(n57) );
  AO6 U210 ( .A(BRvalue[0]), .B(BRvalue[1]), .C(n177), .Z(n178) );
  AO4 U211 ( .A(BRvalue[0]), .B(count[3]), .C(count[4]), .D(n178), .Z(n179) );
  NR2 U212 ( .A(n180), .B(n179), .Z(n181) );
  AO3 U213 ( .A(count[9]), .B(n183), .C(n182), .D(n181), .Z(n184) );
  AO1P U214 ( .A(n196), .B(n186), .C(n185), .D(n184), .Z(n190) );
  NR2 U215 ( .A(n188), .B(n187), .Z(n189) );
  AO3 U216 ( .A(count[11]), .B(n191), .C(n190), .D(n189), .Z(n193) );
  EON1 U217 ( .A(n194), .B(n193), .C(n192), .D(rcv), .Z(n56) );
endmodule

