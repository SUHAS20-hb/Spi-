/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : X-2025.06
// Date      : Thu Aug 27 10:05:51 2026
/////////////////////////////////////////////////////////////


module shift_reg ( pclk, preset_n, ss_i, send_data_i, lsbfe_i, cphase_i, 
        cpol_i, miso_receive_sclk, miso_receive_sclk_0, mosi_sent_sclk, 
        mosi_sent_sclk_0, data_mosi_i, miso_i, receive_data_i, mosi_o, 
        data_miso_o );
  input [7:0] data_mosi_i;
  output [7:0] data_miso_o;
  input pclk, preset_n, ss_i, send_data_i, lsbfe_i, cphase_i, cpol_i,
         miso_receive_sclk, miso_receive_sclk_0, mosi_sent_sclk,
         mosi_sent_sclk_0, miso_i, receive_data_i;
  output mosi_o;
  wire   n116, n117, n118, n119, n120, n121, n122, n123, n124, n125, n126,
         n127, n128, n129, n130, n131, n132, n133, n134, n135, n136, n137,
         n138, n139, n140, n141, n142, n143, n144, n145, n146, n147, n148,
         n149, n150, n151, n152, n153, n154, n155, n156, n157, n158, n159,
         n160, n161, n162, n163, n164, n165, n166, n167, n168, n169, n170,
         n171, n172, n173, n174, n175, n176, n177, n178, n179, n180, n181,
         n182, n183, n184, n185, n186, n187, n188, n189, n190, n191, n192,
         n193, n194, n195, n196, n197, n198, n199, n200, n201, n202, n203,
         n204, n205, n206, n207, n208, n209, n210, n211, n212, n213, n214,
         n215, n216, n217, n218, n219, n220, n221, n222, n223, n224, n225,
         n226, n227, n228, n229, n230, n231, n232, n233, n234, n235, n236,
         n237, n238, n239, n240, n241, n242, n243, n244, n245, n246, n247,
         n248, n249, n250, n251, n252, n253, n254, n255, n256, n257;
  wire   [7:0] shift_reg;
  wire   [2:0] count;
  wire   [2:0] count1;
  wire   [2:0] count2;
  wire   [2:0] count3;

  FD2 \shift_reg_reg[7]  ( .D(n123), .CP(pclk), .CD(preset_n), .Q(shift_reg[7]) );
  FD2 \shift_reg_reg[6]  ( .D(n122), .CP(pclk), .CD(preset_n), .Q(shift_reg[6]) );
  FD2 \shift_reg_reg[5]  ( .D(n121), .CP(pclk), .CD(preset_n), .Q(shift_reg[5]) );
  FD2 \shift_reg_reg[4]  ( .D(n120), .CP(pclk), .CD(preset_n), .Q(shift_reg[4]) );
  FD2 \shift_reg_reg[3]  ( .D(n119), .CP(pclk), .CD(preset_n), .Q(shift_reg[3]) );
  FD2 \shift_reg_reg[2]  ( .D(n118), .CP(pclk), .CD(preset_n), .Q(shift_reg[2]) );
  FD2 \shift_reg_reg[1]  ( .D(n117), .CP(pclk), .CD(preset_n), .Q(shift_reg[1]) );
  FD2 \shift_reg_reg[0]  ( .D(n116), .CP(pclk), .CD(preset_n), .Q(shift_reg[0]), .QN(n256) );
  FD2 \count_reg[0]  ( .D(n130), .CP(pclk), .CD(preset_n), .Q(count[0]) );
  FD2 \count_reg[1]  ( .D(n128), .CP(pclk), .CD(preset_n), .Q(count[1]), .QN(
        n244) );
  FD2 \count_reg[2]  ( .D(n129), .CP(pclk), .CD(preset_n), .Q(count[2]) );
  FD2 mosi_o_reg ( .D(n127), .CP(pclk), .CD(preset_n), .Q(mosi_o) );
  FD2 \count2_reg[0]  ( .D(n141), .CP(pclk), .CD(preset_n), .Q(count2[0]), 
        .QN(n242) );
  FD2 \count2_reg[1]  ( .D(n139), .CP(pclk), .CD(preset_n), .Q(count2[1]), 
        .QN(n240) );
  FD2 \count2_reg[2]  ( .D(n140), .CP(pclk), .CD(preset_n), .Q(count2[2]), 
        .QN(n252) );
  FD2 \temp_reg_reg[0]  ( .D(n138), .CP(pclk), .CD(preset_n), .QN(n246) );
  FD2 \temp_reg_reg[4]  ( .D(n134), .CP(pclk), .CD(preset_n), .QN(n250) );
  FD2 \temp_reg_reg[2]  ( .D(n136), .CP(pclk), .CD(preset_n), .QN(n248) );
  FD2 \temp_reg_reg[6]  ( .D(n132), .CP(pclk), .CD(preset_n), .QN(n253) );
  FD2 \temp_reg_reg[1]  ( .D(n137), .CP(pclk), .CD(preset_n), .QN(n247) );
  FD2 \temp_reg_reg[5]  ( .D(n133), .CP(pclk), .CD(preset_n), .QN(n251) );
  FD2 \temp_reg_reg[3]  ( .D(n135), .CP(pclk), .CD(preset_n), .QN(n249) );
  FD2 \temp_reg_reg[7]  ( .D(n131), .CP(pclk), .CD(preset_n), .QN(n254) );
  FD4 \count1_reg[0]  ( .D(n126), .CP(pclk), .SD(preset_n), .Q(count1[0]) );
  FD4 \count1_reg[1]  ( .D(n124), .CP(pclk), .SD(preset_n), .Q(count1[1]), 
        .QN(n245) );
  FD4 \count1_reg[2]  ( .D(n125), .CP(pclk), .SD(preset_n), .Q(count1[2]), 
        .QN(n255) );
  FD4 \count3_reg[0]  ( .D(n144), .CP(pclk), .SD(preset_n), .Q(count3[0]), 
        .QN(n243) );
  FD4 \count3_reg[2]  ( .D(n143), .CP(pclk), .SD(preset_n), .Q(count3[2]), 
        .QN(n257) );
  FD4 \count3_reg[1]  ( .D(n142), .CP(pclk), .SD(preset_n), .Q(count3[1]), 
        .QN(n241) );
  NR3 U155 ( .A(count3[0]), .B(lsbfe_i), .C(n190), .Z(n155) );
  NR3 U156 ( .A(count1[0]), .B(n195), .C(lsbfe_i), .Z(n223) );
  EO U157 ( .A(cpol_i), .B(cphase_i), .Z(n202) );
  IVP U158 ( .A(n202), .Z(n150) );
  ND2 U159 ( .A(mosi_sent_sclk), .B(n150), .Z(n146) );
  ND2 U160 ( .A(n202), .B(mosi_sent_sclk_0), .Z(n145) );
  ND2 U161 ( .A(n146), .B(n145), .Z(n217) );
  IVP U162 ( .A(lsbfe_i), .Z(n161) );
  ND2 U163 ( .A(n217), .B(n161), .Z(n147) );
  IVP U164 ( .A(n217), .Z(n195) );
  AO1P U165 ( .A(n147), .B(count1[0]), .C(ss_i), .D(n223), .Z(n148) );
  IVP U166 ( .A(n148), .Z(n126) );
  IVP U167 ( .A(receive_data_i), .Z(n149) );
  NR2 U168 ( .A(n246), .B(n149), .Z(data_miso_o[0]) );
  NR2 U169 ( .A(n247), .B(n149), .Z(data_miso_o[1]) );
  NR2 U170 ( .A(n248), .B(n149), .Z(data_miso_o[2]) );
  NR2 U171 ( .A(n249), .B(n149), .Z(data_miso_o[3]) );
  NR2 U172 ( .A(n250), .B(n149), .Z(data_miso_o[4]) );
  NR2 U173 ( .A(n251), .B(n149), .Z(data_miso_o[5]) );
  NR2 U174 ( .A(n253), .B(n149), .Z(data_miso_o[6]) );
  NR2 U175 ( .A(n254), .B(n149), .Z(data_miso_o[7]) );
  AO2 U176 ( .A(n202), .B(miso_receive_sclk_0), .C(miso_receive_sclk), .D(n150), .Z(n190) );
  NR2 U177 ( .A(lsbfe_i), .B(n190), .Z(n152) );
  IVP U178 ( .A(ss_i), .Z(n222) );
  IVP U179 ( .A(n155), .Z(n151) );
  AO3 U180 ( .A(n152), .B(n243), .C(n222), .D(n151), .Z(n144) );
  ND2 U181 ( .A(n155), .B(n241), .Z(n154) );
  ND2 U182 ( .A(count3[2]), .B(n154), .Z(n153) );
  AO3 U183 ( .A(count3[2]), .B(n154), .C(n222), .D(n153), .Z(n143) );
  AO3 U184 ( .A(n155), .B(n241), .C(n222), .D(n154), .Z(n142) );
  ND2 U185 ( .A(lsbfe_i), .B(n222), .Z(n194) );
  OR2P U186 ( .A(n194), .B(n190), .Z(n157) );
  NR2 U187 ( .A(n194), .B(n242), .Z(n189) );
  IVP U188 ( .A(n190), .Z(n162) );
  ND2 U189 ( .A(n189), .B(n162), .Z(n160) );
  IVP U190 ( .A(n160), .Z(n156) );
  AO1P U191 ( .A(n242), .B(n157), .C(ss_i), .D(n156), .Z(n141) );
  NR2 U192 ( .A(n240), .B(n160), .Z(n159) );
  NR2 U193 ( .A(count2[2]), .B(n159), .Z(n158) );
  AO1P U194 ( .A(count2[2]), .B(n159), .C(ss_i), .D(n158), .Z(n140) );
  AO1P U195 ( .A(n240), .B(n160), .C(ss_i), .D(n159), .Z(n139) );
  NR2 U196 ( .A(count2[0]), .B(n194), .Z(n183) );
  NR2 U197 ( .A(count2[2]), .B(count2[1]), .Z(n165) );
  NR2 U198 ( .A(count3[1]), .B(count3[0]), .Z(n175) );
  ND2 U199 ( .A(n222), .B(n161), .Z(n174) );
  NR2 U200 ( .A(count3[2]), .B(n174), .Z(n170) );
  AO2 U201 ( .A(n183), .B(n165), .C(n175), .D(n170), .Z(n163) );
  NR2 U202 ( .A(n190), .B(n163), .Z(n164) );
  ND2 U203 ( .A(miso_i), .B(n162), .Z(n191) );
  AO4 U204 ( .A(n246), .B(n164), .C(n163), .D(n191), .Z(n138) );
  NR2 U205 ( .A(count3[1]), .B(n243), .Z(n178) );
  AO2 U206 ( .A(n189), .B(n165), .C(n170), .D(n178), .Z(n166) );
  NR2 U207 ( .A(n190), .B(n166), .Z(n167) );
  AO4 U208 ( .A(n247), .B(n167), .C(n166), .D(n191), .Z(n137) );
  NR2 U209 ( .A(count2[2]), .B(n240), .Z(n171) );
  NR2 U210 ( .A(count3[0]), .B(n241), .Z(n182) );
  AO2 U211 ( .A(n183), .B(n171), .C(n170), .D(n182), .Z(n168) );
  NR2 U212 ( .A(n190), .B(n168), .Z(n169) );
  AO4 U213 ( .A(n248), .B(n169), .C(n168), .D(n191), .Z(n136) );
  NR2 U214 ( .A(n241), .B(n243), .Z(n187) );
  AO2 U215 ( .A(n189), .B(n171), .C(n170), .D(n187), .Z(n172) );
  NR2 U216 ( .A(n190), .B(n172), .Z(n173) );
  AO4 U217 ( .A(n249), .B(n173), .C(n172), .D(n191), .Z(n135) );
  NR2 U218 ( .A(count2[1]), .B(n252), .Z(n179) );
  NR2 U219 ( .A(n257), .B(n174), .Z(n186) );
  AO2 U220 ( .A(n183), .B(n179), .C(n175), .D(n186), .Z(n176) );
  NR2 U221 ( .A(n190), .B(n176), .Z(n177) );
  AO4 U222 ( .A(n250), .B(n177), .C(n176), .D(n191), .Z(n134) );
  AO2 U223 ( .A(n189), .B(n179), .C(n178), .D(n186), .Z(n180) );
  NR2 U224 ( .A(n190), .B(n180), .Z(n181) );
  AO4 U225 ( .A(n251), .B(n181), .C(n180), .D(n191), .Z(n133) );
  NR2 U226 ( .A(n252), .B(n240), .Z(n188) );
  AO2 U227 ( .A(n183), .B(n188), .C(n182), .D(n186), .Z(n184) );
  NR2 U228 ( .A(n190), .B(n184), .Z(n185) );
  AO4 U229 ( .A(n253), .B(n185), .C(n184), .D(n191), .Z(n132) );
  AO2 U230 ( .A(n189), .B(n188), .C(n187), .D(n186), .Z(n192) );
  NR2 U231 ( .A(n190), .B(n192), .Z(n193) );
  AO4 U232 ( .A(n254), .B(n193), .C(n192), .D(n191), .Z(n131) );
  NR2 U233 ( .A(n195), .B(n194), .Z(n196) );
  ND2 U234 ( .A(count[0]), .B(n196), .Z(n201) );
  IVP U235 ( .A(n201), .Z(n198) );
  AO6 U236 ( .A(count[0]), .B(n222), .C(n196), .Z(n197) );
  NR2 U237 ( .A(n198), .B(n197), .Z(n130) );
  NR2 U238 ( .A(n244), .B(n201), .Z(n200) );
  NR2 U239 ( .A(count[2]), .B(n200), .Z(n199) );
  AO1P U240 ( .A(count[2]), .B(n200), .C(ss_i), .D(n199), .Z(n129) );
  AO1P U241 ( .A(n244), .B(n201), .C(ss_i), .D(n200), .Z(n128) );
  NR2 U242 ( .A(n202), .B(lsbfe_i), .Z(n215) );
  MUX81P U243 ( .D0(shift_reg[0]), .D1(shift_reg[2]), .D2(shift_reg[1]), .D3(
        shift_reg[3]), .D4(shift_reg[4]), .D5(shift_reg[6]), .D6(shift_reg[5]), 
        .D7(shift_reg[7]), .A(count[1]), .B(count[0]), .C(count[2]), .Z(n214)
         );
  AO2 U244 ( .A(count1[2]), .B(shift_reg[7]), .C(shift_reg[3]), .D(n255), .Z(
        n205) );
  NR2 U245 ( .A(count1[1]), .B(count1[2]), .Z(n219) );
  IVP U246 ( .A(n219), .Z(n203) );
  ND2 U247 ( .A(count1[2]), .B(n245), .Z(n207) );
  AO4 U248 ( .A(shift_reg[1]), .B(n203), .C(shift_reg[5]), .D(n207), .Z(n204)
         );
  AO6 U249 ( .A(count1[1]), .B(n205), .C(n204), .Z(n211) );
  AO2 U250 ( .A(count1[2]), .B(shift_reg[6]), .C(shift_reg[2]), .D(n255), .Z(
        n206) );
  AO2 U251 ( .A(count1[1]), .B(n206), .C(n219), .D(n256), .Z(n210) );
  NR2 U252 ( .A(shift_reg[4]), .B(n207), .Z(n208) );
  NR2 U253 ( .A(count1[0]), .B(n208), .Z(n209) );
  AO2 U254 ( .A(n211), .B(count1[0]), .C(n210), .D(n209), .Z(n212) );
  ND2 U255 ( .A(n212), .B(n215), .Z(n213) );
  AO7 U256 ( .A(n215), .B(n214), .C(n213), .Z(n218) );
  NR2 U257 ( .A(mosi_o), .B(n217), .Z(n216) );
  AO1P U258 ( .A(n218), .B(n217), .C(ss_i), .D(n216), .Z(n127) );
  ND2 U259 ( .A(n223), .B(n245), .Z(n221) );
  AO2 U260 ( .A(count1[2]), .B(n221), .C(n219), .D(n223), .Z(n220) );
  ND2 U261 ( .A(n220), .B(n222), .Z(n125) );
  AO3 U262 ( .A(n223), .B(n245), .C(n222), .D(n221), .Z(n124) );
  IVP U263 ( .A(send_data_i), .Z(n236) );
  ND2 U264 ( .A(shift_reg[7]), .B(n236), .Z(n225) );
  ND2 U265 ( .A(send_data_i), .B(data_mosi_i[7]), .Z(n224) );
  ND2 U266 ( .A(n225), .B(n224), .Z(n123) );
  ND2 U267 ( .A(shift_reg[6]), .B(n236), .Z(n227) );
  ND2 U268 ( .A(send_data_i), .B(data_mosi_i[6]), .Z(n226) );
  ND2 U269 ( .A(n227), .B(n226), .Z(n122) );
  ND2 U270 ( .A(shift_reg[5]), .B(n236), .Z(n229) );
  ND2 U271 ( .A(send_data_i), .B(data_mosi_i[5]), .Z(n228) );
  ND2 U272 ( .A(n229), .B(n228), .Z(n121) );
  ND2 U273 ( .A(shift_reg[4]), .B(n236), .Z(n231) );
  ND2 U274 ( .A(send_data_i), .B(data_mosi_i[4]), .Z(n230) );
  ND2 U275 ( .A(n231), .B(n230), .Z(n120) );
  ND2 U276 ( .A(shift_reg[3]), .B(n236), .Z(n233) );
  ND2 U277 ( .A(send_data_i), .B(data_mosi_i[3]), .Z(n232) );
  ND2 U278 ( .A(n233), .B(n232), .Z(n119) );
  ND2 U279 ( .A(shift_reg[2]), .B(n236), .Z(n235) );
  ND2 U280 ( .A(send_data_i), .B(data_mosi_i[2]), .Z(n234) );
  ND2 U281 ( .A(n235), .B(n234), .Z(n118) );
  ND2 U282 ( .A(shift_reg[1]), .B(n236), .Z(n238) );
  ND2 U283 ( .A(send_data_i), .B(data_mosi_i[1]), .Z(n237) );
  ND2 U284 ( .A(n238), .B(n237), .Z(n117) );
  ND2 U285 ( .A(data_mosi_i[0]), .B(send_data_i), .Z(n239) );
  AO7 U286 ( .A(send_data_i), .B(n256), .C(n239), .Z(n116) );
endmodule

