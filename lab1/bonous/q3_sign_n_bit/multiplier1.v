`timescale 1ns/1ns
module multiplier1 #(parameter nb = 8) (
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

//-------------------------------------------------------

//------------------------------------- wire deceleration


reg [nb-1:0] Multiplicand ;
reg [nb-4:0] counter;
reg flag;
wire product_write_enable;
wire [nb:0] adder_output;
wire [nb-1:0]mux = (Product[0]) ? Multiplicand : 0 ; 
//---------------------------------------------------------
//-------------------------------------- combinational logic
assign adder_output = flag ? ( {Product[2*nb-1],Product[2*nb-1:nb]} - {mux[nb-1],mux} ) : ( {Product[2*nb-1],Product[2*nb-1:nb]} + {mux[nb-1],mux} );
assign ready = (counter>=nb) ? 1 : 0;
//---------------------------------------------------------
//--------------------------------------- sequential Logic
always @ (posedge clk)

   if(start) begin
      counter <= 0 ;
      Product <= {{nb{1'b0}} , B};
      Multiplicand <= A ;
      flag <= 0 ;
   end
   else begin
   if (counter >= nb-2) begin
      flag <= 1;
   end
   if(!ready) begin
         counter <= counter + 1;
         Product <= {adder_output , Product[nb-1:1]};
   end  
   end
endmodule
