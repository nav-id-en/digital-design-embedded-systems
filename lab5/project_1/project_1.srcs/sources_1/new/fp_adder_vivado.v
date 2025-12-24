`timescale 1ns/1ns
module signemag_to_twos (input wire [28:0] a, 
                   
                        output wire [28:0] c);

wire signA;
assign signA = a[27];

wire[26:0] magnitude;
assign magnitude = a[26:0];
wire[26:0] twos_of_magnitude;
assign twos_of_magnitude = ~magnitude +1;
assign c = !signA ? {2'b00, magnitude} : |magnitude==1 ? {2'b11, twos_of_magnitude} : 29'b00000000000000000000000000000;

endmodule


module twos_to_signmag (input wire [28:0] a, 
                   
                        output wire [27:0] c,
                        output wire sign);

wire [28:0] complementA;
wire [28:0] twos_a;
assign twos_a = ~a + 1 ;
assign sign = a[28];

assign c = !sign? a[27:0] : twos_a[27:0] ; 

endmodule






module fp_adder (input wire [31:0] a,
            input wire [31:0] b,
            output wire [31:0] s);

wire Exp_allZ_A;
wire Exp_allZ_B;
wire [7:0] ExpA;
wire [7:0] ExpB;
wire [8:0] Expdiffrence;
wire [8:0] absexpdiffrence;
wire barrow;
wire [7:0]largerExp;
wire [25:0]fractionA;
wire [25:0]fractionB;
wire [25:0]smallerfrac;
wire [25:0]largerfrac;
wire [25:0]shiftedfrac;
wire [28:0] inputALU_smaller_signmag;
wire [28:0] inputALU_bigger_signmag;

wire [28:0] inputALU_smaller_twos;
wire [28:0] inputALU_bigger_twos;

wire [28:0] adder_output_twos;

wire [25:0] shiftedtemp_smallerfraq;
wire [8:0] howmuchshifttoleft;
wire sticky;

wire [4:0] leading_one;
wire [27:0] adder_output;
wire sign_result;
wire [27:0] normalized1_result;
wire flag_shiftright;
wire flag_shift_left;
wire flag_dontshift;

wire[7:0] adjusted_exp;





assign Exp_allZ_A = ~ (|a[30:23]);
assign Exp_allZ_B = ~ (|b[30:23]);
assign ExpA = Exp_allZ_A? 8'b00000001: a[30:23];
assign ExpB = Exp_allZ_B? 8'b00000001: b[30:23];
assign Expdiffrence = {1'b0, ExpA} + ~{1'b0, ExpB} +1;
assign barrow = Expdiffrence[8];
assign absexpdiffrence  =barrow ? {1'b0, ExpB}  + ~{1'b0, ExpA} +1 : {1'b0, ExpA} + ~{1'b0, ExpB} + 1;
assign largerExp = barrow ? ExpB : ExpA;
assign fractionA = Exp_allZ_A? {1'b0, a[22:0], 2'b00} : {1'b1, a[22:0], 2'b00};
assign fractionB = Exp_allZ_B? {1'b0, b[22:0], 2'b00} : {1'b1, b[22:0], 2'b00};
assign smallerfrac = barrow ? fractionA : fractionB;
assign largerfrac = barrow ? fractionB : fractionA;
assign shiftedfrac = smallerfrac >> absexpdiffrence[7:0];



assign sticky = absexpdiffrence == 0? 0 :
                absexpdiffrence == 1? 0:
                absexpdiffrence == 2? 0:
                absexpdiffrence == 3? smallerfrac[2] :
                absexpdiffrence == 4? |smallerfrac[3:2] :
                absexpdiffrence == 5? |smallerfrac[4:2] :
                absexpdiffrence == 6? |smallerfrac[5:2] :
                absexpdiffrence == 7? |smallerfrac[6:2] :
                absexpdiffrence == 8? |smallerfrac[7:2] :
                absexpdiffrence == 9? |smallerfrac[8:2] :
                absexpdiffrence == 10? |smallerfrac[9:2] :
                absexpdiffrence == 11? |smallerfrac[10:2] :
                absexpdiffrence == 12? |smallerfrac[11:2] :
                absexpdiffrence == 13? |smallerfrac[12:2] :
                absexpdiffrence == 14? |smallerfrac[13:2] :
                absexpdiffrence == 15? |smallerfrac[14:2] :
                absexpdiffrence == 16? |smallerfrac[15:2] :
                absexpdiffrence == 17? |smallerfrac[16:2] :
                absexpdiffrence == 18? |smallerfrac[17:2] :
                absexpdiffrence == 19? |smallerfrac[18:2] :
                absexpdiffrence == 20? |smallerfrac[19:2] :
                absexpdiffrence == 21? |smallerfrac[20:2] :
                absexpdiffrence == 22? |smallerfrac[21:2] :
                absexpdiffrence == 23? |smallerfrac[22:2] :
                absexpdiffrence == 24? |smallerfrac[23:2] :
                absexpdiffrence == 25? |smallerfrac[24:2] :
                absexpdiffrence >= 26? |smallerfrac[25:2] :
                0;


// assign howmuchshifttoleft = 28 - absexpdiffrence;
// assign shiftedtemp_smallerfraq = (howmuchshifttoleft>=0) ? (smallerfrac << howmuchshifttoleft) : smallerfrac ;
// assign sticky = |shiftedtemp_smallerfraq;


assign inputALU_smaller_signmag = barrow ? {1'b0, a[31], shiftedfrac, sticky} : {1'b0, b[31], shiftedfrac, sticky};
assign inputALU_bigger_signmag = barrow ? {1'b0, b[31], largerfrac, 1'b0} : {1'b0, a[31], largerfrac, 1'b0};

signemag_to_twos myconverter1(inputALU_smaller_signmag, inputALU_smaller_twos);
signemag_to_twos myconverter2(inputALU_bigger_signmag, inputALU_bigger_twos);

assign adder_output_twos = inputALU_bigger_twos + inputALU_smaller_twos;

twos_to_signmag myconverter3(adder_output_twos, adder_output, sign_result);


assign leading_one = adder_output[27] ? 1:
                         adder_output[26] ? 2:
                         adder_output[25] ? 3:
                         adder_output[24] ? 4:
                         adder_output[23] ? 5:
                         adder_output[22] ? 6:
                         adder_output[21] ? 7:
                         adder_output[20] ? 8:
                         adder_output[19] ? 9:
                         adder_output[18] ? 10:
                         adder_output[17] ? 11:
                         adder_output[16] ? 12:
                         adder_output[15] ? 13:
                         adder_output[14] ? 14:
                         adder_output[13] ? 15:
                         adder_output[12] ? 16:
                         adder_output[11] ? 17:
                         adder_output[10] ? 18:
                         adder_output[9] ? 19:
                         adder_output[8] ? 20:
                         adder_output[7] ? 21:
                         adder_output[6] ? 22:
                         adder_output[5] ? 23:
                         adder_output[4] ? 24:
                         adder_output[3] ? 25:
                         adder_output[2] ? 26:
                         adder_output[1] ? 27:
                         adder_output[0] ? 28: 29;


assign flag_shift_left = (leading_one > 2) ? 1 : 0;    //decreasing exp   (both are subnormal)
assign flag_shiftright = (leading_one ==1) ? 1 : 0;    //increasing exp   (Exp's equal and both normalized)
assign flag_dontshift = (leading_one ==2) ? 1 : 0;     // ()



wire [7: 0] Min_shift_exp = (largerExp > leading_one -2) ? leading_one-2 : largerExp-1 ;



assign normalized1_result = flag_dontshift ? adder_output :
                            flag_shiftright? adder_output>>1 :
                            flag_shift_left? adder_output<< Min_shift_exp : 0;


assign adjusted_exp = flag_dontshift ? largerExp :
                            flag_shiftright? largerExp + 1 :
                            flag_shift_left? largerExp - Min_shift_exp : 0;

wire round;

assign round = flag_dontshift? ( (adder_output[2]==0) | (adder_output[3:0]==4'b0100) ) ? 0 : 1  :
                                flag_shiftright? ( (adder_output[3]==0) | (adder_output[4:0]==4'b01000) ) ? 0 : 1 :
                                (leading_one==3)? ( (adder_output[1]==0) | (adder_output[2:0]==4'b010) ) ? 0 : 1 :
                                (leading_one==4)? ( (adder_output[0]==0) | (adder_output[1:0]==4'b01) ) ? 0 : 1 :
                                0;

wire [24:0] rounded_25bit_result;
assign rounded_25bit_result = round ? normalized1_result[27:3] + 1 : normalized1_result[27:3] ;
wire normalize_again_flag;
assign normalize_again_flag = rounded_25bit_result[24];
wire [23:0] normalized_again_result;

assign normalized_again_result = normalize_again_flag ? rounded_25bit_result[24:1] : rounded_25bit_result[23:0] ;

wire [7:0] exp_after_second_normalization;

assign exp_after_second_normalization = normalize_again_flag ? adjusted_exp + 1 : adjusted_exp;

wire flag_subnormal;

assign flag_subnormal = !normalized_again_result[23];

wire[7:0] final_Exp;

assign final_Exp = flag_subnormal ? 0 : exp_after_second_normalization;

wire [22:0] final_frac = normalized_again_result[22:0];

assign s = {sign_result, final_Exp, final_frac};





endmodule