// File: and_tb.v
`timescale 1ns/1ps

module and_tb;
    reg a, b;      // Inputs
    wire y;        // Output

    // Instantiate the AND gate
    and_gate uut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $display("=== AND Gate Testbench ===");
        $monitor("Time=%0t | a=%b b=%b | y=%b", $time, a, b, y);
$dumpfile("and_gate.vcd");
    $dumpvars(0, and_tb);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("=== Test Complete ===");
        $finish;
    end
endmodule
