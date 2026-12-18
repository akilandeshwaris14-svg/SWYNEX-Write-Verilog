# Task 2 – Write Verilog (Digital Controller, simulated)

All data is **synthetic** (fictional practice case). No credentials or personal data.

## What it does
`src/controller.v` implements the Task 1 truth table in Verilog:

`out <= (NOT reset) AND enable AND input_a AND input_b`  (sampled on rising clock edge)

## Design decisions / assumptions
1. Reset is **synchronous, active-high, highest priority** (same as Task 1).
2. Output is **registered** (updates on the rising clock edge), so it appears one clock after inputs are applied.
3. Inputs are single bits. Unknown (`x`) inputs are not replaced; they propagate to the output so a missing input is visible, not hidden.
4. No timing, setup/hold or asynchronous-reset modelling.

## Files
- `src/controller.v` – design
- `sim/tb_controller.v` – self-checking testbench (16 rows from `practice-data.csv` + 2 extra cases)
- `input/` – original CSVs, unchanged
- `validation.csv` – tests with expected, observed, pass/fail, evidence
- `sim/simulation_log.txt` – simulator output (evidence)

## How to run
Icarus Verilog: `iverilog -o sim.out src/controller.v sim/tb_controller.v && vvp sim.out`
Or paste both files into EDA Playground (Icarus Verilog, tick "Open EPWave after run").

## Results
See `sim/simulation_log.txt` and `validation.csv`.

## Limitations
- Functional simulation only; no synthesis or timing analysis.
- Only the 16 supplied input combinations plus 2 extra cases were tested.
