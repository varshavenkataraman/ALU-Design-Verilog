`timescale 1ns/1ps

module alu_tb;
    reg  [7:0] a, b;
    reg  [2:0] op;
    wire [7:0] result;
    wire zero;

    alu uut (.a(a), .b(b), .op(op), .result(result), .zero(zero));

    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, alu_tb);
    end

    initial begin
        $monitor("op=%b a=%d b=%d result=%d zero=%b", op, a, b, result, zero);

        a = 8'd15; b = 8'd10;
        op = 3'b000; #10;

        op = 3'b001; #10;

        op = 3'b010; #10;

        op = 3'b011; #10;

        op = 3'b100; #10;

        op = 3'b101; #10;

        a = 8'd0; b = 8'd0;
        op = 3'b000; #10;

        a = 8'd12;
        op = 3'b110; #10;

        op = 3'b111; #10;

        $finish;
    end
endmodule