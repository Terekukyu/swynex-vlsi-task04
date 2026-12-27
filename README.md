# SWYNEX VLSI Internship - Task 04
## Document Timing and Results

### 1. Objective
Document RTL simulation timing assumptions, expected and observed outputs,
validation results, and waveform evidence for a combinational logic controller.

### 2. Design Under Test
Module: logic_controller

Boolean function:

Y = NOT(reset) AND enable AND input_a AND input_b

The design is combinational and has no clock input.

### 3. Project Structure

- input/: CSV practice data, data dictionary, validation template
- rtl/: Verilog RTL design
- testbench/: timing-aware Verilog testbench
- output/: generated vectors, simulation executable, VCD and CSV results
- evidence/: simulation log and evidence index
- docs/: detailed simulation report

### 4. Tools
- Icarus Verilog
- GTKWave
- Linux / WSL Ubuntu

### 5. Run Instructions

Generate test vectors:

    python3 prepare_vectors.py

Compile:

    iverilog -g2012 -Wall -o output/task04_sim rtl/logic_controller.v testbench/tb_timing.v

Run:

    vvp output/task04_sim | tee evidence/simulation-log.txt

Open waveform:

    gtkwave output/task04_timing.vcd

### 6. Verification Results

The testbench checks:
- 16 CSV-generated functional input vectors
- Normal operation
- Unknown (X) input propagation
- High-impedance (Z) input propagation

Total checks: 19
Expected passing checks: 19
Observed passing checks: 19
Observed failing checks: 0

### 7. Timing Interpretation

The testbench applies input vectors and observes the combinational output
after a 1 ns simulation interval.

The CSV timestamps are expressed in picoseconds. Thus, an interval of
1000 ps corresponds to 1 ns.

This is a testbench stimulus-to-observation interval. It is not a measured
standard-cell propagation delay.

### 8. Limitations

This task performs RTL functional simulation only.

It does not include:
- Standard-cell timing models
- SDF back-annotation
- Parasitic extraction
- Placement and routing
- Static timing analysis
- Setup and hold analysis
- Post-layout timing signoff

X and Z checks demonstrate four-state RTL simulation behavior. They do not
constitute physical input fault detection.

### 9. Reproducibility

Run the commands in Section 5 from the project root directory.
The generated waveform and CSV files are stored in output/.
