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

//-------------------------------------------------------

//------------------------------------- wire deceleration


reg [7:0] Multiplicand ;
reg [3:0] counter;
reg flag;
wire product_write_enable;
wire [8:0] adder_output;
wire [7:0]mux = (Product[0]) ? Multiplicand : 8'b00000000 ; 
//---------------------------------------------------------
//-------------------------------------- combinational logic
assign adder_output = flag ? ( {Product[15],Product[15:8]} - {mux[7],mux} ) : ( {Product[15],Product[15:8]} + {mux[7],mux} );
assign ready = counter[3];
//---------------------------------------------------------
//--------------------------------------- sequential Logic
always @ (posedge clk)

   if(start) begin
      counter <= 4'h0 ;
      Product <= {8'h00, B};
      Multiplicand <= A ;
      flag <= 0 ;
   end
   else begin
   if (counter >= 6) begin
      flag <= 1;
   end
   if(!ready) begin
         counter <= counter + 1;
         Product <= {adder_output , Product[7:1]};
   end  
   end
endmodule
