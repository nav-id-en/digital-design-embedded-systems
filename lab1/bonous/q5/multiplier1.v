`timescale 1ns/1ns
module multiplier1 #(parameter nb = 32) (
//-----------------------Port directions and deceleration
   input clk,  
   input start,
   input [nb-1:0] A, 
   input [nb-1:0] B, 
   output reg [2*nb-1:0] Product,
   output ready
    );

//------------------------------------------------------
//----------------------------------- register deceleration

reg [nb-1:0] Multiplicand ;
reg [nb-4:0] counter;
reg pass_lsb;
//-------------------------------------------------------
//------------------------------------- wire deceleration

wire product_write_enable;
wire [nb+1:0] adder_output;
wire [2:0]c;  
wire [nb+1:0]mux;

//---------------------------------------------------------
//-------------------------------------- combinational logic
assign c = {Product[1:0], pass_lsb};
assign mux = (c == 3'b000) ? {(nb+2){1'b0}} : 
             (c == 3'b001) ? {Multiplicand[nb-1], Multiplicand[nb-1], Multiplicand} : 
             (c == 3'b010) ? {Multiplicand[nb-1], Multiplicand[nb-1], Multiplicand} : 
             (c == 3'b011) ? {Multiplicand[nb-1], Multiplicand, 1'b0} :
             (c == 3'b100) ? (~{Multiplicand[nb-1], Multiplicand, 1'b0} + 1) : 
             (c == 3'b101) ? (~{Multiplicand[nb-1], Multiplicand[nb-1], Multiplicand} + 1) : 
             (c == 3'b110) ? (~{Multiplicand[nb-1], Multiplicand[nb-1], Multiplicand} + 1) : 
             {(nb+2){1'b0}}; 


       
assign adder_output = ({Product[2*nb-1] , Product[2*nb-1] , Product[2*nb-1:nb]} + mux);
assign ready = (counter>=nb/2) ? 1 : 0;
//---------------------------------------------------------
//--------------------------------------- sequential Logic
always @ (posedge clk)

   if(start) begin
      counter <= {(nb-3){1'b0}} ;
      Product <= {{(nb){1'b0}},B};
      Multiplicand <= A ;
      pass_lsb <=0;
   end
   else begin
   if(!ready) begin
         counter <= counter + 1;
         pass_lsb <= Product[1];
         Product <= {adder_output , Product[nb-1:2]};
   end  
   end
endmodule


