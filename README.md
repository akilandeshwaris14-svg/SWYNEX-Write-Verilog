# Task 2 - Write Verilog (Digital Controller, simulated)

All data is **synthetic** (fictional practice case). No credentials or personal data.

## What it does
`controller.v` implements the Task 1 truth table in Verilog:

`out <= (NOT reset) AND enable AND input_a AND input_b` (sampled on rising clock edge)

## Design decisions / assumptions
1. Reset is **synchronous, active-high, highest priority** (same as Task 1).
2. Output is **registered** (updates on the rising clock edge), so it appears one clock after inputs are applied.
3. Inputs are single bits. Unknown (`x`) inputs are not replaced; they propagate to the output so a missing input is visible, not hidden.
4. No timing, setup/hold or asynchronous-reset modelling.

## Files (all in the repo root)
- `controller.v` - design
- `tb_controller.v` - self-checking testbench (16 rows from `practice-data.csv` + 2 extra cases)
- `validation.csv` - tests with expected, observed, pass/fail, evidence
- `Simulation_log.txt` - simulator output (evidence)
- `practice-data.csv`, `data-dictionary.csv`, `validation-template.csv` - original input files, unchanged

## How to run
Simulated on EDA Playground using Icarus Verilog 12.0 (compile options `-Wall -g2012`). Paste `tb_controller.v` into the testbench box and `controller.v` into the design box, then click Run.
Or locally: `iverilog -g2012 -o sim.out controller.v tb_controller.v && vvp sim.out`

## Results
All 16 practice rows plus the missing-input and reset-priority tests passed. Log ends with `ALL TESTS PASSED`. See `Simulation_log.txt` and `validation.csv`.

## Limitations
- Functional simulation only; no synthesis or timing analysis.
- Only the 16 supplied input combinations plus 2 extra cases were tested.
