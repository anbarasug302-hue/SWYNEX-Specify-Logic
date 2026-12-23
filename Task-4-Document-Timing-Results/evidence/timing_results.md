Digital Controller – Timing and Simulation Results

 1. Project Overview

This document records the timing assumptions, simulation configuration and validation results of the Digital Controller project.

The project uses a simulated Verilog digital controller with reset, enable, input A and input B signals.

 2. Design Logic

The output is generated using the following Boolean expression:

Y = ~reset & enable & A & B

The output becomes HIGH only when reset is LOW and enable, A and B are HIGH.

 3. Simulation Setup

- Simulation environment: EDA Playground
- HDL: Verilog
- Waveform viewer: EPWave
- Waveform file: digital_controller.vcd
- Testbench: digital_controller testbench
- Total test cases: 16

 4. Timing Assumptions

- Each input combination is applied for 10 simulation time units.
- The testbench checks the output after each 10-unit delay.
- Total simulation duration: 160 simulation time units.
- The design is combinational and does not use a clock.
- No physical timing signoff is performed.
- No nanosecond or clock-frequency assumption is made because no timescale is specified.

 5. Simulation Results

| Parameter | Result |
|---|---:|
| Total test cases | 16 |
| Passed | 16 |
| Failed | 0 |
| Pass percentage | 100% |

All 16 supplied binary input combinations produced the expected output.

 Important observations

- T08: Output is HIGH when reset=0, enable=1, A=1 and B=1.
- T16: Output remains LOW when reset=1, enable=1, A=1 and B=1.

 6. Validation Status

| Validation case | Status |
|---|---|
| Normal input | PASS – 16/16 cases |
| Missing or empty input | Pending additional validation |
| Constraint violation | Pending additional validation |

 7. Waveform Evidence

The EPWave waveform generated from the Verilog testbench is included in the evidence folder as `waveform.png`.

It displays the input signals and output transitions during simulation.

 8. Limitations

- This is a fictional practice simulation.
- The design is verified using the supplied binary input combinations.
- Missing-input and constraint-violation scenarios require separate validation.
- No FPGA hardware testing is performed.
- No static timing analysis or physical timing signoff is performed.

 9. Conclusion

The digital controller successfully passed all 16 supplied binary test cases.

The observed simulation outputs matched the expected outputs in every case, with zero failures.

Additional validation cases will be documented separately.
