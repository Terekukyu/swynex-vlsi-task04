# SWYNEX VLSI Internship - Task 04
# Simulation Timing and Results Report

## 1. Introduction

This report documents the RTL simulation, timing assumptions, functional
verification results, and waveform evidence for the logic_controller design.

The objective is to record the relationship between applied input vectors
and observed combinational output values.

## 2. Design Description

Design module: logic_controller

Inputs:
- reset
- enable
- input_a
- input_b

Output:
- output_y

Boolean equation:

Y = NOT(reset) AND enable AND input_a AND input_b

The design is purely combinational. It contains no clock, sequential
elements, or intentional state.

## 3. Simulation Environment

Simulator: Icarus Verilog
Waveform format: VCD
Waveform viewer: GTKWave
Simulation time unit: 1 ns
Simulation time precision: 1 ps

## 4. Timing Methodology

The testbench applies each input vector and waits for 1 ns before sampling
the output.

The interval is a testbench observation interval, not a physical delay
measurement.

The CSV timestamps use picoseconds. A recorded interval of 1000 ps
corresponds to 1 ns.

No standard-cell library timing model or extracted parasitic data is used.

## 5. Functional Verification

Sixteen test vectors are generated from practice-data.csv.

The testbench compares the observed output against the expected output
for every vector.

Additional four-state simulation checks:
1. Normal operation: output expected to be logic 1.
2. Unknown input: output expected to propagate X.
3. High-impedance input: output expected to resolve to X.

## 6. Results

Total test cases: 19
Passed: 19
Failed: 0

Result: All testbench checks passed.

The detailed per-vector results are available in:
- output/timing-results.csv
- output/completed-validation-template.csv

The complete simulator transcript is available in:
- evidence/simulation-log.txt

## 7. Waveform Evidence

The generated waveform is:
output/task04_timing.vcd

The waveform can be inspected using GTKWave.

Signals:
- reset
- enable
- input_a
- input_b
- output_y

The waveform demonstrates the input stimulus and corresponding
combinational output response over simulation time.

## 8. Limitations and Engineering Interpretation

The results establish RTL functional correctness for the tested vectors
and demonstrate four-state simulation behavior.

They do not establish physical propagation delay, maximum operating
frequency, setup or hold margins, or post-layout timing closure.

The following implementation and signoff activities are outside the
scope of this task:
- Technology mapping with a characterized standard-cell library
- SDF timing annotation
- Placement and routing
- Parasitic extraction
- Static timing analysis
- Post-layout timing verification

The X and Z scenarios are simulation-level checks. They do not imply that
the synthesized hardware can physically detect unknown or high-impedance
logic values.

## 9. Conclusion

The logic_controller RTL passed all 19 testbench checks.

The generated timing CSV, validation CSV, simulation log, and VCD waveform
provide reproducible evidence of the RTL simulation results.

The documented 1 ns interval is strictly a testbench observation interval
and must not be interpreted as an ASIC propagation delay.
