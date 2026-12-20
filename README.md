# Digital Password Lock using Verilog HDL

## 1. Project Overview
This project implements a simple digital password lock
system using Verilog HDL.

The system accepts a 4-bit serial password and checks
whether it matches the predefined password.

## 2. Design Specifications
- Password: 1011
- Password length: 4 bits
- Input: Serial data
- Storage: 4-bit shift register
- Comparison: Equality comparator
- Reset: Active-high reset

## 3. Tools Used
- Verilog HDL
- EDA Playground
- Icarus Verilog Simulator

## 4. Working Principle
1. Password bits are entered serially.
2. A shift register stores the entered bits.
3. The comparator checks the stored password.
4. If the password matches 1011, unlock becomes HIGH.
5. If the password is incorrect, error becomes HIGH.

## 5. Input and Output Signals

| Signal | Description |
|---|---|
| clk | Clock input |
| reset | Active-high reset |
| data_in | Serial password input |
| check | Enables password checking |
| unlock | Correct password indication |
| error | Incorrect password indication |

## 6. Simulation Results

| Password | Unlock | Error |
|---|---|---|
| 1011 | 1 | 0 |
| 1100 | 0 | 1 |

Simulation was performed using Icarus Verilog
in EDA Playground.

## 7. Project Files
- design.sv - Main Verilog design
- testbench.sv - Testbench for verification

## 8. Future Improvements
- Add password change functionality.
- Add an enable signal for the shift register.
- Implement a lockout mechanism after incorrect attempts.
- Add a display interface.

## 9. Author
EEE Student | Digital Design and Verilog HDL
