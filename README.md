# digital-voting-machine-verilog
Digital Voting Machine Using Verilog HDL

Project Overview

A four-candidate digital voting machine designed using Verilog HDL. The system maintains individual vote counts for candidates A, B, C and D using 8-bit counters.

Features

- Supports four candidates.
- Individual 8-bit vote counters.
- Positive-edge-triggered counting.
- Asynchronous active-high reset.
- Verilog testbench for functional verification.
- Simulation waveform analysis.

Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave

Working Principle

The system checks vote inputs at every positive edge of the clock. When a candidate's vote input is HIGH, the corresponding counter increments by one.

The asynchronous reset clears all four counters immediately.

Simulation Results

Expected final vote counts:

Candidate| Votes
A| 2
B| 1
C| 0
D| 1

Project Files

- "design.sv" – RTL design.
- "testbench.sv" – Simulation testbench.
- "waveform.png" – Simulation waveform (to be added).

Future Improvements

- Button debouncing.
- Single-vote-per-button-press detection.
- Seven-segment display interface.

Author

Ayan Devlekar

Electronics and Telecommunication Engineering Student