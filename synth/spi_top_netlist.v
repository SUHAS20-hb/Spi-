/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : X-2025.06
// Date      : Tue Sep  1 12:21:15 2026
/////////////////////////////////////////////////////////////


module spi_top ( pclk, preset_n, paddr, pwrite, psel, penable, pwdata, miso, 
        ss, sclk, spi_int, mosi, prdata, pready, pslvrr );
  input [2:0] paddr;
  input [7:0] pwdata;
  output [7:0] prdata;
  input pclk, preset_n, pwrite, psel, penable, miso;
  output ss, sclk, spi_int, mosi, pready, pslvrr;
  wire   ss, receive_data, mstr, cpol, cphase, lsbfe, spiswai, send_data,
         miso_receive_posedge, miso_receive_negedge, mosi_send_posedge,
         mosi_send_negedge, \n0/N172 , \n0/N171 , \n0/N170 , \n0/N169 ,
         \n0/N168 , \n0/N167 , \n0/N166 , \n0/N165 , \n0/spi_CR1_1 ,
         \n0/spi_nextmode[1] , \n0/apb_ps[0] , \n1/N78 , \n1/N77 , \n1/N76 ,
         \n1/N75 , \n1/N74 , \n1/N73 , \n1/N72 , \n1/N71 , \n1/N70 , \n1/N69 ,
         \n1/N68 , \n1/N67 , \n1/N66 , \n1/N65 , \n2/N85 , \n2/rcv , n289,
         n290, n291, n292, n293, n294, n295, n296, n297, n298, n299, n300,
         n301, n302, n303, n304, n305, n306, n307, n308, n309, n310, n311,
         n312, n313, n314, n315, n316, n317, n318, n319, n320, n321, n322,
         n323, n324, n325, n326, n327, n328, n329, n330, n331, n332, n333,
         n334, n335, n336, n337, n338, n339, n340, n341, n342, n343, n344,
         n345, n346, n347, n348, n349, n350, n351, n352, n353, n354, n355,
         n356, n357, n358, n359, n360, n361, n362, n363, n364, n366, n367,
         n368, n369, n370, n371, n372, n373, n374, n375, n376, n377, n378,
         n379, n380, n381, n382, n383, n384, n385, n386, n387, n388, n389,
         n390, n391, n392, n393, n394, n395, n396, n397, n398, n399, n400,
         n401, n402, n403, n404, n405, n406, n407, n408, n409, n410, n411,
         n412, n413, n414, n415, n416, n417, n418, n419, n420, n421, n422,
         n423, n424, n425, n426, n427, n428, n429, n430, n431, n432, n433,
         n434, n435, n436, n437, n438, n439, n440, n441, n442, n443, n444,
         n445, n446, n447, n448, n449, n450, n451, n452, n453, n454, n455,
         n456, n457, n458, n459, n460, n461, n462, n463, n464, n465, n466,
         n467, n468, n469, n470, n471, n472, n473, n474, n475, n476, n477,
         n478, n479, n480, n481, n482, n483, n484, n485, n486, n487, n488,
         n489, n490, n491, n492, n493, n494, n495, n496, n497, n498, n499,
         n500, n501, n502, n503, n504, n505, n506, n507, n508, n509, n510,
         n511, n512, n513, n514, n515, n516, n517, n518, n519, n520, n521,
         n522, n523, n524, n525, n526, n527, n528, n529, n530, n531, n532,
         n533, n534, n535, n536, n537, n538, n539, n540, n541, n542, n543,
         n544, n545, n546, n547, n548, n549, n550, n551, n552, n553, n554,
         n555, n556, n557, n558, n559, n560, n561, n562, n563, n564, n565,
         n566, n567, n568, n569, n570, n571, n572, n573, n574, n575, n576,
         n577, n578, n579, n580, n581, n582, n583, n584, n585, n586, n587,
         n588, n589, n590, n591, n592, n593, n594, n595, n596, n597, n598,
         n599, n600, n601, n602, n603, n604, n605, n606, n607, n608, n609,
         n610, n611, n612, n613, n614, n615, n616, n617, n618, n619, n620,
         n621, n622, n623, n624, n625, n626, n627, n628, n629, n630, n631,
         n632, n633, n634, n635, n636, n637, n638, n639, n640, n641, n642,
         n643, n644, n645, n646, n647, n648, n649, n650, n651, n652, n653,
         n654, n655, n656, n657, n658, n659, n660, n661, n662, n663, n664,
         n665, n666, n667, n668, n669, n670, n671, n672, n673, n674, n675,
         n676, n677, n678, n679, n680, n681, n682, n683, n684, n685, n686,
         n687, n688, n689, n690, n691, n692, n693, n694, n695, n696, n697,
         n698, n699, n700, n701, n702, n703, n704, n705, n706, n707, n708,
         n709, n710, n711, n712, n713, n714, n715, n716, n717, n718, n719,
         n720, n721, n722, n723, n724, n725, n726, n727, n728, n729, n730,
         n731, n732, n733, n734, n735, n736, n737, n738, n739, n740, n741,
         n742, n743, n744, n745, n746, n747, n748, n749, n750, n751, n752,
         n753, n754, n755, n756, n757, n758, n759, n760, n761, n762, n763,
         n764, n765, n766, n767, n768, n769, n770, n771, n772, n773, n774,
         n775, n776, n777, n778, n779, n780, n781, n782, n783, n784, n785,
         n786, n787, n788, n789, n790, n791, n792, n793, n794, n795, n796,
         n797, n798, n799, n800, n801, n802, n803, n804, n805, n806, n807,
         n808, n809, n810, n811, n812, n813, n814, n815, n816, n817, n818,
         n819, n820, n821, n822, n823, n824, n825, n826, n827, n828, n829,
         n830, n831, n832, n833, n834, n835, n836, n837, n838, n839, n840,
         n841, n842, n843, n844, n845, n846, n847, n848, n849, n850, n851,
         n852, n853, n854, n855, n856, n857, n858, n859, n860, n861, n862,
         n863, n864, n865, n866, n867, n868, n869, n870, n871, n872, n873,
         n874, n875, n876, n877, n878;
  wire   [2:0] sppr;
  wire   [2:0] spr;
  wire   [7:0] data_mosi;
  wire   [1:0] spi_mode;
  wire   [7:0] \n0/spi_DR ;
  wire   [7:5] \n0/spi_CR1 ;
  wire   [1:0] \n0/apb_ns ;
  wire   [12:0] \n1/count ;
  wire   [15:0] \n2/count ;
  wire   [2:0] \n3/count3 ;
  wire   [2:0] \n3/count2 ;
  wire   [2:0] \n3/count1 ;
  wire   [2:0] \n3/count ;
  wire   [7:0] \n3/temp_reg ;
  wire   [7:0] \n3/shift_reg ;
  assign pslvrr = ss;

  FD2 \n0/apb_ps_reg[1]  ( .D(\n0/apb_ns [1]), .CP(pclk), .CD(preset_n), .QN(
        n846) );
  FD2 \n0/apb_ps_reg[0]  ( .D(\n0/apb_ns [0]), .CP(pclk), .CD(preset_n), .Q(
        \n0/apb_ps[0] ) );
  FD2 \n0/spi_CR2_reg[1]  ( .D(n363), .CP(pclk), .CD(preset_n), .Q(spiswai) );
  FD2 \n0/spi_BR_reg[1]  ( .D(n361), .CP(pclk), .CD(preset_n), .Q(spr[1]), 
        .QN(n860) );
  FD2 \n0/spi_BR_reg[2]  ( .D(n360), .CP(pclk), .CD(preset_n), .Q(spr[2]), 
        .QN(n841) );
  FD2 \n0/spi_BR_reg[4]  ( .D(n359), .CP(pclk), .CD(preset_n), .Q(sppr[0]), 
        .QN(n816) );
  FD2 \n0/spi_BR_reg[5]  ( .D(n358), .CP(pclk), .CD(preset_n), .Q(sppr[1]), 
        .QN(n853) );
  FD2 \n0/spi_BR_reg[6]  ( .D(n357), .CP(pclk), .CD(preset_n), .Q(sppr[2]), 
        .QN(n861) );
  FD2 \n0/spi_CR1_reg[7]  ( .D(n356), .CP(pclk), .CD(preset_n), .Q(
        \n0/spi_CR1 [7]), .QN(n826) );
  FD2 \n0/spi_CR1_reg[1]  ( .D(n355), .CP(pclk), .CD(preset_n), .Q(
        \n0/spi_CR1_1 ) );
  FD2 \n0/spi_CR1_reg[3]  ( .D(n353), .CP(pclk), .CD(preset_n), .Q(cpol), .QN(
        n827) );
  FD2 \n0/spi_CR1_reg[4]  ( .D(n352), .CP(pclk), .CD(preset_n), .Q(mstr), .QN(
        n864) );
  FD2 \n0/spi_CR1_reg[5]  ( .D(n351), .CP(pclk), .CD(preset_n), .Q(
        \n0/spi_CR1 [5]), .QN(n862) );
  FD2 \n0/spi_CR1_reg[6]  ( .D(n350), .CP(pclk), .CD(preset_n), .Q(
        \n0/spi_CR1 [6]) );
  FD2 \n0/spi_mode_reg[0]  ( .D(n364), .CP(pclk), .CD(preset_n), .Q(
        spi_mode[0]) );
  FD2 \n0/spi_mode_reg[1]  ( .D(\n0/spi_nextmode[1] ), .CP(pclk), .CD(preset_n), .Q(spi_mode[1]), .QN(n859) );
  FD2 \n0/spi_CR1_reg[0]  ( .D(n349), .CP(pclk), .CD(preset_n), .Q(lsbfe), 
        .QN(n857) );
  FD2 \n3/temp_reg_reg[7]  ( .D(n342), .CP(pclk), .CD(preset_n), .Q(
        \n3/temp_reg [7]) );
  FD2 \n0/send_data_reg  ( .D(n341), .CP(pclk), .CD(preset_n), .Q(send_data), 
        .QN(n828) );
  FD2 \n1/count_reg[0]  ( .D(\n1/N66 ), .CP(pclk), .CD(preset_n), .Q(
        \n1/count [0]), .QN(n847) );
  FD2 \n1/count_reg[1]  ( .D(\n1/N67 ), .CP(pclk), .CD(preset_n), .Q(
        \n1/count [1]), .QN(n821) );
  FD2 \n1/count_reg[2]  ( .D(\n1/N68 ), .CP(pclk), .CD(preset_n), .Q(
        \n1/count [2]), .QN(n833) );
  FD2 \n1/count_reg[3]  ( .D(\n1/N69 ), .CP(pclk), .CD(preset_n), .Q(
        \n1/count [3]), .QN(n834) );
  FD2 \n1/count_reg[4]  ( .D(\n1/N70 ), .CP(pclk), .CD(preset_n), .Q(
        \n1/count [4]), .QN(n835) );
  FD2 \n1/count_reg[5]  ( .D(\n1/N71 ), .CP(pclk), .CD(preset_n), .Q(
        \n1/count [5]), .QN(n836) );
  FD2 \n1/count_reg[6]  ( .D(\n1/N72 ), .CP(pclk), .CD(preset_n), .Q(
        \n1/count [6]), .QN(n837) );
  FD2 \n1/count_reg[7]  ( .D(\n1/N73 ), .CP(pclk), .CD(preset_n), .Q(
        \n1/count [7]), .QN(n838) );
  FD2 \n1/count_reg[8]  ( .D(\n1/N74 ), .CP(pclk), .CD(preset_n), .Q(
        \n1/count [8]), .QN(n839) );
  FD2 \n1/count_reg[9]  ( .D(\n1/N75 ), .CP(pclk), .CD(preset_n), .Q(
        \n1/count [9]) );
  FD2 \n1/count_reg[10]  ( .D(\n1/N76 ), .CP(pclk), .CD(preset_n), .Q(
        \n1/count [10]), .QN(n848) );
  FD2 \n1/count_reg[11]  ( .D(\n1/N77 ), .CP(pclk), .CD(preset_n), .Q(
        \n1/count [11]) );
  FD2 \n1/count_reg[12]  ( .D(\n1/N78 ), .CP(pclk), .CD(preset_n), .Q(
        \n1/count [12]) );
  FD2 \n1/sclk_reg  ( .D(\n1/N65 ), .CP(pclk), .CD(preset_n), .Q(sclk), .QN(
        n871) );
  FD2 \n3/count2_reg[0]  ( .D(n345), .CP(pclk), .CD(preset_n), .Q(
        \n3/count2 [0]), .QN(n854) );
  FD2 \n3/count2_reg[1]  ( .D(n343), .CP(pclk), .CD(preset_n), .Q(
        \n3/count2 [1]), .QN(n832) );
  FD2 \n3/count2_reg[2]  ( .D(n344), .CP(pclk), .CD(preset_n), .Q(
        \n3/count2 [2]), .QN(n819) );
  FD2 \n3/temp_reg_reg[6]  ( .D(n323), .CP(pclk), .CD(preset_n), .Q(
        \n3/temp_reg [6]), .QN(n875) );
  FD2 \n3/temp_reg_reg[5]  ( .D(n322), .CP(pclk), .CD(preset_n), .Q(
        \n3/temp_reg [5]) );
  FD2 \n3/temp_reg_reg[4]  ( .D(n321), .CP(pclk), .CD(preset_n), .Q(
        \n3/temp_reg [4]), .QN(n876) );
  FD2 \n3/temp_reg_reg[3]  ( .D(n320), .CP(pclk), .CD(preset_n), .Q(
        \n3/temp_reg [3]) );
  FD2 \n3/temp_reg_reg[2]  ( .D(n319), .CP(pclk), .CD(preset_n), .Q(
        \n3/temp_reg [2]), .QN(n877) );
  FD2 \n3/temp_reg_reg[1]  ( .D(n318), .CP(pclk), .CD(preset_n), .Q(
        \n3/temp_reg [1]) );
  FD2 \n3/temp_reg_reg[0]  ( .D(n317), .CP(pclk), .CD(preset_n), .Q(
        \n3/temp_reg [0]), .QN(n878) );
  FD2 \n2/rcv_reg  ( .D(n316), .CP(pclk), .CD(preset_n), .Q(\n2/rcv ) );
  FD2 \n0/spi_DR_reg[0]  ( .D(\n0/N165 ), .CP(pclk), .CD(preset_n), .Q(
        \n0/spi_DR [0]), .QN(n822) );
  FD2 \n0/spi_DR_reg[1]  ( .D(\n0/N166 ), .CP(pclk), .CD(preset_n), .Q(
        \n0/spi_DR [1]), .QN(n849) );
  FD2 \n0/spi_DR_reg[2]  ( .D(\n0/N167 ), .CP(pclk), .CD(preset_n), .Q(
        \n0/spi_DR [2]), .QN(n852) );
  FD2 \n0/spi_DR_reg[3]  ( .D(\n0/N168 ), .CP(pclk), .CD(preset_n), .Q(
        \n0/spi_DR [3]), .QN(n825) );
  FD2 \n0/spi_DR_reg[4]  ( .D(\n0/N169 ), .CP(pclk), .CD(preset_n), .Q(
        \n0/spi_DR [4]), .QN(n818) );
  FD2 \n0/spi_DR_reg[5]  ( .D(\n0/N170 ), .CP(pclk), .CD(preset_n), .Q(
        \n0/spi_DR [5]), .QN(n850) );
  FD2 \n0/spi_DR_reg[6]  ( .D(\n0/N171 ), .CP(pclk), .CD(preset_n), .Q(
        \n0/spi_DR [6]), .QN(n823) );
  FD2 \n0/spi_DR_reg[7]  ( .D(\n0/N172 ), .CP(pclk), .CD(preset_n), .Q(
        \n0/spi_DR [7]), .QN(n851) );
  FD2 \n3/count_reg[0]  ( .D(n315), .CP(pclk), .CD(preset_n), .Q(\n3/count [0]), .QN(n829) );
  FD2 \n3/count_reg[1]  ( .D(n313), .CP(pclk), .CD(preset_n), .Q(\n3/count [1]), .QN(n845) );
  FD2 \n3/count_reg[2]  ( .D(n314), .CP(pclk), .CD(preset_n), .Q(\n3/count [2]), .QN(n869) );
  FD2 \n3/mosi_o_reg  ( .D(n312), .CP(pclk), .CD(preset_n), .Q(mosi), .QN(n870) );
  FD4 \n0/spi_BR_reg[0]  ( .D(n362), .CP(pclk), .SD(preset_n), .Q(spr[0]), 
        .QN(n840) );
  FD4 \n0/spi_CR1_reg[2]  ( .D(n354), .CP(pclk), .SD(preset_n), .Q(cphase), 
        .QN(n863) );
  FD4 \n2/ss_reg  ( .D(n340), .CP(pclk), .SD(preset_n), .Q(ss), .QN(n817) );
  FD4 \n3/count3_reg[0]  ( .D(n348), .CP(pclk), .SD(preset_n), .Q(
        \n3/count3 [0]), .QN(n843) );
  FD4 \n3/count3_reg[1]  ( .D(n346), .CP(pclk), .SD(preset_n), .Q(
        \n3/count3 [1]), .QN(n844) );
  FD4 \n3/count3_reg[2]  ( .D(n347), .CP(pclk), .SD(preset_n), .Q(
        \n3/count3 [2]), .QN(n872) );
  FD4 \n2/count_reg[15]  ( .D(n339), .CP(pclk), .SD(preset_n), .Q(
        \n2/count [15]) );
  FD4 \n2/count_reg[0]  ( .D(n338), .CP(pclk), .SD(preset_n), .Q(\n2/count [0]), .QN(n865) );
  FD4 \n2/count_reg[1]  ( .D(n337), .CP(pclk), .SD(preset_n), .Q(\n2/count [1]) );
  FD4 \n2/count_reg[2]  ( .D(n336), .CP(pclk), .SD(preset_n), .Q(\n2/count [2]), .QN(n873) );
  FD4 \n2/count_reg[3]  ( .D(n335), .CP(pclk), .SD(preset_n), .Q(\n2/count [3]), .QN(n855) );
  FD4 \n2/count_reg[4]  ( .D(n334), .CP(pclk), .SD(preset_n), .Q(\n2/count [4]), .QN(n824) );
  FD4 \n2/count_reg[5]  ( .D(n333), .CP(pclk), .SD(preset_n), .Q(\n2/count [5]), .QN(n830) );
  FD4 \n2/count_reg[6]  ( .D(n332), .CP(pclk), .SD(preset_n), .Q(\n2/count [6]), .QN(n866) );
  FD4 \n2/count_reg[7]  ( .D(n331), .CP(pclk), .SD(preset_n), .Q(\n2/count [7]), .QN(n842) );
  FD4 \n2/count_reg[8]  ( .D(n330), .CP(pclk), .SD(preset_n), .Q(\n2/count [8]), .QN(n867) );
  FD4 \n2/count_reg[9]  ( .D(n329), .CP(pclk), .SD(preset_n), .Q(\n2/count [9]), .QN(n820) );
  FD4 \n2/count_reg[10]  ( .D(n328), .CP(pclk), .SD(preset_n), .Q(
        \n2/count [10]), .QN(n856) );
  FD4 \n2/count_reg[11]  ( .D(n327), .CP(pclk), .SD(preset_n), .Q(
        \n2/count [11]), .QN(n831) );
  FD4 \n2/count_reg[12]  ( .D(n326), .CP(pclk), .SD(preset_n), .Q(
        \n2/count [12]), .QN(n874) );
  FD4 \n2/count_reg[13]  ( .D(n325), .CP(pclk), .SD(preset_n), .Q(
        \n2/count [13]) );
  FD4 \n2/count_reg[14]  ( .D(n324), .CP(pclk), .SD(preset_n), .Q(
        \n2/count [14]) );
  FD4 \n3/count1_reg[0]  ( .D(n311), .CP(pclk), .SD(preset_n), .Q(
        \n3/count1 [0]) );
  FD4 \n3/count1_reg[1]  ( .D(n309), .CP(pclk), .SD(preset_n), .Q(
        \n3/count1 [1]), .QN(n858) );
  FD4 \n3/count1_reg[2]  ( .D(n310), .CP(pclk), .SD(preset_n), .Q(
        \n3/count1 [2]), .QN(n868) );
  FD4 \n1/mosi_send_posedge_reg  ( .D(n308), .CP(pclk), .SD(preset_n), .QN(
        mosi_send_posedge) );
  FD4 \n1/miso_receive_posedge_reg  ( .D(n307), .CP(pclk), .SD(preset_n), .QN(
        miso_receive_posedge) );
  FD4 \n1/mosi_send_negedge_reg  ( .D(n306), .CP(pclk), .SD(preset_n), .QN(
        mosi_send_negedge) );
  FD4 \n1/miso_receive_negedge_reg  ( .D(n305), .CP(pclk), .SD(preset_n), .QN(
        miso_receive_negedge) );
  FD4 \n0/mosi_data_reg[0]  ( .D(n304), .CP(pclk), .SD(preset_n), .QN(
        data_mosi[0]) );
  FD4 \n0/mosi_data_reg[1]  ( .D(n303), .CP(pclk), .SD(preset_n), .QN(
        data_mosi[1]) );
  FD4 \n0/mosi_data_reg[2]  ( .D(n302), .CP(pclk), .SD(preset_n), .QN(
        data_mosi[2]) );
  FD4 \n0/mosi_data_reg[3]  ( .D(n301), .CP(pclk), .SD(preset_n), .QN(
        data_mosi[3]) );
  FD4 \n0/mosi_data_reg[4]  ( .D(n300), .CP(pclk), .SD(preset_n), .QN(
        data_mosi[4]) );
  FD4 \n0/mosi_data_reg[5]  ( .D(n299), .CP(pclk), .SD(preset_n), .QN(
        data_mosi[5]) );
  FD4 \n0/mosi_data_reg[6]  ( .D(n298), .CP(pclk), .SD(preset_n), .QN(
        data_mosi[6]) );
  FD4 \n0/mosi_data_reg[7]  ( .D(n297), .CP(pclk), .SD(preset_n), .QN(
        data_mosi[7]) );
  FD4 \n3/shift_reg_reg[0]  ( .D(n296), .CP(pclk), .SD(preset_n), .QN(
        \n3/shift_reg [0]) );
  FD4 \n3/shift_reg_reg[1]  ( .D(n295), .CP(pclk), .SD(preset_n), .QN(
        \n3/shift_reg [1]) );
  FD4 \n3/shift_reg_reg[2]  ( .D(n294), .CP(pclk), .SD(preset_n), .QN(
        \n3/shift_reg [2]) );
  FD4 \n3/shift_reg_reg[3]  ( .D(n293), .CP(pclk), .SD(preset_n), .QN(
        \n3/shift_reg [3]) );
  FD4 \n3/shift_reg_reg[4]  ( .D(n292), .CP(pclk), .SD(preset_n), .QN(
        \n3/shift_reg [4]) );
  FD4 \n3/shift_reg_reg[5]  ( .D(n291), .CP(pclk), .SD(preset_n), .QN(
        \n3/shift_reg [5]) );
  FD4 \n3/shift_reg_reg[6]  ( .D(n290), .CP(pclk), .SD(preset_n), .QN(
        \n3/shift_reg [6]) );
  FD4 \n3/shift_reg_reg[7]  ( .D(n289), .CP(pclk), .SD(preset_n), .QN(
        \n3/shift_reg [7]) );
  FD1 \n2/receive_data_reg  ( .D(\n2/N85 ), .CP(pclk), .Q(receive_data) );
  NR2 U409 ( .A(\n0/apb_ps[0] ), .B(n846), .Z(pready) );
  ND2 U410 ( .A(mstr), .B(n817), .Z(n366) );
  NR2 U411 ( .A(\n0/spi_CR1_1 ), .B(n366), .Z(n520) );
  NR4 U412 ( .A(\n0/spi_DR [0]), .B(\n0/spi_DR [2]), .C(\n0/spi_DR [5]), .D(
        \n0/spi_DR [6]), .Z(n368) );
  NR4 U413 ( .A(\n0/spi_DR [1]), .B(\n0/spi_DR [3]), .C(\n0/spi_DR [4]), .D(
        \n0/spi_DR [7]), .Z(n367) );
  ND2 U414 ( .A(n368), .B(n367), .Z(n524) );
  NR2 U415 ( .A(n520), .B(n524), .Z(n369) );
  AO4 U416 ( .A(n826), .B(n369), .C(n862), .D(n524), .Z(spi_int) );
  ND2 U417 ( .A(spiswai), .B(spi_mode[0]), .Z(n375) );
  OR2P U418 ( .A(spi_mode[0]), .B(\n0/spi_CR1 [6]), .Z(n541) );
  ND2 U419 ( .A(spi_mode[1]), .B(spiswai), .Z(n540) );
  AO4 U420 ( .A(spi_mode[1]), .B(n375), .C(n541), .D(n540), .Z(
        \n0/spi_nextmode[1] ) );
  AN3 U421 ( .A(\n0/apb_ps[0] ), .B(psel), .C(penable), .Z(n372) );
  NR2 U422 ( .A(\n0/apb_ps[0] ), .B(penable), .Z(n370) );
  AO4 U423 ( .A(psel), .B(\n0/apb_ps[0] ), .C(n846), .D(n370), .Z(n371) );
  NR2 U424 ( .A(n372), .B(n371), .Z(\n0/apb_ns [0]) );
  ND2 U425 ( .A(penable), .B(pready), .Z(n374) );
  ND2 U426 ( .A(n372), .B(n846), .Z(n373) );
  ND2 U427 ( .A(n374), .B(n373), .Z(\n0/apb_ns [1]) );
  ND2 U428 ( .A(n859), .B(n375), .Z(n580) );
  NR2 U429 ( .A(ss), .B(n580), .Z(n463) );
  NR2 U430 ( .A(n816), .B(n853), .Z(n378) );
  ND2 U431 ( .A(n378), .B(sppr[2]), .Z(n414) );
  IVP U432 ( .A(n414), .Z(n406) );
  ND2 U433 ( .A(spr[1]), .B(n841), .Z(n377) );
  NR2 U434 ( .A(spr[0]), .B(n377), .Z(n390) );
  AO2 U435 ( .A(sppr[0]), .B(sppr[1]), .C(n853), .D(n816), .Z(n416) );
  IVP U436 ( .A(n416), .Z(n376) );
  NR2 U437 ( .A(spr[0]), .B(spr[1]), .Z(n385) );
  ND2 U438 ( .A(spr[2]), .B(n385), .Z(n413) );
  NR2 U439 ( .A(n376), .B(n413), .Z(n381) );
  ND2 U440 ( .A(spr[0]), .B(n860), .Z(n382) );
  NR2 U441 ( .A(n841), .B(n382), .Z(n405) );
  IVP U442 ( .A(n405), .Z(n411) );
  NR2 U443 ( .A(n840), .B(n377), .Z(n400) );
  IVP U444 ( .A(n400), .Z(n387) );
  NR2 U445 ( .A(n378), .B(sppr[2]), .Z(n379) );
  NR2 U446 ( .A(n406), .B(n379), .Z(n404) );
  IVP U447 ( .A(n404), .Z(n412) );
  AO4 U448 ( .A(sppr[0]), .B(n411), .C(n387), .D(n412), .Z(n380) );
  AO1P U449 ( .A(n406), .B(n390), .C(n381), .D(n380), .Z(n765) );
  NR2 U450 ( .A(spr[2]), .B(n382), .Z(n391) );
  AO2 U451 ( .A(n406), .B(n391), .C(n404), .D(n390), .Z(n384) );
  ND2 U452 ( .A(n416), .B(n400), .Z(n383) );
  AO3 U453 ( .A(sppr[0]), .B(n413), .C(n384), .D(n383), .Z(n764) );
  ND2 U454 ( .A(n385), .B(n841), .Z(n386) );
  IVP U455 ( .A(n386), .Z(n395) );
  ND2 U456 ( .A(spr[1]), .B(spr[2]), .Z(n399) );
  NR2 U457 ( .A(n840), .B(n399), .Z(n581) );
  AO2 U458 ( .A(n816), .B(n395), .C(n581), .D(n416), .Z(n707) );
  IVP U459 ( .A(n391), .Z(n397) );
  NR2 U460 ( .A(n412), .B(n397), .Z(n389) );
  AO4 U461 ( .A(sppr[0]), .B(n387), .C(n386), .D(n414), .Z(n388) );
  AO1P U462 ( .A(n390), .B(n416), .C(n389), .D(n388), .Z(n403) );
  IVP U463 ( .A(n390), .Z(n394) );
  AO2 U464 ( .A(n406), .B(n581), .C(n416), .D(n391), .Z(n393) );
  ND2 U465 ( .A(n404), .B(n395), .Z(n392) );
  AO3 U466 ( .A(sppr[0]), .B(n394), .C(n393), .D(n392), .Z(n436) );
  IVP U467 ( .A(n436), .Z(n596) );
  AO2 U468 ( .A(n404), .B(n581), .C(n416), .D(n395), .Z(n396) );
  AO7 U469 ( .A(sppr[0]), .B(n397), .C(n396), .Z(n772) );
  IVP U470 ( .A(n772), .Z(n788) );
  AN3 U471 ( .A(n403), .B(n596), .C(n788), .Z(n763) );
  ND2 U472 ( .A(n707), .B(n763), .Z(n419) );
  NR2 U473 ( .A(n764), .B(n419), .Z(n398) );
  ND2 U474 ( .A(n765), .B(n398), .Z(n410) );
  NR2 U475 ( .A(spr[0]), .B(n399), .Z(n417) );
  AO2 U476 ( .A(n400), .B(n406), .C(n417), .D(n816), .Z(n402) );
  ND2 U477 ( .A(n405), .B(n416), .Z(n401) );
  AO3 U478 ( .A(n413), .B(n412), .C(n402), .D(n401), .Z(n766) );
  IVP U479 ( .A(n766), .Z(n584) );
  AO2 U480 ( .A(n584), .B(n837), .C(\n1/count [6]), .D(n766), .Z(n792) );
  IVP U481 ( .A(n403), .Z(n589) );
  AO2 U482 ( .A(n403), .B(\n1/count [3]), .C(n834), .D(n589), .Z(n433) );
  AO2 U483 ( .A(n406), .B(n405), .C(n404), .D(n417), .Z(n795) );
  ND2 U484 ( .A(n406), .B(n417), .Z(n794) );
  NR2 U485 ( .A(\n1/count [9]), .B(n794), .Z(n426) );
  AO6 U486 ( .A(\n1/count [9]), .B(n794), .C(n426), .Z(n799) );
  AO2 U487 ( .A(n596), .B(\n1/count [2]), .C(n833), .D(n436), .Z(n434) );
  AO4 U488 ( .A(n795), .B(n799), .C(n788), .D(n434), .Z(n407) );
  NR4 U489 ( .A(\n1/count [11]), .B(\n1/count [12]), .C(\n1/count [10]), .D(
        n407), .Z(n408) );
  AO7 U490 ( .A(n596), .B(n433), .C(n408), .Z(n803) );
  NR2 U491 ( .A(n410), .B(n792), .Z(n409) );
  AO1P U492 ( .A(n410), .B(n792), .C(n803), .D(n409), .Z(n441) );
  NR2 U493 ( .A(n766), .B(n410), .Z(n427) );
  AO4 U494 ( .A(n414), .B(n413), .C(n412), .D(n411), .Z(n415) );
  AO6 U495 ( .A(n417), .B(n416), .C(n415), .Z(n785) );
  IVP U496 ( .A(n785), .Z(n607) );
  AO2 U497 ( .A(n785), .B(\n1/count [7]), .C(n838), .D(n607), .Z(n783) );
  IVP U498 ( .A(n764), .Z(n587) );
  AO2 U499 ( .A(n587), .B(n835), .C(\n1/count [4]), .D(n764), .Z(n779) );
  IVP U500 ( .A(n765), .Z(n583) );
  AO2 U501 ( .A(n765), .B(\n1/count [5]), .C(n836), .D(n583), .Z(n776) );
  ND2 U502 ( .A(n776), .B(n419), .Z(n421) );
  ND2 U503 ( .A(n776), .B(n587), .Z(n418) );
  AO3 U504 ( .A(n776), .B(n587), .C(n779), .D(n418), .Z(n420) );
  AO4 U505 ( .A(n779), .B(n421), .C(n420), .D(n419), .Z(n424) );
  AO2 U506 ( .A(n788), .B(\n1/count [1]), .C(n821), .D(n772), .Z(n769) );
  IVP U507 ( .A(n707), .Z(n768) );
  NR2 U508 ( .A(\n1/count [0]), .B(n768), .Z(n767) );
  NR2 U509 ( .A(n707), .B(n769), .Z(n422) );
  AO1P U510 ( .A(n769), .B(\n1/count [0]), .C(n767), .D(n422), .Z(n423) );
  AO3 U511 ( .A(n427), .B(n783), .C(n424), .D(n423), .Z(n425) );
  AO6 U512 ( .A(n427), .B(n783), .C(n425), .Z(n440) );
  IVP U513 ( .A(n795), .Z(n609) );
  AO2 U514 ( .A(n795), .B(\n1/count [8]), .C(n839), .D(n609), .Z(n793) );
  NR2 U515 ( .A(n609), .B(n426), .Z(n428) );
  ND2 U516 ( .A(n785), .B(n427), .Z(n429) );
  OR2P U517 ( .A(n428), .B(n429), .Z(n432) );
  IVP U518 ( .A(n429), .Z(n431) );
  ND2 U519 ( .A(n793), .B(n799), .Z(n430) );
  AO4 U520 ( .A(n793), .B(n432), .C(n431), .D(n430), .Z(n439) );
  NR2 U521 ( .A(n768), .B(n772), .Z(n582) );
  ND2 U522 ( .A(n434), .B(n433), .Z(n437) );
  IVP U523 ( .A(n433), .Z(n771) );
  IVP U524 ( .A(n434), .Z(n435) );
  AO7 U525 ( .A(n436), .B(n771), .C(n435), .Z(n787) );
  AO4 U526 ( .A(n582), .B(n437), .C(n768), .D(n787), .Z(n438) );
  ND4 U527 ( .A(n441), .B(n440), .C(n439), .D(n438), .Z(n808) );
  ND2 U528 ( .A(n463), .B(n808), .Z(n464) );
  NR2 U529 ( .A(\n1/count [0]), .B(n464), .Z(\n1/N66 ) );
  NR2 U530 ( .A(n847), .B(n821), .Z(n442) );
  AO1P U531 ( .A(n847), .B(n821), .C(n442), .D(n464), .Z(\n1/N67 ) );
  IVP U532 ( .A(n442), .Z(n443) );
  NR2 U533 ( .A(n833), .B(n443), .Z(n444) );
  AO1P U534 ( .A(n833), .B(n443), .C(n444), .D(n464), .Z(\n1/N68 ) );
  IVP U535 ( .A(n444), .Z(n445) );
  NR2 U536 ( .A(n834), .B(n445), .Z(n446) );
  AO1P U537 ( .A(n834), .B(n445), .C(n446), .D(n464), .Z(\n1/N69 ) );
  IVP U538 ( .A(n446), .Z(n447) );
  NR2 U539 ( .A(n835), .B(n447), .Z(n448) );
  AO1P U540 ( .A(n835), .B(n447), .C(n448), .D(n464), .Z(\n1/N70 ) );
  IVP U541 ( .A(n448), .Z(n449) );
  NR2 U542 ( .A(n836), .B(n449), .Z(n450) );
  AO1P U543 ( .A(n836), .B(n449), .C(n450), .D(n464), .Z(\n1/N71 ) );
  IVP U544 ( .A(n450), .Z(n451) );
  NR2 U545 ( .A(n837), .B(n451), .Z(n452) );
  AO1P U546 ( .A(n837), .B(n451), .C(n452), .D(n464), .Z(\n1/N72 ) );
  IVP U547 ( .A(n452), .Z(n453) );
  NR2 U548 ( .A(n838), .B(n453), .Z(n454) );
  AO1P U549 ( .A(n838), .B(n453), .C(n454), .D(n464), .Z(\n1/N73 ) );
  IVP U550 ( .A(n454), .Z(n455) );
  NR2 U551 ( .A(n839), .B(n455), .Z(n457) );
  AO1P U552 ( .A(n839), .B(n455), .C(n457), .D(n464), .Z(\n1/N74 ) );
  NR2 U553 ( .A(\n1/count [9]), .B(n457), .Z(n456) );
  AO1P U554 ( .A(\n1/count [9]), .B(n457), .C(n464), .D(n456), .Z(\n1/N75 ) );
  ND2 U555 ( .A(\n1/count [9]), .B(n457), .Z(n458) );
  NR2 U556 ( .A(n848), .B(n458), .Z(n460) );
  AO1P U557 ( .A(n848), .B(n458), .C(n460), .D(n464), .Z(\n1/N76 ) );
  NR2 U558 ( .A(\n1/count [11]), .B(n460), .Z(n459) );
  AO1P U559 ( .A(\n1/count [11]), .B(n460), .C(n464), .D(n459), .Z(\n1/N77 )
         );
  AN2P U560 ( .A(\n1/count [11]), .B(n460), .Z(n462) );
  NR2 U561 ( .A(\n1/count [12]), .B(n462), .Z(n461) );
  AO1P U562 ( .A(\n1/count [12]), .B(n462), .C(n464), .D(n461), .Z(\n1/N78 )
         );
  NR2 U563 ( .A(n808), .B(sclk), .Z(n805) );
  EON1 U564 ( .A(n871), .B(n464), .C(n805), .D(n463), .Z(\n1/N65 ) );
  AN2P U565 ( .A(\n2/rcv ), .B(preset_n), .Z(\n2/N85 ) );
  ND2 U566 ( .A(receive_data), .B(n859), .Z(n578) );
  ND2 U567 ( .A(pready), .B(pwrite), .Z(n546) );
  IVP U568 ( .A(pwdata[3]), .Z(n553) );
  AO2 U569 ( .A(\n0/spi_DR [3]), .B(pwdata[3]), .C(n553), .D(n825), .Z(n468)
         );
  IVP U570 ( .A(pwdata[7]), .Z(n550) );
  AO2 U571 ( .A(\n0/spi_DR [7]), .B(pwdata[7]), .C(n550), .D(n851), .Z(n467)
         );
  IVP U572 ( .A(pwdata[1]), .Z(n551) );
  AO2 U573 ( .A(\n0/spi_DR [1]), .B(pwdata[1]), .C(n551), .D(n849), .Z(n466)
         );
  IVP U574 ( .A(pwdata[5]), .Z(n555) );
  AO2 U575 ( .A(\n0/spi_DR [5]), .B(pwdata[5]), .C(n555), .D(n850), .Z(n465)
         );
  NR4 U576 ( .A(n468), .B(n467), .C(n466), .D(n465), .Z(n486) );
  AO4 U577 ( .A(\n3/temp_reg [1]), .B(n849), .C(\n3/temp_reg [3]), .D(n825), 
        .Z(n472) );
  AO4 U578 ( .A(\n3/temp_reg [0]), .B(n822), .C(\n3/temp_reg [2]), .D(n852), 
        .Z(n471) );
  AO4 U579 ( .A(\n3/temp_reg [5]), .B(n850), .C(\n3/temp_reg [6]), .D(n823), 
        .Z(n470) );
  AO4 U580 ( .A(\n3/temp_reg [4]), .B(n818), .C(\n3/temp_reg [7]), .D(n851), 
        .Z(n469) );
  NR4 U581 ( .A(n472), .B(n471), .C(n470), .D(n469), .Z(n482) );
  AO2 U582 ( .A(\n3/temp_reg [1]), .B(n849), .C(\n3/temp_reg [0]), .D(n822), 
        .Z(n476) );
  AO2 U583 ( .A(\n3/temp_reg [3]), .B(n825), .C(\n3/temp_reg [2]), .D(n852), 
        .Z(n475) );
  AO2 U584 ( .A(\n3/temp_reg [5]), .B(n850), .C(\n3/temp_reg [4]), .D(n818), 
        .Z(n474) );
  AO2 U585 ( .A(\n3/temp_reg [7]), .B(n851), .C(\n3/temp_reg [6]), .D(n823), 
        .Z(n473) );
  ND4 U586 ( .A(n476), .B(n475), .C(n474), .D(n473), .Z(n477) );
  IVP U587 ( .A(n524), .Z(n532) );
  EO1 U588 ( .A(receive_data), .B(n477), .C(n532), .D(receive_data), .Z(n481)
         );
  IVP U589 ( .A(pwdata[6]), .Z(n556) );
  AO2 U590 ( .A(\n0/spi_DR [6]), .B(n556), .C(pwdata[6]), .D(n823), .Z(n479)
         );
  ND2 U591 ( .A(pwdata[4]), .B(n818), .Z(n478) );
  AO3 U592 ( .A(pwdata[4]), .B(n818), .C(n479), .D(n478), .Z(n480) );
  AO1P U593 ( .A(n482), .B(n481), .C(spi_mode[1]), .D(n480), .Z(n485) );
  IVP U594 ( .A(pwdata[2]), .Z(n552) );
  AO2 U595 ( .A(\n0/spi_DR [2]), .B(n552), .C(pwdata[2]), .D(n852), .Z(n484)
         );
  IVP U596 ( .A(pwdata[0]), .Z(n558) );
  AO2 U597 ( .A(\n0/spi_DR [0]), .B(n558), .C(pwdata[0]), .D(n822), .Z(n483)
         );
  ND4 U598 ( .A(n486), .B(n485), .C(n484), .D(n483), .Z(n812) );
  ND2 U599 ( .A(n546), .B(n812), .Z(n488) );
  NR2 U600 ( .A(n578), .B(n488), .Z(n505) );
  IVP U601 ( .A(paddr[0]), .Z(n514) );
  NR2 U602 ( .A(paddr[1]), .B(n514), .Z(n487) );
  ND2 U603 ( .A(paddr[2]), .B(n487), .Z(n533) );
  NR2 U604 ( .A(n546), .B(n533), .Z(n504) );
  AO2 U605 ( .A(\n3/temp_reg [0]), .B(n505), .C(pwdata[0]), .D(n504), .Z(n491)
         );
  IVP U606 ( .A(n533), .Z(n537) );
  IVP U607 ( .A(n488), .Z(n579) );
  ND2 U608 ( .A(n579), .B(n578), .Z(n489) );
  AO7 U609 ( .A(n537), .B(n546), .C(n489), .Z(n506) );
  ND2 U610 ( .A(\n0/spi_DR [0]), .B(n506), .Z(n490) );
  ND2 U611 ( .A(n491), .B(n490), .Z(\n0/N165 ) );
  AO2 U612 ( .A(\n3/temp_reg [1]), .B(n505), .C(pwdata[1]), .D(n504), .Z(n493)
         );
  ND2 U613 ( .A(\n0/spi_DR [1]), .B(n506), .Z(n492) );
  ND2 U614 ( .A(n493), .B(n492), .Z(\n0/N166 ) );
  AO2 U615 ( .A(\n3/temp_reg [2]), .B(n505), .C(pwdata[2]), .D(n504), .Z(n495)
         );
  ND2 U616 ( .A(\n0/spi_DR [2]), .B(n506), .Z(n494) );
  ND2 U617 ( .A(n495), .B(n494), .Z(\n0/N167 ) );
  AO2 U618 ( .A(\n3/temp_reg [3]), .B(n505), .C(pwdata[3]), .D(n504), .Z(n497)
         );
  ND2 U619 ( .A(\n0/spi_DR [3]), .B(n506), .Z(n496) );
  ND2 U620 ( .A(n497), .B(n496), .Z(\n0/N168 ) );
  AO2 U621 ( .A(\n3/temp_reg [4]), .B(n505), .C(pwdata[4]), .D(n504), .Z(n499)
         );
  ND2 U622 ( .A(\n0/spi_DR [4]), .B(n506), .Z(n498) );
  ND2 U623 ( .A(n499), .B(n498), .Z(\n0/N169 ) );
  AO2 U624 ( .A(\n3/temp_reg [5]), .B(n505), .C(pwdata[5]), .D(n504), .Z(n501)
         );
  ND2 U625 ( .A(\n0/spi_DR [5]), .B(n506), .Z(n500) );
  ND2 U626 ( .A(n501), .B(n500), .Z(\n0/N170 ) );
  AO2 U627 ( .A(\n3/temp_reg [6]), .B(n505), .C(pwdata[6]), .D(n504), .Z(n503)
         );
  ND2 U628 ( .A(\n0/spi_DR [6]), .B(n506), .Z(n502) );
  ND2 U629 ( .A(n503), .B(n502), .Z(\n0/N171 ) );
  AO2 U630 ( .A(\n3/temp_reg [7]), .B(n505), .C(pwdata[7]), .D(n504), .Z(n508)
         );
  ND2 U631 ( .A(\n0/spi_DR [7]), .B(n506), .Z(n507) );
  ND2 U632 ( .A(n508), .B(n507), .Z(\n0/N172 ) );
  IVP U633 ( .A(pwrite), .Z(n509) );
  ND2 U634 ( .A(pready), .B(n509), .Z(n538) );
  OR2P U635 ( .A(paddr[1]), .B(paddr[2]), .Z(n513) );
  NR2 U636 ( .A(paddr[0]), .B(n513), .Z(n549) );
  IVP U637 ( .A(paddr[1]), .Z(n510) );
  NR2 U638 ( .A(paddr[2]), .B(n510), .Z(n519) );
  ND2 U639 ( .A(n519), .B(n514), .Z(n545) );
  AO4 U640 ( .A(n840), .B(n545), .C(n822), .D(n533), .Z(n511) );
  AO6 U641 ( .A(n549), .B(lsbfe), .C(n511), .Z(n512) );
  NR2 U642 ( .A(n538), .B(n512), .Z(prdata[0]) );
  IVP U643 ( .A(n545), .Z(n528) );
  AO2 U644 ( .A(spr[1]), .B(n528), .C(n549), .D(\n0/spi_CR1_1 ), .Z(n516) );
  NR2 U645 ( .A(n514), .B(n513), .Z(n543) );
  AO2 U646 ( .A(spiswai), .B(n543), .C(\n0/spi_DR [1]), .D(n537), .Z(n515) );
  AO6 U647 ( .A(n516), .B(n515), .C(n538), .Z(prdata[1]) );
  AO2 U648 ( .A(cphase), .B(n549), .C(\n0/spi_DR [2]), .D(n537), .Z(n518) );
  ND2 U649 ( .A(n528), .B(spr[2]), .Z(n517) );
  AO6 U650 ( .A(n518), .B(n517), .C(n538), .Z(prdata[2]) );
  ND2 U651 ( .A(paddr[0]), .B(n519), .Z(n531) );
  IVP U652 ( .A(n538), .Z(n521) );
  ND2 U653 ( .A(n521), .B(n520), .Z(n523) );
  AO2 U654 ( .A(cpol), .B(n549), .C(\n0/spi_DR [3]), .D(n537), .Z(n522) );
  AO4 U655 ( .A(n531), .B(n523), .C(n522), .D(n538), .Z(prdata[3]) );
  NR2 U656 ( .A(n524), .B(n531), .Z(n526) );
  AO4 U657 ( .A(n816), .B(n545), .C(n818), .D(n533), .Z(n525) );
  AO1P U658 ( .A(mstr), .B(n549), .C(n526), .D(n525), .Z(n527) );
  NR2 U659 ( .A(n527), .B(n538), .Z(prdata[4]) );
  AO2 U660 ( .A(\n0/spi_DR [5]), .B(n537), .C(n549), .D(\n0/spi_CR1 [5]), .Z(
        n530) );
  ND2 U661 ( .A(n528), .B(sppr[1]), .Z(n529) );
  AO6 U662 ( .A(n530), .B(n529), .C(n538), .Z(prdata[5]) );
  NR2 U663 ( .A(n532), .B(n531), .Z(n535) );
  AO4 U664 ( .A(n861), .B(n545), .C(n823), .D(n533), .Z(n534) );
  AO1P U665 ( .A(n549), .B(\n0/spi_CR1 [6]), .C(n535), .D(n534), .Z(n536) );
  NR2 U666 ( .A(n536), .B(n538), .Z(prdata[6]) );
  AO2 U667 ( .A(\n0/spi_DR [7]), .B(n537), .C(n549), .D(\n0/spi_CR1 [7]), .Z(
        n539) );
  NR2 U668 ( .A(n539), .B(n538), .Z(prdata[7]) );
  IVP U669 ( .A(n540), .Z(n542) );
  NR2 U670 ( .A(n542), .B(n541), .Z(n364) );
  IVP U671 ( .A(n546), .Z(n813) );
  AN2P U672 ( .A(n813), .B(n543), .Z(n544) );
  EO1 U673 ( .A(n544), .B(n551), .C(spiswai), .D(n544), .Z(n363) );
  NR2 U674 ( .A(n546), .B(n545), .Z(n548) );
  IVP U675 ( .A(n548), .Z(n547) );
  AO2 U676 ( .A(n548), .B(n558), .C(n840), .D(n547), .Z(n362) );
  AO2 U677 ( .A(n548), .B(n551), .C(n860), .D(n547), .Z(n361) );
  AO2 U678 ( .A(n548), .B(n552), .C(n841), .D(n547), .Z(n360) );
  IVP U679 ( .A(pwdata[4]), .Z(n554) );
  AO2 U680 ( .A(n548), .B(n554), .C(n816), .D(n547), .Z(n359) );
  AO2 U681 ( .A(n548), .B(n555), .C(n853), .D(n547), .Z(n358) );
  AO2 U682 ( .A(n548), .B(n556), .C(n861), .D(n547), .Z(n357) );
  ND2 U683 ( .A(n813), .B(n549), .Z(n557) );
  IVP U684 ( .A(n557), .Z(n559) );
  AO2 U685 ( .A(n559), .B(n550), .C(n826), .D(n557), .Z(n356) );
  EO1 U686 ( .A(n559), .B(n551), .C(\n0/spi_CR1_1 ), .D(n559), .Z(n355) );
  AO2 U687 ( .A(n559), .B(n552), .C(n863), .D(n557), .Z(n354) );
  AO2 U688 ( .A(n559), .B(n553), .C(n827), .D(n557), .Z(n353) );
  AO2 U689 ( .A(n559), .B(n554), .C(n864), .D(n557), .Z(n352) );
  AO2 U690 ( .A(n559), .B(n555), .C(n862), .D(n557), .Z(n351) );
  EO1 U691 ( .A(n559), .B(n556), .C(\n0/spi_CR1 [6]), .D(n559), .Z(n350) );
  AO2 U692 ( .A(n559), .B(n558), .C(n857), .D(n557), .Z(n349) );
  AO2 U693 ( .A(cpol), .B(cphase), .C(n863), .D(n827), .Z(n806) );
  IVP U694 ( .A(n806), .Z(n811) );
  ND2 U695 ( .A(miso_receive_posedge), .B(n811), .Z(n561) );
  ND2 U696 ( .A(n806), .B(miso_receive_negedge), .Z(n560) );
  ND2 U697 ( .A(n561), .B(n560), .Z(n572) );
  IVP U698 ( .A(n572), .Z(n702) );
  NR2 U699 ( .A(lsbfe), .B(n702), .Z(n562) );
  ND2 U700 ( .A(n843), .B(n562), .Z(n563) );
  AO3 U701 ( .A(n562), .B(n843), .C(n817), .D(n563), .Z(n348) );
  IVP U702 ( .A(n563), .Z(n566) );
  ND2 U703 ( .A(n566), .B(n844), .Z(n565) );
  ND2 U704 ( .A(\n3/count3 [2]), .B(n565), .Z(n564) );
  AO3 U705 ( .A(\n3/count3 [2]), .B(n565), .C(n817), .D(n564), .Z(n347) );
  AO3 U706 ( .A(n566), .B(n844), .C(n817), .D(n565), .Z(n346) );
  ND2 U707 ( .A(lsbfe), .B(n572), .Z(n567) );
  ND2 U708 ( .A(n817), .B(lsbfe), .Z(n664) );
  OR2P U709 ( .A(n854), .B(n664), .Z(n573) );
  NR2 U710 ( .A(n702), .B(n573), .Z(n691) );
  AO1P U711 ( .A(n854), .B(n567), .C(ss), .D(n691), .Z(n345) );
  IVP U712 ( .A(n691), .Z(n569) );
  NR2 U713 ( .A(n832), .B(n569), .Z(n568) );
  IVP U714 ( .A(n568), .Z(n683) );
  NR2 U715 ( .A(n819), .B(n683), .Z(n570) );
  AO1P U716 ( .A(n819), .B(n683), .C(ss), .D(n570), .Z(n344) );
  AO1P U717 ( .A(n832), .B(n569), .C(ss), .D(n568), .Z(n343) );
  NR2 U718 ( .A(n702), .B(n843), .Z(n670) );
  ND2 U719 ( .A(\n3/count3 [1]), .B(n670), .Z(n680) );
  ND2 U720 ( .A(n817), .B(n857), .Z(n679) );
  NR2 U721 ( .A(n872), .B(n679), .Z(n676) );
  IVP U722 ( .A(n676), .Z(n674) );
  NR2 U723 ( .A(n680), .B(n674), .Z(n577) );
  IVP U724 ( .A(n570), .Z(n571) );
  ND2 U725 ( .A(\n3/temp_reg [7]), .B(n571), .Z(n576) );
  ND2 U726 ( .A(miso), .B(n577), .Z(n575) );
  ND2 U727 ( .A(miso), .B(n572), .Z(n703) );
  NR2 U728 ( .A(n573), .B(n703), .Z(n690) );
  NR2 U729 ( .A(n819), .B(n832), .Z(n665) );
  ND2 U730 ( .A(n690), .B(n665), .Z(n574) );
  AO3 U731 ( .A(n577), .B(n576), .C(n575), .D(n574), .Z(n342) );
  AO2 U732 ( .A(n579), .B(n578), .C(n813), .D(n828), .Z(n341) );
  NR2 U733 ( .A(n864), .B(n580), .Z(n642) );
  IVP U734 ( .A(n642), .Z(n726) );
  NR2 U735 ( .A(send_data), .B(n726), .Z(n655) );
  NR3 U736 ( .A(\n2/count [14]), .B(\n2/count [15]), .C(\n2/count [13]), .Z(
        n612) );
  ND2 U737 ( .A(n581), .B(n816), .Z(n706) );
  ND2 U738 ( .A(n582), .B(n706), .Z(n591) );
  IVP U739 ( .A(n591), .Z(n595) );
  ND2 U740 ( .A(n596), .B(n595), .Z(n588) );
  NR2 U741 ( .A(n589), .B(n588), .Z(n586) );
  ND2 U742 ( .A(n587), .B(n586), .Z(n602) );
  NR2 U743 ( .A(n583), .B(n602), .Z(n585) );
  ND2 U744 ( .A(n584), .B(n585), .Z(n606) );
  EO U745 ( .A(n785), .B(n606), .Z(n716) );
  EN U746 ( .A(n766), .B(n585), .Z(n725) );
  EO U747 ( .A(n587), .B(n586), .Z(n601) );
  EN U748 ( .A(n589), .B(n588), .Z(n590) );
  EO1 U749 ( .A(n590), .B(n842), .C(\n2/count [8]), .D(n601), .Z(n724) );
  OR2P U750 ( .A(n590), .B(n842), .Z(n599) );
  IVP U751 ( .A(n706), .Z(n711) );
  NR2 U752 ( .A(n711), .B(n768), .Z(n709) );
  AO7 U753 ( .A(n788), .B(n709), .C(n591), .Z(n714) );
  AO3 U754 ( .A(n824), .B(n768), .C(n711), .D(n855), .Z(n593) );
  ND2 U755 ( .A(n824), .B(n768), .Z(n592) );
  AO3 U756 ( .A(n768), .B(n711), .C(n593), .D(n592), .Z(n594) );
  AO5 U757 ( .A(n830), .B(n714), .C(n594), .Z(n597) );
  EO U758 ( .A(n596), .B(n595), .Z(n719) );
  AO5 U759 ( .A(\n2/count [6]), .B(n597), .C(n719), .Z(n598) );
  ND2 U760 ( .A(n599), .B(n598), .Z(n600) );
  AO2 U761 ( .A(\n2/count [8]), .B(n601), .C(n724), .D(n600), .Z(n603) );
  EO U762 ( .A(n765), .B(n602), .Z(n715) );
  AO5 U763 ( .A(n603), .B(n715), .C(n820), .Z(n604) );
  AO5 U764 ( .A(\n2/count [10]), .B(n725), .C(n604), .Z(n605) );
  AO5 U765 ( .A(n831), .B(n716), .C(n605), .Z(n610) );
  NR2 U766 ( .A(n607), .B(n606), .Z(n608) );
  EN U767 ( .A(n609), .B(n608), .Z(n720) );
  AO5 U768 ( .A(\n2/count [12]), .B(n610), .C(n720), .Z(n611) );
  ND2 U769 ( .A(n612), .B(n611), .Z(n728) );
  ND2 U770 ( .A(n655), .B(n728), .Z(n663) );
  ND2 U771 ( .A(ss), .B(n726), .Z(n613) );
  ND2 U772 ( .A(n663), .B(n613), .Z(n340) );
  ND2 U773 ( .A(\n2/count [15]), .B(n726), .Z(n614) );
  ND2 U774 ( .A(n663), .B(n614), .Z(n339) );
  ND2 U775 ( .A(n655), .B(n865), .Z(n615) );
  AO3 U776 ( .A(n642), .B(n865), .C(n615), .D(n663), .Z(n338) );
  ND2 U777 ( .A(n655), .B(\n2/count [0]), .Z(n618) );
  ND2 U778 ( .A(n642), .B(n615), .Z(n616) );
  ND2 U779 ( .A(n616), .B(\n2/count [1]), .Z(n617) );
  AO3 U780 ( .A(\n2/count [1]), .B(n618), .C(n617), .D(n663), .Z(n337) );
  ND2 U781 ( .A(\n2/count [0]), .B(\n2/count [1]), .Z(n621) );
  EN U782 ( .A(\n2/count [2]), .B(n621), .Z(n619) );
  AO2 U783 ( .A(\n2/count [2]), .B(n726), .C(n655), .D(n619), .Z(n620) );
  ND2 U784 ( .A(n620), .B(n663), .Z(n336) );
  NR2 U785 ( .A(n873), .B(n621), .Z(n627) );
  ND2 U786 ( .A(n655), .B(n627), .Z(n713) );
  AO7 U787 ( .A(send_data), .B(n627), .C(n642), .Z(n623) );
  ND2 U788 ( .A(n623), .B(\n2/count [3]), .Z(n622) );
  AO3 U789 ( .A(\n2/count [3]), .B(n713), .C(n622), .D(n663), .Z(n335) );
  AO6 U790 ( .A(n655), .B(n855), .C(n623), .Z(n626) );
  NR2 U791 ( .A(n855), .B(n713), .Z(n624) );
  ND2 U792 ( .A(n824), .B(n624), .Z(n625) );
  AO3 U793 ( .A(n626), .B(n824), .C(n625), .D(n663), .Z(n334) );
  AN3 U794 ( .A(\n2/count [4]), .B(\n2/count [3]), .C(n627), .Z(n634) );
  ND2 U795 ( .A(n655), .B(n634), .Z(n630) );
  AO7 U796 ( .A(send_data), .B(n634), .C(n642), .Z(n629) );
  ND2 U797 ( .A(n629), .B(\n2/count [5]), .Z(n628) );
  AO3 U798 ( .A(\n2/count [5]), .B(n630), .C(n628), .D(n663), .Z(n333) );
  AO6 U799 ( .A(n655), .B(n830), .C(n629), .Z(n633) );
  NR2 U800 ( .A(n830), .B(n630), .Z(n631) );
  ND2 U801 ( .A(n866), .B(n631), .Z(n632) );
  AO3 U802 ( .A(n633), .B(n866), .C(n632), .D(n663), .Z(n332) );
  AN3 U803 ( .A(\n2/count [6]), .B(\n2/count [5]), .C(n634), .Z(n641) );
  ND2 U804 ( .A(n655), .B(n641), .Z(n637) );
  AO7 U805 ( .A(send_data), .B(n641), .C(n642), .Z(n636) );
  ND2 U806 ( .A(n636), .B(\n2/count [7]), .Z(n635) );
  AO3 U807 ( .A(\n2/count [7]), .B(n637), .C(n635), .D(n663), .Z(n331) );
  AO6 U808 ( .A(n655), .B(n842), .C(n636), .Z(n640) );
  NR2 U809 ( .A(n842), .B(n637), .Z(n638) );
  ND2 U810 ( .A(n867), .B(n638), .Z(n639) );
  AO3 U811 ( .A(n640), .B(n867), .C(n639), .D(n663), .Z(n330) );
  AN3 U812 ( .A(\n2/count [8]), .B(\n2/count [7]), .C(n641), .Z(n648) );
  ND2 U813 ( .A(n655), .B(n648), .Z(n652) );
  AO7 U814 ( .A(send_data), .B(n648), .C(n642), .Z(n644) );
  ND2 U815 ( .A(n644), .B(\n2/count [9]), .Z(n643) );
  AO3 U816 ( .A(\n2/count [9]), .B(n652), .C(n643), .D(n663), .Z(n329) );
  AO6 U817 ( .A(n655), .B(n820), .C(n644), .Z(n647) );
  NR2 U818 ( .A(n820), .B(n652), .Z(n645) );
  ND2 U819 ( .A(n856), .B(n645), .Z(n646) );
  AO3 U820 ( .A(n647), .B(n856), .C(n646), .D(n663), .Z(n328) );
  NR2 U821 ( .A(n856), .B(n820), .Z(n650) );
  AO6 U822 ( .A(n648), .B(n650), .C(send_data), .Z(n649) );
  NR2 U823 ( .A(n726), .B(n649), .Z(n657) );
  IVP U824 ( .A(n650), .Z(n651) );
  NR2 U825 ( .A(n652), .B(n651), .Z(n654) );
  ND2 U826 ( .A(n831), .B(n654), .Z(n653) );
  AO3 U827 ( .A(n657), .B(n831), .C(n653), .D(n663), .Z(n327) );
  ND2 U828 ( .A(\n2/count [11]), .B(n654), .Z(n661) );
  ND2 U829 ( .A(n655), .B(n831), .Z(n656) );
  ND2 U830 ( .A(n657), .B(n656), .Z(n658) );
  ND2 U831 ( .A(\n2/count [12]), .B(n658), .Z(n659) );
  AO3 U832 ( .A(\n2/count [12]), .B(n661), .C(n659), .D(n663), .Z(n326) );
  ND2 U833 ( .A(\n2/count [13]), .B(n726), .Z(n660) );
  AO3 U834 ( .A(n874), .B(n661), .C(n663), .D(n660), .Z(n325) );
  ND2 U835 ( .A(\n2/count [14]), .B(n726), .Z(n662) );
  ND2 U836 ( .A(n663), .B(n662), .Z(n324) );
  NR2 U837 ( .A(\n3/count3 [0]), .B(n844), .Z(n687) );
  NR2 U838 ( .A(\n3/count2 [0]), .B(n664), .Z(n698) );
  AO2 U839 ( .A(n676), .B(n687), .C(n665), .D(n698), .Z(n666) );
  NR2 U840 ( .A(n702), .B(n666), .Z(n667) );
  AO4 U841 ( .A(n875), .B(n667), .C(n666), .D(n703), .Z(n323) );
  IVP U842 ( .A(n703), .Z(n669) );
  NR2 U843 ( .A(\n3/count3 [1]), .B(n843), .Z(n668) );
  ND2 U844 ( .A(n669), .B(n668), .Z(n696) );
  NR2 U845 ( .A(\n3/count2 [1]), .B(n819), .Z(n675) );
  ND2 U846 ( .A(n690), .B(n675), .Z(n673) );
  ND2 U847 ( .A(n670), .B(n844), .Z(n693) );
  ND2 U848 ( .A(n691), .B(n675), .Z(n671) );
  AO3 U849 ( .A(n674), .B(n693), .C(\n3/temp_reg [5]), .D(n671), .Z(n672) );
  AO3 U850 ( .A(n674), .B(n696), .C(n673), .D(n672), .Z(n322) );
  NR2 U851 ( .A(\n3/count3 [1]), .B(\n3/count3 [0]), .Z(n700) );
  AO2 U852 ( .A(n676), .B(n700), .C(n675), .D(n698), .Z(n677) );
  NR2 U853 ( .A(n702), .B(n677), .Z(n678) );
  AO4 U854 ( .A(n876), .B(n678), .C(n677), .D(n703), .Z(n321) );
  NR2 U855 ( .A(n679), .B(\n3/count3 [2]), .Z(n701) );
  IVP U856 ( .A(n701), .Z(n697) );
  NR2 U857 ( .A(n680), .B(n697), .Z(n681) );
  NR2 U858 ( .A(\n3/count2 [2]), .B(n832), .Z(n686) );
  AO2 U859 ( .A(miso), .B(n681), .C(n690), .D(n686), .Z(n685) );
  IVP U860 ( .A(n681), .Z(n682) );
  AO3 U861 ( .A(\n3/count2 [2]), .B(n683), .C(\n3/temp_reg [3]), .D(n682), .Z(
        n684) );
  ND2 U862 ( .A(n685), .B(n684), .Z(n320) );
  AO2 U863 ( .A(n701), .B(n687), .C(n686), .D(n698), .Z(n688) );
  NR2 U864 ( .A(n702), .B(n688), .Z(n689) );
  AO4 U865 ( .A(n877), .B(n689), .C(n688), .D(n703), .Z(n319) );
  NR2 U866 ( .A(\n3/count2 [2]), .B(\n3/count2 [1]), .Z(n699) );
  ND2 U867 ( .A(n690), .B(n699), .Z(n695) );
  ND2 U868 ( .A(n691), .B(n699), .Z(n692) );
  AO3 U869 ( .A(n693), .B(n697), .C(\n3/temp_reg [1]), .D(n692), .Z(n694) );
  AO3 U870 ( .A(n697), .B(n696), .C(n695), .D(n694), .Z(n318) );
  AO2 U871 ( .A(n701), .B(n700), .C(n699), .D(n698), .Z(n704) );
  NR2 U872 ( .A(n702), .B(n704), .Z(n705) );
  AO4 U873 ( .A(n878), .B(n705), .C(n704), .D(n703), .Z(n317) );
  NR2 U874 ( .A(n707), .B(n706), .Z(n708) );
  NR2 U875 ( .A(n709), .B(n708), .Z(n710) );
  AO4 U876 ( .A(n711), .B(\n2/count [3]), .C(\n2/count [4]), .D(n710), .Z(n712) );
  AO1P U877 ( .A(n830), .B(n714), .C(n713), .D(n712), .Z(n718) );
  AO2 U878 ( .A(n831), .B(n716), .C(n820), .D(n715), .Z(n717) );
  AO3 U879 ( .A(\n2/count [6]), .B(n719), .C(n718), .D(n717), .Z(n722) );
  NR2 U880 ( .A(\n2/count [12]), .B(n720), .Z(n721) );
  NR2 U881 ( .A(n722), .B(n721), .Z(n723) );
  AO3 U882 ( .A(\n2/count [10]), .B(n725), .C(n724), .D(n723), .Z(n727) );
  EON1 U883 ( .A(n728), .B(n727), .C(n726), .D(\n2/rcv ), .Z(n316) );
  AO2 U884 ( .A(n806), .B(mosi_send_negedge), .C(mosi_send_posedge), .D(n811), 
        .Z(n755) );
  IVP U885 ( .A(n755), .Z(n756) );
  ND2 U886 ( .A(n756), .B(lsbfe), .Z(n729) );
  NR2 U887 ( .A(n829), .B(n729), .Z(n730) );
  AO1P U888 ( .A(n829), .B(n729), .C(ss), .D(n730), .Z(n315) );
  IVP U889 ( .A(n730), .Z(n733) );
  NR2 U890 ( .A(n845), .B(n733), .Z(n732) );
  NR2 U891 ( .A(\n3/count [2]), .B(n732), .Z(n731) );
  AO1P U892 ( .A(\n3/count [2]), .B(n732), .C(ss), .D(n731), .Z(n314) );
  AO1P U893 ( .A(n845), .B(n733), .C(ss), .D(n732), .Z(n313) );
  NR2 U894 ( .A(n806), .B(lsbfe), .Z(n752) );
  AO2 U895 ( .A(\n3/count1 [2]), .B(\n3/shift_reg [7]), .C(\n3/shift_reg [3]), 
        .D(n868), .Z(n735) );
  NR2 U896 ( .A(\n3/count1 [1]), .B(\n3/count1 [2]), .Z(n759) );
  IVP U897 ( .A(n759), .Z(n736) );
  ND2 U898 ( .A(\n3/count1 [2]), .B(n858), .Z(n738) );
  AO4 U899 ( .A(\n3/shift_reg [1]), .B(n736), .C(\n3/shift_reg [5]), .D(n738), 
        .Z(n734) );
  AO6 U900 ( .A(\n3/count1 [1]), .B(n735), .C(n734), .Z(n742) );
  AO2 U901 ( .A(\n3/count1 [2]), .B(\n3/shift_reg [6]), .C(\n3/shift_reg [2]), 
        .D(n868), .Z(n737) );
  EO1 U902 ( .A(\n3/count1 [1]), .B(n737), .C(n736), .D(\n3/shift_reg [0]), 
        .Z(n741) );
  NR2 U903 ( .A(\n3/shift_reg [4]), .B(n738), .Z(n739) );
  NR2 U904 ( .A(\n3/count1 [0]), .B(n739), .Z(n740) );
  AO2 U905 ( .A(n742), .B(\n3/count1 [0]), .C(n741), .D(n740), .Z(n751) );
  AO2 U906 ( .A(\n3/count [0]), .B(\n3/shift_reg [7]), .C(\n3/shift_reg [6]), 
        .D(n829), .Z(n744) );
  AO2 U907 ( .A(\n3/count [0]), .B(\n3/shift_reg [3]), .C(\n3/shift_reg [2]), 
        .D(n829), .Z(n743) );
  AO2 U908 ( .A(\n3/count [2]), .B(n744), .C(n743), .D(n869), .Z(n748) );
  AO2 U909 ( .A(\n3/count [0]), .B(\n3/shift_reg [5]), .C(\n3/shift_reg [4]), 
        .D(n829), .Z(n746) );
  AO2 U910 ( .A(\n3/count [0]), .B(\n3/shift_reg [1]), .C(\n3/shift_reg [0]), 
        .D(n829), .Z(n745) );
  AO2 U911 ( .A(\n3/count [2]), .B(n746), .C(n745), .D(n869), .Z(n747) );
  AO2 U912 ( .A(\n3/count [1]), .B(n748), .C(n747), .D(n845), .Z(n750) );
  IVP U913 ( .A(n752), .Z(n749) );
  AO2 U914 ( .A(n752), .B(n751), .C(n750), .D(n749), .Z(n753) );
  NR2 U915 ( .A(n753), .B(n755), .Z(n754) );
  AO1P U916 ( .A(n755), .B(n870), .C(ss), .D(n754), .Z(n312) );
  ND2 U917 ( .A(n756), .B(n857), .Z(n758) );
  ND2 U918 ( .A(\n3/count1 [0]), .B(n758), .Z(n757) );
  AO3 U919 ( .A(\n3/count1 [0]), .B(n758), .C(n817), .D(n757), .Z(n311) );
  NR2 U920 ( .A(\n3/count1 [0]), .B(n758), .Z(n762) );
  ND2 U921 ( .A(n762), .B(n858), .Z(n761) );
  AO2 U922 ( .A(\n3/count1 [2]), .B(n761), .C(n759), .D(n762), .Z(n760) );
  ND2 U923 ( .A(n760), .B(n817), .Z(n310) );
  AO3 U924 ( .A(n762), .B(n858), .C(n817), .D(n761), .Z(n309) );
  IVP U925 ( .A(n763), .Z(n780) );
  NR2 U926 ( .A(n764), .B(n780), .Z(n775) );
  ND2 U927 ( .A(n765), .B(n775), .Z(n791) );
  NR2 U928 ( .A(n766), .B(n791), .Z(n784) );
  AO6 U929 ( .A(\n1/count [0]), .B(n768), .C(n767), .Z(n770) );
  AO1P U930 ( .A(n772), .B(n771), .C(n770), .D(n769), .Z(n774) );
  ND2 U931 ( .A(n776), .B(n775), .Z(n773) );
  AO3 U932 ( .A(n776), .B(n775), .C(n774), .D(n773), .Z(n778) );
  NR2 U933 ( .A(n780), .B(n779), .Z(n777) );
  AO1P U934 ( .A(n780), .B(n779), .C(n778), .D(n777), .Z(n782) );
  ND2 U935 ( .A(n783), .B(n784), .Z(n781) );
  AO3 U936 ( .A(n783), .B(n784), .C(n782), .D(n781), .Z(n802) );
  IVP U937 ( .A(n793), .Z(n786) );
  ND2 U938 ( .A(n785), .B(n784), .Z(n798) );
  AO2 U939 ( .A(n788), .B(n787), .C(n786), .D(n798), .Z(n790) );
  ND2 U940 ( .A(n792), .B(n791), .Z(n789) );
  AO3 U941 ( .A(n792), .B(n791), .C(n790), .D(n789), .Z(n801) );
  AO6 U942 ( .A(n795), .B(n794), .C(n793), .Z(n797) );
  ND2 U943 ( .A(n795), .B(n799), .Z(n796) );
  AO2 U944 ( .A(n799), .B(n798), .C(n797), .D(n796), .Z(n800) );
  NR4 U945 ( .A(n803), .B(n802), .C(n801), .D(n800), .Z(n807) );
  NR2 U946 ( .A(n806), .B(sclk), .Z(n804) );
  AO2 U947 ( .A(mosi_send_posedge), .B(n806), .C(n807), .D(n804), .Z(n308) );
  AO2 U948 ( .A(n806), .B(miso_receive_posedge), .C(n805), .D(n811), .Z(n307)
         );
  NR2 U949 ( .A(n811), .B(n871), .Z(n809) );
  AO2 U950 ( .A(mosi_send_negedge), .B(n811), .C(n807), .D(n809), .Z(n306) );
  IVP U951 ( .A(n808), .Z(n810) );
  AO2 U952 ( .A(miso_receive_negedge), .B(n811), .C(n810), .D(n809), .Z(n305)
         );
  NR2 U953 ( .A(n813), .B(n812), .Z(n815) );
  IVP U954 ( .A(n815), .Z(n814) );
  AO2 U955 ( .A(n815), .B(\n0/spi_DR [0]), .C(data_mosi[0]), .D(n814), .Z(n304) );
  AO2 U956 ( .A(n815), .B(\n0/spi_DR [1]), .C(data_mosi[1]), .D(n814), .Z(n303) );
  AO2 U957 ( .A(n815), .B(\n0/spi_DR [2]), .C(data_mosi[2]), .D(n814), .Z(n302) );
  AO2 U958 ( .A(n815), .B(\n0/spi_DR [3]), .C(data_mosi[3]), .D(n814), .Z(n301) );
  AO2 U959 ( .A(n815), .B(\n0/spi_DR [4]), .C(data_mosi[4]), .D(n814), .Z(n300) );
  AO2 U960 ( .A(n815), .B(\n0/spi_DR [5]), .C(data_mosi[5]), .D(n814), .Z(n299) );
  AO2 U961 ( .A(n815), .B(\n0/spi_DR [6]), .C(data_mosi[6]), .D(n814), .Z(n298) );
  AO2 U962 ( .A(n815), .B(\n0/spi_DR [7]), .C(data_mosi[7]), .D(n814), .Z(n297) );
  AO2 U963 ( .A(send_data), .B(data_mosi[0]), .C(\n3/shift_reg [0]), .D(n828), 
        .Z(n296) );
  AO2 U964 ( .A(send_data), .B(data_mosi[1]), .C(\n3/shift_reg [1]), .D(n828), 
        .Z(n295) );
  AO2 U965 ( .A(send_data), .B(data_mosi[2]), .C(\n3/shift_reg [2]), .D(n828), 
        .Z(n294) );
  AO2 U966 ( .A(send_data), .B(data_mosi[3]), .C(\n3/shift_reg [3]), .D(n828), 
        .Z(n293) );
  AO2 U967 ( .A(send_data), .B(data_mosi[4]), .C(\n3/shift_reg [4]), .D(n828), 
        .Z(n292) );
  AO2 U968 ( .A(send_data), .B(data_mosi[5]), .C(\n3/shift_reg [5]), .D(n828), 
        .Z(n291) );
  AO2 U969 ( .A(send_data), .B(data_mosi[6]), .C(\n3/shift_reg [6]), .D(n828), 
        .Z(n290) );
  AO2 U970 ( .A(send_data), .B(data_mosi[7]), .C(\n3/shift_reg [7]), .D(n828), 
        .Z(n289) );
endmodule

