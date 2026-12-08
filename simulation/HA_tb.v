`timescale 1ns/1ps

module HA_tb;

reg A, B;
wire Sum, Carry;

HA dut (
    .A(A),
    .B(B),
    .Sum(Sum),
    .Carry(Carry)
);

initial begin
    $dumpfile("HA.vcd");
    $dumpvars(0, HA_tb);

    A = 0; B = 0; #10;
    A = 0; B = 1; #10;
    A = 1; B = 0; #10;
    A = 1; B = 1; #10;

    $finish;
end

endmodule
