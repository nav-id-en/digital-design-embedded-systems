`timescale 1ns/1ns
module multiplier1 (
//-----------------------Port directions and deceleration
   input clk,  
   input start,
   input [7:0] A, 
   input [7:0] B, 
   output reg [15:0] Product,
   output ready
    );

//------------------------------------------------------
//----------------------------------- register deceleration

reg [7:0] Multiplicand ;
reg [2:0] counter;
reg pass_lsb;
//-------------------------------------------------------
//------------------------------------- wire deceleration

wire product_write_enable;
wire [9:0] adder_output;
wire [2:0]c;  
wire [9:0]mux;

//---------------------------------------------------------
//-------------------------------------- combinational logic
assign c = {Product[1:0], pass_lsb};
assign mux = (c == 3'b000) ? 9'b000000000 : 
                     (c == 3'b001) ? {Multiplicand[7],Multiplicand[7],Multiplicand} :          
                     (c == 3'b010) ? {Multiplicand[7],Multiplicand[7],Multiplicand} :           
                     (c == 3'b011) ? {Multiplicand[7],Multiplicand, 1'b0} :
                     (c == 3'b100) ? (~{Multiplicand[7],Multiplicand, 1'b0}+1 ):    
                     (c == 3'b101) ? (~{Multiplicand[7],Multiplicand[7],Multiplicand}+1) :          
                     (c == 3'b110) ? (~{Multiplicand[7],Multiplicand[7],Multiplicand}+1) :         
                     9'b000000000 ; 
       
assign adder_output = ({Product[15] , Product[15] , Product[15:8]} + mux);
assign ready = counter[2];
//---------------------------------------------------------
//--------------------------------------- sequential Logic
always @ (posedge clk)

   if(start) begin
      counter <= 3'b000 ;
      Product <= {8'h00, B};
      Multiplicand <= A ;
      pass_lsb <=0;
   end
   else begin
   if(!ready) begin
         counter <= counter + 1;
         pass_lsb <= Product[1];
         Product <= {adder_output , Product[7:2]};
   end  
   end
endmodule


