module multiplier1(
    input clk,
    input start,
    input [7:0] A,
    input [7:0] B,
    output [15:0] Product,
    output ready
);
wire [15:0] out_control;

control uut_control (
    .MC(A),
    .clk(clk),
    .reset(start),
    .MP(B),
    .out(out_control),
    .ready(ready)
);
assign Product = out_control;

endmodule


module full_adder(
    input [15:0] A,
    input [15:0] B,
    output [15:0] out
);
assign out = A + B; 
endmodule

module Multiplicand(
    input clk,
    input reset,
    input [7:0] A,
    output reg [15:0] out
);
always @(posedge clk or posedge reset) begin
    if (reset) begin
        out[15:8] <= 8'b00000000;
        out[7:0] <= A;
    end else begin
        out <= out << 1;
    end
end 
endmodule

module Multiplier(
    input clk,
    input reset,
    input [7:0] A,
    output out,
    output reg ready
);
reg [7:0] m;
reg [3:0] conter;
assign out = m[0];
always @(posedge clk or posedge reset) begin
    if (reset) begin
        m <= 8'b0;
        m <= A;
        ready <=0;
        conter <=0;
    end
    else begin
        m <= m >> 1;
        conter <= conter +1 ;
    end
    if (conter >= 8)begin
        ready <=1;
    end
end 
endmodule

module Product(
    input clk,
    input reset,
    input [15:0] A,
    output reg [15:0] out
);
always @(posedge clk or posedge reset) begin
    if (reset) begin
        out <= 16'b0;
    end else begin
        out <= A;
    end
end 
endmodule

module control(
    input [7:0] MC,
    input clk,
    input reset,
    input [7:0] MP,
    output [15:0] out,
    output ready
);
wire [15:0] out_mc;
wire out_mp;
wire [15:0] out_adder;
wire [15:0] out_product;
wire [15:0] input_product;
wire ready_out;
assign ready = ready_out;

assign input_product = out_mp ? out_adder : out_product;
assign out = out_product;

Multiplicand asli1 (.clk(clk), .reset(reset), .A(MC), .out(out_mc));
Multiplier asli2 (.clk(clk), .reset(reset), .A(MP), .out(out_mp) , .ready(ready_out));
full_adder asli3 (.A(out_mc), .B(out_product), .out(out_adder));
Product asli4 (.clk(clk), .reset(reset), .A(input_product), .out(out_product));



endmodule



