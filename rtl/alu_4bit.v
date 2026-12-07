module alu_4bit(
    input clk,
    input rst,
    input [3:0] A,
    input [3:0] B,
    input [2:0] sel,
    output reg [3:0] Y,
    output reg Cout
);
    reg [3:0] Y_comb;
    reg Cout_comb;

    always @(*) begin
        case(sel)
            3'b000: {Cout_comb, Y_comb} = A + B;  // Addition
            3'b001: {Cout_comb, Y_comb} = A - B;  // Subtraction
            3'b010: begin Y_comb = A & B; Cout_comb = 1'b0; end // AND
            3'b011: begin Y_comb = A | B; Cout_comb = 1'b0; end // OR
            3'b100: begin Y_comb = A ^ B; Cout_comb = 1'b0; end // XOR
            3'b101: begin Y_comb = ~A;    Cout_comb = 1'b0; end // NOT
            3'b110: begin Y_comb = A << 1; Cout_comb = 1'b0; end // Shift Left
            3'b111: begin Y_comb = A >> 1; Cout_comb = 1'b0; end // Shift Right
            default: begin Y_comb = 4'b0000; Cout_comb = 1'b0; end
        endcase
    end

    always @(posedge clk) begin
        if (rst) begin
            Y <= 4'b0000;
            Cout <= 1'b0;
        end else begin
            Y <= Y_comb;
            Cout <= Cout_comb;
        end
    end
endmodule
