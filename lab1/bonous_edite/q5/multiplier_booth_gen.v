`timescale 1ns/1ns
module multiplier_booth_gen #(parameter nb = 32) (

   input clk,  
   input start,
   input [nb-1:0] A, 
   input [nb-1:0] B, 
   output reg [2*nb-1:0] Product,
   output ready
    );


reg [nb-1:0] Multiplicand ;
reg [nb-4:0] counter;

wire [2:0]control_signal;  
wire [nb+1:0]Mux_multiplicand ;
reg LSB;

wire enable_write;
wire [nb+1:0] out;


assign control_signal = {Product[1:0], LSB};
assign Mux_multiplicand  = (control_signal == 3'b000) ? {(nb+2){1'b0}} : 
             (control_signal == 3'b001) ? {Multiplicand[nb-1], Multiplicand[nb-1], Multiplicand} : (control_signal == 3'b010) ? {Multiplicand[nb-1], Multiplicand[nb-1], Multiplicand} : 
             (control_signal == 3'b011) ? {Multiplicand[nb-1], Multiplicand, 1'b0} :(control_signal == 3'b100) ? (~{Multiplicand[nb-1], Multiplicand, 1'b0} + 1) : 
             (control_signal == 3'b101) ? (~{Multiplicand[nb-1], Multiplicand[nb-1], Multiplicand} + 1) : (control_signal == 3'b110) ? (~{Multiplicand[nb-1], Multiplicand[nb-1], Multiplicand} + 1) : {(nb+2){1'b0}}; 

assign out = ({Product[2*nb-1] , Product[2*nb-1] , Product[2*nb-1:nb]} + Mux_multiplicand );
assign ready = (counter>=nb/2) ? 1 : 0;



always @ (posedge clk)

   if(start) begin
      counter <= {(nb-3){1'b0}} ;
      
      Multiplicand <= A ;


      LSB <=0;
      Product <= {{(nb){1'b0}},B};
   end
   else begin
   if(!ready) begin
        LSB <= Product[1];
         counter <= counter + 1;
         

    Product <= {out , Product[nb-1:2]};
   end  
   end
endmodule


