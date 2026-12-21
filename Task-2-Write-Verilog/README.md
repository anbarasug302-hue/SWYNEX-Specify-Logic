
 Task 2 – Write Verilog

 SWYNEX VLSI Design Internship

 1. Objective
To design and simulate a basic digital logic circuit using Verilog HDL. The design demonstrates the use of reset, enable, and input conditions to control a single output.

 2. Design Description
The digital_controller module generates the output y based on four input signals:

- reset
- enable
- a
- b

The output becomes HIGH only when:
- Reset is LOW (reset = 0)
- Enable is HIGH (enable = 1)
- Input A is HIGH (a = 1)
- Input B is HIGH (b = 1)

 3. Boolean Expression
verilog
y = ~reset & enable & a & b;


 4. Input and Output Details

| Signal | Direction | Description |
|---|---|---|
| reset | Input | Active-high reset |
| enable | Input | Enables the output condition |
| a | Input | First data input |
| b | Input | Second data input |
| y | Output | Result of the logic operation |


5. Verification and Simulation

A Verilog testbench was developed to verify the design.

- All 16 possible input combinations were tested.
- Expected and observed outputs were compared.
- Each test case was checked automatically.
- PASS and FAIL results were displayed.

6. Simulation Results

| Parameter | Result |
|---|---:|
| Total Test Cases | 16 |
| Passed | 16 |
| Failed | 0 |
| Overall Status | PASS |

7. Learning Outcomes

- Understanding basic Verilog module design.
- Implementing combinational logic using continuous assignments.
- Developing a Verilog testbench.
- Verifying all possible input combinations.
- Understanding simulation-based functional verification.

8. Conclusion

The digital controller was successfully designed using Verilog HDL and verified through simulation. All 16 test cases passed, confirming that the output follows the expected Boolean logic.

**Internship:** SWYNEX VLSI Design Internship  
**Task:** Task 2 – Write Verilog
