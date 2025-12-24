`timescale 1ns/1ns
module multiplier_gen #(parameter nb = 8) (
   input clk,  
   input start,
   input [nb-1:0] A, 
   input [nb-1:0] B, 
   output reg [2*nb-1:0] Product,
   output ready
);


reg flag_lastpartialpr;
reg [nb-1:0] my_multiplicand;
reg [nb-1:0] counter;  

wire [nb-1:0] Mux_out;
wire [nb:0] adder_output;


assign Mux_out = (Product[0]) ? my_multiplicand : {nb{1'b0}};


assign adder_output = flag_lastpartialpr ? 
                      ({Product[2*nb-1], Product[2*nb-1:nb]} - {Mux_out[nb-1], Mux_out}) :
                      ({Product[2*nb-1], Product[2*nb-1:nb]} + {Mux_out[nb-1], Mux_out});


assign ready = (counter >= nb) ? 1 : 0;


always @(posedge clk) begin
   if (start) begin
      counter <= 0;
      Product <= {{nb{1'b0}}, B}; 
      my_multiplicand <= A;
      flag_lastpartialpr <= 0;
   end 
   else if (!ready) begin
      Product <= {adder_output, Product[nb-1:1]}; 
      counter <= counter + 1;
      if (counter >= nb-2)
         flag_lastpartialpr <= 1;
   end
   
end

endmodule
