
 Task 3 – Simulate Testbench

 Overview
This task focuses on verifying the Digital Controller design using a Verilog testbench. The approved design from Task 2 is used without modification.

 Objective
- Develop a Verilog testbench for the Digital Controller.
- Apply all 16 possible input combinations.
- Compare the actual output with the expected output.
- Verify the functionality through simulation.
- Generate and observe the waveform using VCD.

 Design Inputs and Output

| Signal | Description |
|---|---|
| reset | Reset input |
| enable | Enable input |
| a | Input A |
| b | Input B |
| y | Output |

 Testbench Methodology

1. Initialize the pass and fail counters.
2. Apply all 16 combinations of the four input signals.
3. Calculate the expected output for each test case.
4. Wait for the design output to settle.
5. Compare the expected output with the observed output.
6. Display PASS or FAIL in the simulation console.
7. Display the total number of passed and failed test cases.

 Expected Output Condition

The expected output is HIGH only when the input combination is:

reset = 0, enable = 1, a = 1, b = 1

For all other input combinations, the expected output is LOW.

 Simulation and Waveform

The simulation is performed using **EDA Playground** with the Icarus Verilog simulator.

VCD waveform generation is enabled using:

verilog
$dumpfile("digital_controller.vcd");
$dumpvars(0, testbench);


The generated waveform is viewed using EPWave.

 Simulation Waveform

![Digital Controller Simulation Waveform](simulation_waveform.png)

 Verification Results

- Total test cases: 16
- Input combinations: All possible combinations
- Output checking: Expected vs Observed
- Verification status: PASS/FAIL comparison

 Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog Simulator
- EPWave Waveform Viewer

 Conclusion

The Digital Controller design was verified using a Verilog testbench. All 16 input combinations were applied, and the observed output was compared with the expected output. The VCD waveform was generated to visually verify the signal transitions.

**Task 3 – Testbench Simulation Completed.**
