`timescale 1ns/1ps

module tb_timing;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    wire output_y;

    reg [4:0] vectors [0:15];
    reg expected;

    integer i;
    integer pass_count;
    integer fail_count;
    integer timing_fd;
    integer validation_fd;

    time apply_time;
    time observe_time;

    logic_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin

        $dumpfile("output/task04_timing.vcd");
        $dumpvars(0, tb_timing);

        timing_fd = $fopen("output/timing-results.csv", "w");
        validation_fd = $fopen("output/completed-validation-template.csv", "w");

        if (timing_fd == 0 || validation_fd == 0) begin
            $display("ERROR: Unable to create CSV files.");
            $finish;
        end

        $fdisplay(timing_fd,
        "case_id,apply_time_ps,observe_time_ps,interval_ps,expected,observed,result");

        $fdisplay(validation_fd,
        "test_id,test_case,expected,observed,pass_fail,evidence");

        $readmemb("output/test_vectors.mem", vectors);

        pass_count = 0;
        fail_count = 0;

        reset = 0;
        enable = 0;
        input_a = 0;
        input_b = 0;

        $display("======================================");
        $display("SWYNEX TASK 04 TIMING SIMULATION");
        $display("======================================");

        for (i = 0; i < 16; i = i + 1) begin

            apply_time = $time;

            reset = vectors[i][4];
            enable = vectors[i][3];
            input_a = vectors[i][2];
            input_b = vectors[i][1];
            expected = vectors[i][0];

            #1;

            observe_time = $time;

            if (output_y === expected) begin
                pass_count = pass_count + 1;

                $display("PASS T%02d | Expected=%b Observed=%b",
                         i + 1, expected, output_y);

                $fdisplay(timing_fd,
                "T%02d,%0t,%0t,%0t,%b,%b,PASS",
                i + 1, apply_time, observe_time,
                observe_time - apply_time, expected, output_y);
            end
            else begin
                fail_count = fail_count + 1;

                $display("FAIL T%02d | Expected=%b Observed=%b",
                         i + 1, expected, output_y);

                $fdisplay(timing_fd,
                "T%02d,%0t,%0t,%0t,%b,%b,FAIL",
                i + 1, apply_time, observe_time,
                observe_time - apply_time, expected, output_y);
            end
        end

        // Test 17: Normal operation
        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1;
        #1;

        if (output_y === 1'b1) begin
            pass_count = pass_count + 1;
            $display("PASS T17 | Normal operation");
            $fdisplay(validation_fd,
            "T01,Normal input,1,%b,PASS,simulation", output_y);
        end
        else begin
            fail_count = fail_count + 1;
            $display("FAIL T17 | Normal operation");
            $fdisplay(validation_fd,
            "T01,Normal input,1,%b,FAIL,simulation", output_y);
        end

        // Test 18: Unknown input propagation
        reset = 0;
        enable = 1;
        input_a = 1'bx;
        input_b = 1;
        #1;

        if (output_y === 1'bx) begin
            pass_count = pass_count + 1;
            $display("PASS T18 | Unknown input propagation");
            $fdisplay(validation_fd,
            "T02,Unknown input,x,%b,PASS,simulation", output_y);
        end
        else begin
            fail_count = fail_count + 1;
            $display("FAIL T18 | Unknown input propagation");
            $fdisplay(validation_fd,
            "T02,Unknown input,x,%b,FAIL,simulation", output_y);
        end

        // Test 19: High impedance input propagation
        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1'bz;
        #1;

        if (output_y === 1'bx) begin
            pass_count = pass_count + 1;
            $display("PASS T19 | High impedance input propagation");
            $fdisplay(validation_fd,
            "T03,High impedance input,x,%b,PASS,simulation", output_y);
        end
        else begin
            fail_count = fail_count + 1;
            $display("FAIL T19 | High impedance input propagation");
            $fdisplay(validation_fd,
            "T03,High impedance input,x,%b,FAIL,simulation", output_y);
        end

        $fclose(timing_fd);
        $fclose(validation_fd);

        $display("======================================");
        $display("TOTAL PASSED: %0d", pass_count);
        $display("TOTAL FAILED: %0d", fail_count);

        if (pass_count == 19 && fail_count == 0)
            $display("TASK 04 SIMULATION: ALL TESTS PASSED");
        else
            $display("TASK 04 SIMULATION: FAILURES DETECTED");

        $display("======================================");

        $finish;
    end

endmodule
