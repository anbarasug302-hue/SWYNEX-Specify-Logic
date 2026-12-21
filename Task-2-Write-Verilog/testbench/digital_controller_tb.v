// Code your testbench here
// or browse Examples

module testbench;

    reg reset, enable, a, b;
    wire y;

    integer i;
    integer pass_count;
    integer fail_count;
    reg expected_output;

    // Connect the testbench to the design
    digital_controller DUT (
        .reset(reset),
        .enable(enable),
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin

        pass_count = 0;
        fail_count = 0;

      $display("CASE | RESET | ENABLE | A | B | EXPECTED | OBSERVED | STATUS");

        // Test all 16 combinations
        for (i = 0; i < 16; i = i + 1) begin

            {reset, enable, a, b} = i;

            expected_output = (i == 7) ? 1'b1 : 1'b0;

            #10;

            if (y === expected_output) begin
                pass_count = pass_count + 1;
              $display("T%02d | %b| %b | %b | %b | %b | %b | PASS",
                    i+1, reset, enable, a, b, expected_output, y);
            end
            else begin
                fail_count = fail_count + 1;
              $display("T%02d | %b | %b | %b | %b | %b | %b | FAIL",
                    i+1, reset, enable, a, b, expected_output, y);
            end

        end

        $display("----------------------------------------");
        $display("TOTAL PASS = %0d", pass_count);
        $display("TOTAL FAIL = %0d", fail_count);

        $finish;

    end

endmodule
