 SWYNEX Internship Assignment – Specify Logic

 1. Project Overview

This project implements and verifies a digital logic controller using the synthetic practice dataset provided for the SWYNEX VLSI Design Internship assignment.

The objective is to derive the Boolean logic from the supplied truth table, implement the logic, and verify the calculated outputs against the expected outputs.

 2. Input Dataset

The project uses the following input signals:

 `reset`
 `enable`
 `input_a`
 `input_b`

Output signal:

 `expected_output`

The original dataset contains 16 test cases, from T01 to T16.

 3. Boolean Expression

The Boolean expression derived from the supplied truth table is:

Y = ~reset & enable & input_a & input_b

The output becomes 1 only when:
 reset = 0
 enable = 1
 input_a = 1
 input_b = 1

For all other supplied input combinations, the output is 0.

 4. Truth Table Verification

The truth table was entered into Microsoft Excel.

An additional column named `calculated_output` was created using an Excel formula to independently calculate the output.

A `verification_status` column was added to compare the calculated output with the expected output.

 5. Validation Results

 Total test cases: 16
 Passed test cases: 16
 Failed test cases: 0

All 16 supplied test cases showed PASS in the Excel verification.

 6. Tools Used

 Microsoft Excel – Truth table and output verification
 CircuitVerse – Planned logic circuit implementation and simulation
 Notepad / Visual Studio Code – Project documentation

 7. Assumptions

 All input signals are treated as binary values (0 and 1).
 The Boolean expression is derived from the supplied truth table.
 The dataset does not specify clock behaviour.
 The dataset does not specify whether reset is synchronous or asynchronous.

Therefore, no clocked behaviour or reset timing is assumed.

 8. Limitations

 The dataset contains only 16 synthetic practice test cases.
 Clock-related behaviour is not specified.
 Synchronous or asynchronous reset behaviour is not specified.
 The Excel verification checks only the supplied input combinations.

 9. Project Files

 `data/working-output.xlsx` – Excel workbook containing the truth table and verification.
 `data/practice-data.csv` – Original practice dataset.
 `data/data-dictionary.csv` – Company-provided file.
 `data/validation-template.csv` – Company-provided file.
 `evidence/` – Simulation and validation screenshots.

 10. Project Status

Excel truth table and output verification completed successfully.

Circuit implementation and simulation evidence are pending.
