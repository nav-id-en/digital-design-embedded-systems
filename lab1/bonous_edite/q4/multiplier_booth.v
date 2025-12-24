`timescale 1ns/1ns
module multiplier_booth (

   input clk,  
   input start,
   input [7:0] A, 
   input [7:0] B, 
   output reg [15:0] Product,
   output ready
    );


reg [7:0] Multiplicand ;


wire enable_write;
wire [9:0] out;
wire [2:0] control_signal;  
wire [9:0] Mux_multiplicand;
reg [2:0] counter;
reg LSB;

assign control_signal = {Product[1:0], LSB};

assign out = ({Product[15] , Product[15] , Product[15:8]} + Mux_multiplicand);
assign ready = counter[2];



assign Mux_multiplicand = (control_signal == 3'b000) ? 9'b000000000 : (control_signal == 3'b001) ? {Multiplicand[7],Multiplicand[7],Multiplicand} :          
                     (control_signal == 3'b010) ? {Multiplicand[7],Multiplicand[7],Multiplicand} : (control_signal == 3'b011) ? {Multiplicand[7],Multiplicand, 1'b0} :
                     (control_signal == 3'b100) ? (~{Multiplicand[7],Multiplicand, 1'b0}+1 ): (control_signal == 3'b101) ? (~{Multiplicand[7],Multiplicand[7],Multiplicand}+1) :          
                     (control_signal == 3'b110) ? (~{Multiplicand[7],Multiplicand[7],Multiplicand}+1) : 9'b000000000 ; 

always @ (posedge clk) begin

   if(start) begin
      Multiplicand <= A ;

      counter <= 3'b000 ;
      LSB <=0;

      Product <= {8'h00, B};
      
   end
   else begin
   if(!ready) begin
       Product <= {out , Product[7:2]};

         counter <= counter + 1;

         LSB <= Product[1];
         
   end  
   end
end
endmodule


