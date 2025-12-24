`timescale 1ns/1ns
module multiplier_gen #(
    parameter nb = 8  // Parameter for bit-width of A and B
)(
    input clk,
    input start,
    input [nb-1:0] A,
    input [nb-1:0] B,
    output reg [2*nb-1:0] Product,
    output ready
);

//----------------------------------- register declaration
reg [nb-1:0] Multiplicand;
reg [$clog2(nb)-1:0] counter;  // Adjusted counter size to be parameterized

//------------------------------------- wire declaration
wire product_write_enable;
wire [nb:0] adder_output;  // ALU is nb-bit

//-------------------------------------- combinational logic
assign adder_output = {Multiplicand[nb-1], Multiplicand} + {Product[2*nb-1], Product[2*nb-1:nb]};
assign product_write_enable = Product[0];
assign ready = (counter == nb);

//--------------------------------------- sequential logic
always @(posedge clk) begin
    if (start) begin
        counter <= 0;
        Product[nb-1:0] <= B;
        Product[2*nb-1:nb] <= {nb{1'b0}}; // Initialize upper part of Product to zero
        Multiplicand <= A;
    end else if (!ready) begin
        counter <= counter + 1;
        Product <= {Product[2*nb-1], Product[2*nb-1:1]};

        if (product_write_enable) begin
            if (counter == nb-1) begin
                Product[2*nb-1:nb-1] <= ~{Multiplicand[nb-1], Multiplicand} + {Product[2*nb-1], Product[2*nb-1:nb]} + 1;
            end else begin
                Product[2*nb-1:nb-1] <= adder_output;
            end
        end
    end
end

endmodule