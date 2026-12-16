/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : X-2025.06
// Date      : Wed Aug 26 10:01:20 2026
/////////////////////////////////////////////////////////////


module br_gen ( pclk, preset_n, spi_mode, spiswai, sppr_i, spr_i, cphase, cpol, 
        ss_i, sclk, miso_receive_posedge, miso_receive_negedge, 
        mosi_send_posedge, mosi_send_negedge, baud_divisor );
  input [1:0] spi_mode;
  input [2:0] sppr_i;
  input [2:0] spr_i;
  output [12:0] baud_divisor;
  input pclk, preset_n, spiswai, cphase, cpol, ss_i;
  output sclk, miso_receive_posedge, miso_receive_negedge, mosi_send_posedge,
         mosi_send_negedge;
  wire   N65, N66, N67, N68, N69, N70, N71, N72, N73, N74, N75, N76, N77, N78,
         n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34,
         n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48,
         n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62,
         n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76,
         n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89, n90,
         n91, n92, n93, n94, n95, n96, n97, n98, n99, n100, n101, n102, n103,
         n104, n105, n106, n107, n108, n109, n110, n111, n112, n113, n114,
         n115, n116, n117, n118, n119, n120, n121, n122, n123, n124, n125,
         n126, n127, n128, n129, n130, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158,
         n159, n160, n161, n162, n163, n164, n165, n166, n167, n168, n169;
  wire   [12:0] count;
  assign baud_divisor[12] = 1'b0;
  assign baud_divisor[11] = 1'b0;

  FD2 sclk_reg ( .D(N65), .CP(pclk), .CD(preset_n), .Q(sclk) );
  FD2 \count_reg[12]  ( .D(N78), .CP(pclk), .CD(preset_n), .Q(count[12]) );
  FD2 \count_reg[11]  ( .D(N77), .CP(pclk), .CD(preset_n), .Q(count[11]), .QN(
        n166) );
  FD2 \count_reg[10]  ( .D(N76), .CP(pclk), .CD(preset_n), .Q(count[10]) );
  FD2 \count_reg[9]  ( .D(N75), .CP(pclk), .CD(preset_n), .Q(count[9]), .QN(
        n163) );
  FD2 \count_reg[8]  ( .D(N74), .CP(pclk), .CD(preset_n), .Q(count[8]) );
  FD2 \count_reg[7]  ( .D(N73), .CP(pclk), .CD(preset_n), .Q(count[7]), .QN(
        n165) );
  FD2 \count_reg[6]  ( .D(N72), .CP(pclk), .CD(preset_n), .Q(count[6]), .QN(
        n169) );
  FD2 \count_reg[5]  ( .D(N71), .CP(pclk), .CD(preset_n), .Q(count[5]), .QN(
        n164) );
  FD2 \count_reg[4]  ( .D(N70), .CP(pclk), .CD(preset_n), .Q(count[4]) );
  FD2 \count_reg[3]  ( .D(N69), .CP(pclk), .CD(preset_n), .QN(n162) );
  FD2 \count_reg[2]  ( .D(N68), .CP(pclk), .CD(preset_n), .Q(count[2]), .QN(
        n168) );
  FD2 \count_reg[1]  ( .D(N67), .CP(pclk), .CD(preset_n), .Q(count[1]), .QN(
        n161) );
  FD2 \count_reg[0]  ( .D(N66), .CP(pclk), .CD(preset_n), .Q(count[0]), .QN(
        n167) );
  FD2 miso_receive_posedge_reg ( .D(n24), .CP(pclk), .CD(preset_n), .Q(
        miso_receive_posedge) );
  FD2 miso_receive_negedge_reg ( .D(n23), .CP(pclk), .CD(preset_n), .Q(
        miso_receive_negedge) );
  FD2 mosi_send_posedge_reg ( .D(n22), .CP(pclk), .CD(preset_n), .Q(
        mosi_send_posedge) );
  FD2 mosi_send_negedge_reg ( .D(n21), .CP(pclk), .CD(preset_n), .Q(
        mosi_send_negedge) );
  IVP U50 ( .A(spr_i[0]), .Z(n37) );
  IVP U51 ( .A(spr_i[2]), .Z(n27) );
  NR2 U52 ( .A(n37), .B(n27), .Z(n36) );
  ND2 U53 ( .A(spr_i[1]), .B(n36), .Z(n142) );
  IVP U54 ( .A(sppr_i[0]), .Z(n45) );
  IVP U55 ( .A(sppr_i[1]), .Z(n25) );
  NR2 U56 ( .A(n45), .B(n25), .Z(n26) );
  AO6 U57 ( .A(n45), .B(n25), .C(n26), .Z(n51) );
  IVP U58 ( .A(n51), .Z(n42) );
  ND2 U59 ( .A(n37), .B(n27), .Z(n29) );
  NR2 U60 ( .A(spr_i[1]), .B(n29), .Z(n33) );
  EON1 U61 ( .A(n142), .B(n42), .C(n45), .D(n33), .Z(baud_divisor[1]) );
  ND2 U62 ( .A(n26), .B(sppr_i[2]), .Z(n59) );
  AO7 U63 ( .A(n26), .B(sppr_i[2]), .C(n59), .Z(n54) );
  ND2 U64 ( .A(spr_i[0]), .B(n27), .Z(n32) );
  NR2 U65 ( .A(spr_i[1]), .B(n32), .Z(n46) );
  AO2 U66 ( .A(n33), .B(n51), .C(n46), .D(n45), .Z(n28) );
  AO7 U67 ( .A(n54), .B(n142), .C(n28), .Z(baud_divisor[2]) );
  IVP U68 ( .A(spr_i[1]), .Z(n38) );
  NR2 U69 ( .A(n38), .B(n29), .Z(n48) );
  AO2 U70 ( .A(n46), .B(n51), .C(n48), .D(n45), .Z(n31) );
  IVP U71 ( .A(n54), .Z(n56) );
  ND2 U72 ( .A(n56), .B(n33), .Z(n30) );
  AO3 U73 ( .A(n59), .B(n142), .C(n31), .D(n30), .Z(baud_divisor[3]) );
  IVP U74 ( .A(n59), .Z(n55) );
  NR2 U75 ( .A(n38), .B(n32), .Z(n47) );
  AO2 U76 ( .A(n33), .B(n55), .C(n47), .D(n45), .Z(n35) );
  AO2 U77 ( .A(n56), .B(n46), .C(n51), .D(n48), .Z(n34) );
  ND2 U78 ( .A(n35), .B(n34), .Z(baud_divisor[4]) );
  ND2 U79 ( .A(n36), .B(n38), .Z(n58) );
  ND2 U80 ( .A(n37), .B(spr_i[2]), .Z(n39) );
  NR2 U81 ( .A(n38), .B(n39), .Z(n57) );
  AO2 U82 ( .A(n47), .B(n55), .C(n57), .D(n45), .Z(n41) );
  NR2 U83 ( .A(spr_i[1]), .B(n39), .Z(n52) );
  ND2 U84 ( .A(n56), .B(n52), .Z(n40) );
  AO3 U85 ( .A(n42), .B(n58), .C(n41), .D(n40), .Z(baud_divisor[7]) );
  AO2 U86 ( .A(n55), .B(n48), .C(n56), .D(n47), .Z(n44) );
  ND2 U87 ( .A(n51), .B(n52), .Z(n43) );
  AO3 U88 ( .A(sppr_i[0]), .B(n58), .C(n44), .D(n43), .Z(baud_divisor[6]) );
  AO2 U89 ( .A(n46), .B(n55), .C(n52), .D(n45), .Z(n50) );
  AO2 U90 ( .A(n56), .B(n48), .C(n51), .D(n47), .Z(n49) );
  ND2 U91 ( .A(n50), .B(n49), .Z(baud_divisor[5]) );
  AO2 U92 ( .A(n55), .B(n52), .C(n57), .D(n51), .Z(n53) );
  AO7 U93 ( .A(n54), .B(n58), .C(n53), .Z(baud_divisor[8]) );
  ND2 U94 ( .A(n55), .B(n57), .Z(n71) );
  IVP U95 ( .A(n71), .Z(baud_divisor[10]) );
  EON1 U96 ( .A(n59), .B(n58), .C(n57), .D(n56), .Z(baud_divisor[9]) );
  AN2P U97 ( .A(count[0]), .B(count[1]), .Z(n144) );
  ND2 U98 ( .A(count[2]), .B(n144), .Z(n146) );
  NR2 U99 ( .A(n162), .B(n146), .Z(n145) );
  ND2 U100 ( .A(count[4]), .B(n145), .Z(n148) );
  NR2 U101 ( .A(n164), .B(n148), .Z(n147) );
  ND2 U102 ( .A(count[6]), .B(n147), .Z(n150) );
  NR2 U103 ( .A(n165), .B(n150), .Z(n149) );
  ND2 U104 ( .A(count[8]), .B(n149), .Z(n151) );
  NR2 U105 ( .A(ss_i), .B(spi_mode[1]), .Z(n61) );
  ND2 U106 ( .A(spiswai), .B(spi_mode[0]), .Z(n60) );
  ND2 U107 ( .A(n61), .B(n60), .Z(n159) );
  EO1 U108 ( .A(n168), .B(baud_divisor[3]), .C(baud_divisor[3]), .D(n168), .Z(
        n77) );
  EON1 U109 ( .A(baud_divisor[4]), .B(n162), .C(n162), .D(baud_divisor[4]), 
        .Z(n74) );
  IVP U110 ( .A(n74), .Z(n117) );
  AO3 U111 ( .A(baud_divisor[2]), .B(baud_divisor[1]), .C(n77), .D(n117), .Z(
        n92) );
  IVP U112 ( .A(baud_divisor[1]), .Z(n103) );
  NR2 U113 ( .A(baud_divisor[3]), .B(n74), .Z(n62) );
  NR2 U114 ( .A(n77), .B(n62), .Z(n102) );
  ND2 U115 ( .A(n103), .B(n102), .Z(n91) );
  IVP U116 ( .A(baud_divisor[5]), .Z(n63) );
  OR3 U117 ( .A(baud_divisor[3]), .B(baud_divisor[4]), .C(baud_divisor[2]), 
        .Z(n104) );
  NR2 U118 ( .A(n104), .B(baud_divisor[1]), .Z(n64) );
  ND2 U119 ( .A(n63), .B(n64), .Z(n68) );
  OR2P U120 ( .A(baud_divisor[6]), .B(n68), .Z(n80) );
  NR2 U121 ( .A(baud_divisor[7]), .B(n80), .Z(n81) );
  IVP U122 ( .A(baud_divisor[8]), .Z(n120) );
  AO2 U123 ( .A(n120), .B(count[7]), .C(n165), .D(baud_divisor[8]), .Z(n100)
         );
  IVP U124 ( .A(baud_divisor[6]), .Z(n95) );
  AO2 U125 ( .A(n95), .B(n164), .C(count[5]), .D(baud_divisor[6]), .Z(n111) );
  EO1 U126 ( .A(n63), .B(count[4]), .C(count[4]), .D(n63), .Z(n105) );
  EN U127 ( .A(n64), .B(n105), .Z(n67) );
  EON1 U128 ( .A(baud_divisor[7]), .B(n169), .C(n169), .D(baud_divisor[7]), 
        .Z(n110) );
  IVP U129 ( .A(n110), .Z(n65) );
  AO6 U130 ( .A(n65), .B(n68), .C(n111), .Z(n66) );
  AO1P U131 ( .A(n111), .B(n68), .C(n67), .D(n66), .Z(n70) );
  ND2 U132 ( .A(n81), .B(n100), .Z(n69) );
  AO3 U133 ( .A(n81), .B(n100), .C(n70), .D(n69), .Z(n90) );
  AO2 U134 ( .A(baud_divisor[10]), .B(n163), .C(count[9]), .D(n71), .Z(n123)
         );
  ND2 U135 ( .A(n120), .B(n81), .Z(n72) );
  NR2 U136 ( .A(baud_divisor[9]), .B(n72), .Z(n88) );
  IVP U137 ( .A(baud_divisor[9]), .Z(n121) );
  EO1 U138 ( .A(n121), .B(count[8]), .C(count[8]), .D(n121), .Z(n97) );
  IVP U139 ( .A(n72), .Z(n84) );
  IVP U140 ( .A(baud_divisor[2]), .Z(n118) );
  AO2 U141 ( .A(n118), .B(count[1]), .C(n161), .D(baud_divisor[2]), .Z(n107)
         );
  NR2 U142 ( .A(n120), .B(n97), .Z(n73) );
  NR4 U143 ( .A(count[11]), .B(count[12]), .C(count[10]), .D(n73), .Z(n76) );
  AO2 U144 ( .A(baud_divisor[6]), .B(n110), .C(baud_divisor[3]), .D(n74), .Z(
        n75) );
  AO3 U145 ( .A(n118), .B(n77), .C(n76), .D(n75), .Z(n127) );
  NR2 U146 ( .A(count[0]), .B(n107), .Z(n78) );
  AO1P U147 ( .A(n107), .B(n103), .C(n127), .D(n78), .Z(n79) );
  ND2 U148 ( .A(count[0]), .B(baud_divisor[1]), .Z(n109) );
  AO3 U149 ( .A(n110), .B(n80), .C(n79), .D(n109), .Z(n83) );
  NR2 U150 ( .A(n81), .B(n97), .Z(n82) );
  AO1P U151 ( .A(n97), .B(n84), .C(n83), .D(n82), .Z(n87) );
  ND2 U152 ( .A(baud_divisor[10]), .B(n163), .Z(n85) );
  ND2 U153 ( .A(n88), .B(n85), .Z(n86) );
  AO3 U154 ( .A(n123), .B(n88), .C(n87), .D(n86), .Z(n89) );
  AO1P U155 ( .A(n92), .B(n91), .C(n90), .D(n89), .Z(n160) );
  NR2 U156 ( .A(n159), .B(n160), .Z(n143) );
  AO3 U157 ( .A(count[8]), .B(n149), .C(n151), .D(n143), .Z(n93) );
  IVP U158 ( .A(n93), .Z(N74) );
  AO3 U159 ( .A(count[6]), .B(n147), .C(n150), .D(n143), .Z(n94) );
  IVP U160 ( .A(n94), .Z(N72) );
  EO U161 ( .A(cphase), .B(cpol), .Z(n140) );
  IVP U162 ( .A(n140), .Z(n136) );
  NR2 U163 ( .A(baud_divisor[5]), .B(n104), .Z(n112) );
  ND2 U164 ( .A(n95), .B(n112), .Z(n96) );
  NR2 U165 ( .A(baud_divisor[7]), .B(n96), .Z(n119) );
  ND2 U166 ( .A(n97), .B(n100), .Z(n101) );
  ND2 U167 ( .A(n97), .B(n120), .Z(n98) );
  ND2 U168 ( .A(n119), .B(n98), .Z(n99) );
  AO4 U169 ( .A(n119), .B(n101), .C(n100), .D(n99), .Z(n130) );
  NR2 U170 ( .A(n102), .B(baud_divisor[2]), .Z(n128) );
  ND2 U171 ( .A(n103), .B(n167), .Z(n108) );
  EO1 U172 ( .A(n105), .B(n104), .C(n104), .D(n105), .Z(n106) );
  AO1P U173 ( .A(n109), .B(n108), .C(n107), .D(n106), .Z(n116) );
  AO3 U174 ( .A(baud_divisor[6]), .B(n110), .C(n112), .D(n111), .Z(n114) );
  OR3 U175 ( .A(n112), .B(n111), .C(n110), .Z(n113) );
  ND2 U176 ( .A(n114), .B(n113), .Z(n115) );
  AO3 U177 ( .A(n118), .B(n117), .C(n116), .D(n115), .Z(n126) );
  ND3 U178 ( .A(n121), .B(n120), .C(n119), .Z(n124) );
  IVP U179 ( .A(n123), .Z(n122) );
  AO2 U180 ( .A(n124), .B(n123), .C(baud_divisor[10]), .D(n122), .Z(n125) );
  NR4 U181 ( .A(n128), .B(n127), .C(n126), .D(n125), .Z(n129) );
  AN2P U182 ( .A(n130), .B(n129), .Z(n138) );
  AN2P U183 ( .A(sclk), .B(n140), .Z(n135) );
  AO2 U184 ( .A(n136), .B(mosi_send_negedge), .C(n138), .D(n135), .Z(n131) );
  IVP U185 ( .A(n131), .Z(n21) );
  AO3 U186 ( .A(count[4]), .B(n145), .C(n148), .D(n143), .Z(n132) );
  IVP U187 ( .A(n132), .Z(N70) );
  AO3 U188 ( .A(count[2]), .B(n144), .C(n146), .D(n143), .Z(n133) );
  IVP U189 ( .A(n133), .Z(N68) );
  NR2 U190 ( .A(sclk), .B(n140), .Z(n139) );
  AO2 U191 ( .A(n160), .B(n139), .C(n140), .D(miso_receive_posedge), .Z(n134)
         );
  IVP U192 ( .A(n134), .Z(n24) );
  AO2 U193 ( .A(n136), .B(miso_receive_negedge), .C(n160), .D(n135), .Z(n137)
         );
  IVP U194 ( .A(n137), .Z(n23) );
  AO2 U195 ( .A(n140), .B(mosi_send_posedge), .C(n139), .D(n138), .Z(n141) );
  IVP U196 ( .A(n141), .Z(n22) );
  NR2 U198 ( .A(sppr_i[0]), .B(n142), .Z(baud_divisor[0]) );
  IVP U199 ( .A(n143), .Z(n156) );
  NR2 U200 ( .A(count[0]), .B(n156), .Z(N66) );
  AO1P U201 ( .A(n167), .B(n161), .C(n144), .D(n156), .Z(N67) );
  AO1P U202 ( .A(n162), .B(n146), .C(n145), .D(n156), .Z(N69) );
  AO1P U203 ( .A(n164), .B(n148), .C(n147), .D(n156), .Z(N71) );
  AO1P U204 ( .A(n165), .B(n150), .C(n149), .D(n156), .Z(N73) );
  NR2 U205 ( .A(n163), .B(n151), .Z(n153) );
  AO1P U206 ( .A(n163), .B(n151), .C(n153), .D(n156), .Z(N75) );
  NR2 U207 ( .A(count[10]), .B(n153), .Z(n152) );
  AO1P U208 ( .A(count[10]), .B(n153), .C(n156), .D(n152), .Z(N76) );
  ND2 U209 ( .A(count[10]), .B(n153), .Z(n154) );
  NR2 U210 ( .A(n166), .B(n154), .Z(n157) );
  AO1P U211 ( .A(n166), .B(n154), .C(n157), .D(n156), .Z(N77) );
  NR2 U212 ( .A(count[12]), .B(n157), .Z(n155) );
  AO1P U213 ( .A(count[12]), .B(n157), .C(n156), .D(n155), .Z(N78) );
  NR2 U214 ( .A(sclk), .B(n160), .Z(n158) );
  AO1P U215 ( .A(sclk), .B(n160), .C(n159), .D(n158), .Z(N65) );
endmodule

