`timescale 1ns/1ns
module multiplier1 #(parameter nb = 8 ,parameter nb_x = 0) (
//-----------------------Port directions and deceleration
   input clk,  
   input start,
   input [nb+nb_x-1:0] A, 
   input [nb+nb_x-1:0] B, 
   output reg [2*(nb+nb_x)-1:0] Product,
   output ready
    );

//------------------------------------------------------
//----------------------------------- register deceleration

reg [nb+nb_x-1:0] Multiplicand ;
reg [nb+nb_x-4:0] counter;
reg pass_lsb;
//-------------------------------------------------------
//------------------------------------- wire deceleration

wire product_write_enable;
wire [nb+nb_x+1:0] adder_output;
wire [2:0]c;  
wire [nb+nb_x+1:0]mux;

//---------------------------------------------------------
//-------------------------------------- combinational logic
assign c = {Product[1:0], pass_lsb};
assign mux = (c == 3'b000) ? {(nb+nb_x+2){1'b0}} : 
             (c == 3'b001) ? {Multiplicand[nb+nb_x-1], Multiplicand[nb+nb_x-1], Multiplicand} : 
             (c == 3'b010) ? {Multiplicand[nb+nb_x-1], Multiplicand[nb+nb_x-1], Multiplicand} : 
             (c == 3'b011) ? {Multiplicand[nb+nb_x-1], Multiplicand, 1'b0} :
             (c == 3'b100) ? (~{Multiplicand[nb+nb_x-1], Multiplicand, 1'b0} + 1) : 
             (c == 3'b101) ? (~{Multiplicand[nb+nb_x-1], Multiplicand[nb+nb_x-1], Multiplicand} + 1) : 
             (c == 3'b110) ? (~{Multiplicand[nb+nb_x-1], Multiplicand[nb+nb_x-1], Multiplicand} + 1) : 
             {(nb+nb_x+2){1'b0}}; 


       
assign adder_output = ({Product[2*(nb+nb_x)-1] , Product[2*(nb+nb_x)-1] , Product[2*(nb+nb_x)-1:nb+nb_x]} + mux);
assign ready = (counter>=(nb+nb_x)/2) ? 1 : 0;
//---------------------------------------------------------
//--------------------------------------- sequential Logic
always @ (posedge clk)

   if(start) begin
      counter <= {(nb+nb_x-3){1'b0}} ;
      Product <= {{(nb+nb_x){1'b0}},{{nb_x{B[nb+nb_x-1]}},B}};
      Multiplicand <= {{nb_x{A[nb+nb_x-1]}},A} ;
      pass_lsb <=0;
   end
   else begin
   if(!ready) begin
         counter <= counter + 1;
         pass_lsb <= Product[1];
         Product <= {adder_output , Product[nb+nb_x-1:2]};
   end  
   end
endmodule


