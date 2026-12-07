`timescale 1ns/1ps
module alu_tb;
    reg clk, rst;
    reg [3:0] A, B;
    reg [2:0] sel;
    wire [3:0] Y;
    wire Cout;

    alu_4bit uut (
        .clk(clk), .rst(rst),
        .A(A), .B(B), .sel(sel),
        .Y(Y), .Cout(Cout)
    );

    always #5 clk = ~clk;

    integer i;
    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, uut);

        clk = 0; rst = 1; A = 4'b0000; B = 4'b0000; sel = 3'b000;
        #12 rst = 0;

        sel = 3'bxxx; A = 4'b1111; B = 4'b1111; #10;
        sel = 3'b000; #10;

        for (i = 0; i < 8; i = i + 1) begin
            sel = i[2:0];
            A = 4'b0000; B = 4'b0000; #10; A = 4'b0000; B = 4'b0101; #10; A = 4'b0101; B = 4'b0000; #10;
            A = 4'b1111; B = 4'b1111; #10;
            A = 4'b1010; B = 4'b0101; #10;
            A = 4'b0101; B = 4'b1010; #10;
            A = 4'b1000; B = 4'b0001; #10;
            A = 4'b0001; B = 4'b1000; #10;
        end

       
        for (i = 0; i < 64; i = i + 1) begin
            sel = i[2:0];
            A = $random;
            B = $random;
            #10;
        end

      
        sel = 3'b000; rst = 1; #10;
        rst = 0; #10;
        $finish;
        
    end
endmodule
