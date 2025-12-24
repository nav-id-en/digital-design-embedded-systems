`timescale 1ns/1ns
module multiplier1(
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
reg [3:0]  counter;
//-------------------------------------------------------

//------------------------------------- wire deceleration
wire product_write_enable;
wire [15:0] adder_output;
wire [7:0]max = (Product[0]) ? Multiplicand : 8'b00000000 ; 
//---------------------------------------------------------

//-------------------------------------- combinational logic
assign adder_output = max + Product[15:8];
assign ready = counter[3];
//---------------------------------------------------------

//--------------------------------------- sequential Logic
always @ (posedge clk)

   if(start) begin
      counter <= 4'h0 ;
      Product <= {8'h00, B};
      Multiplicand <= A ;
   end

   else if(! ready) begin
         counter <= counter + 1;
         Product <= {adder_output , Product[7:1]};
   end   

endmodule
