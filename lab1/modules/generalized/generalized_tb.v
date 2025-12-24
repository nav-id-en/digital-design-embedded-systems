`timescale 1ns/1ns

module multiplier_gen_tb();
    parameter nb = 8; // Parameter for bit-width of A and B
    parameter no_of_tests = 100;

    //------------------ Generating clock signal at 100MHz
    reg clk = 1'b1;
    always #5 clk = ~clk;
    //-----------------------------------------------------
 
    //-------------------------------------- Reg declaration 
    reg start;
    reg signed [nb-1:0] A, B, C, D;
    reg signed [2*nb-1:0] expected_product;
    //----------------------------------------------------------    
    integer i, j, err = 0;
    
    initial begin
        start = 0;

        @(posedge clk);
        @(posedge clk);
        @(posedge clk);
        #1;

        //------------------------------------------ Repeat the test no_of_tests times with different random numbers
        for(i=0; i<no_of_tests; i=i+1) begin
            A = $random();    
            B = $random();
            expected_product = A * B;
            C = A;
            D = B;
            
            //---------------------------------- Generating start signal -------------------------------------------------------------     
            start = 1;
            @(posedge clk);
            #1;
            start = 0;
            A = 'bx; // When start becomes "1" we register A & B and their changes are not important after start becomes "0"
            B = 'bx;
            //----------------------------------------------------------------------------------------------------------------------
            
            //----------------------------------- Wait until multiplication is complete
            for(j=0; j<=nb; j=j+1) @(posedge clk);
            @(posedge clk);
            //------------------------------------------------------------------------------

            $write("%x (%0d) x %x (%0d) = %x (%0d) ", C, C, D, D, uut.Product, uut.Product);

            if (expected_product === uut.Product)
                $display(", OK");
            else 
                $display(", ERROR: expected %x, got %x", expected_product, uut.Product); 
        end

        $stop;
    end

    multiplier_gen #(.nb(nb)) uut (
        .clk(clk),
        .start(start),
        .A(A),
        .B(B),
        .Product(),
        .ready()
    );

endmodule