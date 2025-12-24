//     modified multiplication:

`timescale 1ns/1ns
module multiplier2(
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
                        //Multiplier saves at product register initially
reg [3:0]  counter;    //clock cycles donsn't change
//-------------------------------------------------------

//------------------------------------- wire deceleration
wire product_write_enable;
wire [8:0] adder_output;    //ALU is 8 bit
//---------------------------------------------------------

//-------------------------------------- combinational logic
assign adder_output = {1'b0, Multiplicand} + {1'b0, Product[15:8]} ;
assign product_write_enable = Product[0];
assign ready = counter[3];
//---------------------------------------------------------

//--------------------------------------- sequential Logic
always @ (posedge clk)

   if(start) begin
      counter <= 4'h0 ;
      Product[7:0] <= B;
      Product[15:8] <= 8'h00;
      Multiplicand <= A ;
   end

   else if(! ready) begin
         counter <= counter + 1;
         Product <= Product >> 1;
      if(product_write_enable)
         Product[15:7] <= adder_output;
   end   

endmodule

