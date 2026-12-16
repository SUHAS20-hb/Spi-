/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : X-2025.06
// Date      : Mon Aug 31 15:24:13 2026
/////////////////////////////////////////////////////////////


module apb_slave ( pclk, preset_n, paddr, pwrite, psel, penable, pwdata, ss, 
        miso_data, receive_data, tip, prdata, mstr, cpol, cphase, lsbfe, 
        spiswai, sppr, spr, spi_int, pready, pslvrr, send_data, mosi_data, 
        spi_mode_o );
  input [2:0] paddr;
  input [7:0] pwdata;
  input [7:0] miso_data;
  output [7:0] prdata;
  output [2:0] sppr;
  output [2:0] spr;
  output [7:0] mosi_data;
  output [1:0] spi_mode_o;
  input pclk, preset_n, pwrite, psel, penable, ss, receive_data, tip;
  output mstr, cpol, cphase, lsbfe, spiswai, spi_int, pready, pslvrr,
         send_data;
  wire   \apb_ps[0] , \spi_nextmode[1] , spi_CR1_1, N164, N165, N166, N167,
         N168, N169, N170, N171, n120, n121, n122, n123, n124, n125, n126,
         n127, n128, n129, n130, n131, n132, n133, n134, n135, n136, n137,
         n138, n139, n140, n141, n142, n143, n145, n147, n148, n149, n150,
         n151, n152, n153, n154, n155, n156, n157, n158, n159, n160, n161,
         n162, n163, n164, n165, n166, n167, n168, n169, n170, n171, n172,
         n173, n174, n175, n176, n177, n178, n179, n180, n181, n182, n183,
         n184, n185, n186, n187, n188, n189, n190, n191, n192, n193, n194,
         n195, n196, n197, n198, n199, n200, n201, n202, n203, n204, n205,
         n206, n207, n208, n209, n210, n211, n212, n213, n214, n215, n216,
         n217, n218, n219, n220, n221, n222, n223, n224, n225, n226, n227,
         n228, n229, n230, n231, n232, n233, n234, n235, n236, n237, n238,
         n239, n240, n241, n242, n243, n244, n245, n246, n247, n248, n249,
         n250, n251, n252, n253, n254, n255, n256, n257, n258, n259, n260,
         n261, n262, n263, n264, n265, n266, n267;
  wire   [1:0] apb_ns;
  wire   [7:5] spi_CR1;
  wire   [7:0] spi_DR;

  FD2 \apb_ps_reg[0]  ( .D(apb_ns[0]), .CP(pclk), .CD(preset_n), .Q(
        \apb_ps[0] ) );
  FD2 \apb_ps_reg[1]  ( .D(apb_ns[1]), .CP(pclk), .CD(preset_n), .QN(n261) );
  FD2 \spi_CR2_reg[1]  ( .D(n143), .CP(pclk), .CD(preset_n), .Q(spiswai), .QN(
        n262) );
  FD2 \spi_BR_reg[6]  ( .D(n142), .CP(pclk), .CD(preset_n), .Q(sppr[2]) );
  FD2 \spi_BR_reg[5]  ( .D(n141), .CP(pclk), .CD(preset_n), .Q(sppr[1]) );
  FD2 \spi_BR_reg[4]  ( .D(n140), .CP(pclk), .CD(preset_n), .Q(sppr[0]) );
  FD2 \spi_BR_reg[2]  ( .D(n139), .CP(pclk), .CD(preset_n), .Q(spr[2]) );
  FD2 \spi_BR_reg[1]  ( .D(n138), .CP(pclk), .CD(preset_n), .Q(spr[1]) );
  FD2 \spi_BR_reg[0]  ( .D(n137), .CP(pclk), .CD(preset_n), .Q(spr[0]) );
  FD2 \spi_CR1_reg[7]  ( .D(n136), .CP(pclk), .CD(preset_n), .Q(spi_CR1[7]), 
        .QN(n260) );
  FD2 \spi_CR1_reg[6]  ( .D(n135), .CP(pclk), .CD(preset_n), .Q(spi_CR1[6]) );
  FD2 \spi_mode_reg[0]  ( .D(n145), .CP(pclk), .CD(preset_n), .Q(spi_mode_o[0]) );
  FD2 \spi_mode_reg[1]  ( .D(\spi_nextmode[1] ), .CP(pclk), .CD(preset_n), .Q(
        spi_mode_o[1]), .QN(n267) );
  FD2 \spi_CR1_reg[5]  ( .D(n134), .CP(pclk), .CD(preset_n), .Q(spi_CR1[5]), 
        .QN(n264) );
  FD2 \spi_CR1_reg[4]  ( .D(n133), .CP(pclk), .CD(preset_n), .Q(mstr), .QN(
        n265) );
  FD2 \spi_CR1_reg[3]  ( .D(n132), .CP(pclk), .CD(preset_n), .Q(cpol) );
  FD2 \spi_CR1_reg[1]  ( .D(n130), .CP(pclk), .CD(preset_n), .Q(spi_CR1_1) );
  FD2 \spi_CR1_reg[0]  ( .D(n129), .CP(pclk), .CD(preset_n), .Q(lsbfe) );
  FD2 \spi_DR_reg[0]  ( .D(N164), .CP(pclk), .CD(preset_n), .Q(spi_DR[0]), 
        .QN(n254) );
  FD2 \spi_DR_reg[1]  ( .D(N165), .CP(pclk), .CD(preset_n), .Q(spi_DR[1]), 
        .QN(n258) );
  FD2 \spi_DR_reg[2]  ( .D(N166), .CP(pclk), .CD(preset_n), .Q(spi_DR[2]), 
        .QN(n255) );
  FD2 \spi_DR_reg[3]  ( .D(N167), .CP(pclk), .CD(preset_n), .Q(spi_DR[3]), 
        .QN(n266) );
  FD2 \spi_DR_reg[4]  ( .D(N168), .CP(pclk), .CD(preset_n), .Q(spi_DR[4]), 
        .QN(n256) );
  FD2 \spi_DR_reg[5]  ( .D(N169), .CP(pclk), .CD(preset_n), .Q(spi_DR[5]), 
        .QN(n263) );
  FD2 \spi_DR_reg[6]  ( .D(N170), .CP(pclk), .CD(preset_n), .Q(spi_DR[6]), 
        .QN(n257) );
  FD2 \spi_DR_reg[7]  ( .D(N171), .CP(pclk), .CD(preset_n), .Q(spi_DR[7]), 
        .QN(n259) );
  FD2 send_data_reg ( .D(n128), .CP(pclk), .CD(preset_n), .Q(send_data) );
  FD4 \spi_CR1_reg[2]  ( .D(n131), .CP(pclk), .SD(preset_n), .Q(cphase) );
  FD2 \mosi_data_reg[0]  ( .D(n127), .CP(pclk), .CD(preset_n), .Q(mosi_data[0]) );
  FD2 \mosi_data_reg[1]  ( .D(n126), .CP(pclk), .CD(preset_n), .Q(mosi_data[1]) );
  FD2 \mosi_data_reg[2]  ( .D(n125), .CP(pclk), .CD(preset_n), .Q(mosi_data[2]) );
  FD2 \mosi_data_reg[3]  ( .D(n124), .CP(pclk), .CD(preset_n), .Q(mosi_data[3]) );
  FD2 \mosi_data_reg[4]  ( .D(n123), .CP(pclk), .CD(preset_n), .Q(mosi_data[4]) );
  FD2 \mosi_data_reg[5]  ( .D(n122), .CP(pclk), .CD(preset_n), .Q(mosi_data[5]) );
  FD2 \mosi_data_reg[6]  ( .D(n121), .CP(pclk), .CD(preset_n), .Q(mosi_data[6]) );
  FD2 \mosi_data_reg[7]  ( .D(n120), .CP(pclk), .CD(preset_n), .Q(mosi_data[7]) );
  NR2 U169 ( .A(\apb_ps[0] ), .B(n261), .Z(pready) );
  ND2 U170 ( .A(pready), .B(pwrite), .Z(n250) );
  IVP U171 ( .A(n250), .Z(n248) );
  IVP U172 ( .A(paddr[2]), .Z(n147) );
  ND2 U173 ( .A(paddr[1]), .B(n147), .Z(n218) );
  NR2 U174 ( .A(paddr[0]), .B(n218), .Z(n228) );
  ND2 U175 ( .A(n248), .B(n228), .Z(n149) );
  IVP U176 ( .A(n149), .Z(n239) );
  AO4 U177 ( .A(n149), .B(pwdata[2]), .C(spr[2]), .D(n239), .Z(n148) );
  IVP U178 ( .A(n148), .Z(n139) );
  AO4 U179 ( .A(n149), .B(pwdata[0]), .C(spr[0]), .D(n239), .Z(n150) );
  IVP U180 ( .A(n150), .Z(n137) );
  OR2P U181 ( .A(paddr[1]), .B(paddr[2]), .Z(n213) );
  NR2 U182 ( .A(paddr[0]), .B(n213), .Z(n233) );
  ND2 U183 ( .A(n248), .B(n233), .Z(n243) );
  IVP U184 ( .A(n243), .Z(n246) );
  AO4 U185 ( .A(n243), .B(pwdata[3]), .C(cpol), .D(n246), .Z(n151) );
  IVP U186 ( .A(n151), .Z(n132) );
  AO4 U187 ( .A(n243), .B(pwdata[0]), .C(lsbfe), .D(n246), .Z(n152) );
  IVP U188 ( .A(n152), .Z(n129) );
  AO4 U189 ( .A(n243), .B(pwdata[2]), .C(cphase), .D(n246), .Z(n153) );
  IVP U190 ( .A(n153), .Z(n131) );
  IVP U191 ( .A(tip), .Z(pslvrr) );
  NR3 U192 ( .A(spi_CR1_1), .B(ss), .C(n265), .Z(n220) );
  ND4 U193 ( .A(n258), .B(n255), .C(n263), .D(n257), .Z(n155) );
  ND4 U194 ( .A(n254), .B(n266), .C(n256), .D(n259), .Z(n154) );
  NR2 U195 ( .A(n155), .B(n154), .Z(n223) );
  IVP U196 ( .A(n223), .Z(n229) );
  NR2 U197 ( .A(n220), .B(n229), .Z(n156) );
  AO4 U198 ( .A(n260), .B(n156), .C(n264), .D(n229), .Z(spi_int) );
  OR2P U199 ( .A(spi_CR1[6]), .B(spi_mode_o[0]), .Z(n158) );
  NR2 U200 ( .A(spi_mode_o[1]), .B(spi_mode_o[0]), .Z(n157) );
  AO1P U201 ( .A(spi_mode_o[1]), .B(n158), .C(n157), .D(n262), .Z(
        \spi_nextmode[1] ) );
  AN3 U202 ( .A(\apb_ps[0] ), .B(psel), .C(penable), .Z(n161) );
  NR2 U203 ( .A(\apb_ps[0] ), .B(penable), .Z(n159) );
  AO4 U204 ( .A(psel), .B(\apb_ps[0] ), .C(n261), .D(n159), .Z(n160) );
  NR2 U205 ( .A(n161), .B(n160), .Z(apb_ns[0]) );
  ND2 U206 ( .A(penable), .B(pready), .Z(n163) );
  ND2 U207 ( .A(n161), .B(n261), .Z(n162) );
  ND2 U208 ( .A(n163), .B(n162), .Z(apb_ns[1]) );
  IVP U209 ( .A(paddr[0]), .Z(n219) );
  NR2 U210 ( .A(paddr[1]), .B(n219), .Z(n164) );
  ND2 U211 ( .A(paddr[2]), .B(n164), .Z(n209) );
  NR2 U212 ( .A(n250), .B(n209), .Z(n205) );
  IVP U213 ( .A(pwdata[4]), .Z(n244) );
  AO2 U214 ( .A(spi_DR[4]), .B(pwdata[4]), .C(n244), .D(n256), .Z(n187) );
  IVP U215 ( .A(pwdata[6]), .Z(n241) );
  AO2 U216 ( .A(spi_DR[6]), .B(pwdata[6]), .C(n241), .D(n257), .Z(n186) );
  EO1 U217 ( .A(spi_DR[3]), .B(pwdata[3]), .C(pwdata[3]), .D(spi_DR[3]), .Z(
        n168) );
  IVP U218 ( .A(pwdata[7]), .Z(n240) );
  AO2 U219 ( .A(spi_DR[7]), .B(pwdata[7]), .C(n240), .D(n259), .Z(n167) );
  IVP U220 ( .A(pwdata[1]), .Z(n245) );
  AO2 U221 ( .A(spi_DR[1]), .B(pwdata[1]), .C(n245), .D(n258), .Z(n166) );
  IVP U222 ( .A(pwdata[5]), .Z(n242) );
  AO2 U223 ( .A(spi_DR[5]), .B(pwdata[5]), .C(n242), .D(n263), .Z(n165) );
  NR4 U224 ( .A(n168), .B(n167), .C(n166), .D(n165), .Z(n184) );
  EO1 U225 ( .A(miso_data[1]), .B(spi_DR[1]), .C(spi_DR[1]), .D(miso_data[1]), 
        .Z(n170) );
  NR2 U226 ( .A(miso_data[0]), .B(n254), .Z(n169) );
  AO1P U227 ( .A(miso_data[0]), .B(n254), .C(n170), .D(n169), .Z(n180) );
  EO1 U228 ( .A(spi_DR[3]), .B(miso_data[3]), .C(miso_data[3]), .D(spi_DR[3]), 
        .Z(n172) );
  NR2 U229 ( .A(miso_data[2]), .B(n255), .Z(n171) );
  AO1P U230 ( .A(miso_data[2]), .B(n255), .C(n172), .D(n171), .Z(n179) );
  EO1 U231 ( .A(miso_data[5]), .B(spi_DR[5]), .C(spi_DR[5]), .D(miso_data[5]), 
        .Z(n174) );
  NR2 U232 ( .A(miso_data[4]), .B(n256), .Z(n173) );
  AO1P U233 ( .A(miso_data[4]), .B(n256), .C(n174), .D(n173), .Z(n178) );
  EO1 U234 ( .A(spi_DR[7]), .B(miso_data[7]), .C(miso_data[7]), .D(spi_DR[7]), 
        .Z(n176) );
  NR2 U235 ( .A(miso_data[6]), .B(n257), .Z(n175) );
  AO1P U236 ( .A(miso_data[6]), .B(n257), .C(n176), .D(n175), .Z(n177) );
  ND4 U237 ( .A(n180), .B(n179), .C(n178), .D(n177), .Z(n183) );
  EO1 U238 ( .A(pwdata[2]), .B(n255), .C(n255), .D(pwdata[2]), .Z(n182) );
  EO1 U239 ( .A(pwdata[0]), .B(n254), .C(n254), .D(pwdata[0]), .Z(n181) );
  ND4 U240 ( .A(n184), .B(n183), .C(n182), .D(n181), .Z(n185) );
  NR4 U241 ( .A(n187), .B(spi_mode_o[1]), .C(n186), .D(n185), .Z(n188) );
  ND2 U242 ( .A(receive_data), .B(n267), .Z(n247) );
  AO1P U243 ( .A(pwrite), .B(pready), .C(n188), .D(n247), .Z(n204) );
  AO2 U244 ( .A(n205), .B(pwdata[0]), .C(miso_data[0]), .D(n204), .Z(n191) );
  IVP U245 ( .A(n188), .Z(n249) );
  AO2 U246 ( .A(pready), .B(pwrite), .C(n249), .D(n247), .Z(n189) );
  NR2 U247 ( .A(n205), .B(n189), .Z(n206) );
  ND2 U248 ( .A(spi_DR[0]), .B(n206), .Z(n190) );
  ND2 U249 ( .A(n191), .B(n190), .Z(N164) );
  AO2 U250 ( .A(n205), .B(pwdata[1]), .C(miso_data[1]), .D(n204), .Z(n193) );
  ND2 U251 ( .A(spi_DR[1]), .B(n206), .Z(n192) );
  ND2 U252 ( .A(n193), .B(n192), .Z(N165) );
  AO2 U253 ( .A(n205), .B(pwdata[2]), .C(miso_data[2]), .D(n204), .Z(n195) );
  ND2 U254 ( .A(spi_DR[2]), .B(n206), .Z(n194) );
  ND2 U255 ( .A(n195), .B(n194), .Z(N166) );
  AO2 U256 ( .A(n205), .B(pwdata[3]), .C(miso_data[3]), .D(n204), .Z(n197) );
  ND2 U257 ( .A(spi_DR[3]), .B(n206), .Z(n196) );
  ND2 U258 ( .A(n197), .B(n196), .Z(N167) );
  AO2 U259 ( .A(n205), .B(pwdata[4]), .C(miso_data[4]), .D(n204), .Z(n199) );
  ND2 U260 ( .A(spi_DR[4]), .B(n206), .Z(n198) );
  ND2 U261 ( .A(n199), .B(n198), .Z(N168) );
  AO2 U262 ( .A(n205), .B(pwdata[5]), .C(miso_data[5]), .D(n204), .Z(n201) );
  ND2 U263 ( .A(spi_DR[5]), .B(n206), .Z(n200) );
  ND2 U264 ( .A(n201), .B(n200), .Z(N169) );
  AO2 U265 ( .A(n205), .B(pwdata[6]), .C(miso_data[6]), .D(n204), .Z(n203) );
  ND2 U266 ( .A(spi_DR[6]), .B(n206), .Z(n202) );
  ND2 U267 ( .A(n203), .B(n202), .Z(N170) );
  AO2 U268 ( .A(n205), .B(pwdata[7]), .C(miso_data[7]), .D(n204), .Z(n208) );
  ND2 U269 ( .A(spi_DR[7]), .B(n206), .Z(n207) );
  ND2 U270 ( .A(n208), .B(n207), .Z(N171) );
  AO2 U271 ( .A(n228), .B(spr[0]), .C(n233), .D(lsbfe), .Z(n212) );
  IVP U272 ( .A(n209), .Z(n234) );
  ND2 U273 ( .A(spi_DR[0]), .B(n234), .Z(n211) );
  IVP U274 ( .A(pwrite), .Z(n210) );
  ND2 U275 ( .A(pready), .B(n210), .Z(n235) );
  AO6 U276 ( .A(n212), .B(n211), .C(n235), .Z(prdata[0]) );
  AO2 U277 ( .A(n228), .B(spr[1]), .C(n233), .D(spi_CR1_1), .Z(n215) );
  NR2 U278 ( .A(n219), .B(n213), .Z(n237) );
  AO2 U279 ( .A(n234), .B(spi_DR[1]), .C(spiswai), .D(n237), .Z(n214) );
  AO6 U280 ( .A(n215), .B(n214), .C(n235), .Z(prdata[1]) );
  AO2 U281 ( .A(n228), .B(spr[2]), .C(n233), .D(cphase), .Z(n217) );
  ND2 U282 ( .A(n234), .B(spi_DR[2]), .Z(n216) );
  AO6 U283 ( .A(n217), .B(n216), .C(n235), .Z(prdata[2]) );
  NR2 U284 ( .A(n219), .B(n218), .Z(n230) );
  AO2 U285 ( .A(n230), .B(n220), .C(n233), .D(cpol), .Z(n222) );
  ND2 U286 ( .A(n234), .B(spi_DR[3]), .Z(n221) );
  AO6 U287 ( .A(n222), .B(n221), .C(n235), .Z(prdata[3]) );
  AO2 U288 ( .A(n228), .B(sppr[0]), .C(n233), .D(mstr), .Z(n225) );
  AO2 U289 ( .A(n234), .B(spi_DR[4]), .C(n223), .D(n230), .Z(n224) );
  AO6 U290 ( .A(n225), .B(n224), .C(n235), .Z(prdata[4]) );
  AO2 U291 ( .A(n228), .B(sppr[1]), .C(n233), .D(spi_CR1[5]), .Z(n227) );
  ND2 U292 ( .A(n234), .B(spi_DR[5]), .Z(n226) );
  AO6 U293 ( .A(n227), .B(n226), .C(n235), .Z(prdata[5]) );
  AO2 U294 ( .A(n228), .B(sppr[2]), .C(n233), .D(spi_CR1[6]), .Z(n232) );
  AO2 U295 ( .A(n234), .B(spi_DR[6]), .C(n230), .D(n229), .Z(n231) );
  AO6 U296 ( .A(n232), .B(n231), .C(n235), .Z(prdata[6]) );
  AO2 U297 ( .A(n234), .B(spi_DR[7]), .C(n233), .D(spi_CR1[7]), .Z(n236) );
  NR2 U298 ( .A(n236), .B(n235), .Z(prdata[7]) );
  AO1P U299 ( .A(spi_mode_o[1]), .B(spiswai), .C(spi_CR1[6]), .D(spi_mode_o[0]), .Z(n145) );
  ND2 U300 ( .A(n248), .B(n237), .Z(n238) );
  EO1 U301 ( .A(n262), .B(n238), .C(n238), .D(pwdata[1]), .Z(n143) );
  EO1 U302 ( .A(n239), .B(n241), .C(sppr[2]), .D(n239), .Z(n142) );
  EO1 U303 ( .A(n239), .B(n242), .C(sppr[1]), .D(n239), .Z(n141) );
  EO1 U304 ( .A(n239), .B(n244), .C(sppr[0]), .D(n239), .Z(n140) );
  EO1 U305 ( .A(n239), .B(n245), .C(spr[1]), .D(n239), .Z(n138) );
  AO2 U306 ( .A(n246), .B(n240), .C(n260), .D(n243), .Z(n136) );
  EO1 U307 ( .A(n246), .B(n241), .C(spi_CR1[6]), .D(n246), .Z(n135) );
  AO2 U308 ( .A(n246), .B(n242), .C(n264), .D(n243), .Z(n134) );
  AO2 U309 ( .A(n246), .B(n244), .C(n265), .D(n243), .Z(n133) );
  EO1 U310 ( .A(n246), .B(n245), .C(spi_CR1_1), .D(n246), .Z(n130) );
  AO2 U311 ( .A(n248), .B(n247), .C(send_data), .D(n250), .Z(n252) );
  NR2 U312 ( .A(n250), .B(n249), .Z(n253) );
  IVP U313 ( .A(n253), .Z(n251) );
  ND2 U314 ( .A(n252), .B(n251), .Z(n128) );
  EO1 U315 ( .A(n253), .B(n254), .C(mosi_data[0]), .D(n253), .Z(n127) );
  EO1 U316 ( .A(n253), .B(n258), .C(mosi_data[1]), .D(n253), .Z(n126) );
  EO1 U317 ( .A(n253), .B(n255), .C(mosi_data[2]), .D(n253), .Z(n125) );
  EO1 U318 ( .A(n253), .B(n266), .C(mosi_data[3]), .D(n253), .Z(n124) );
  EO1 U319 ( .A(n253), .B(n256), .C(mosi_data[4]), .D(n253), .Z(n123) );
  EO1 U320 ( .A(n253), .B(n263), .C(mosi_data[5]), .D(n253), .Z(n122) );
  EO1 U321 ( .A(n253), .B(n257), .C(mosi_data[6]), .D(n253), .Z(n121) );
  EO1 U322 ( .A(n253), .B(n259), .C(mosi_data[7]), .D(n253), .Z(n120) );
endmodule

