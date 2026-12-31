# Number System Conversion Using Verilog HDL

## 1. Project overview
This minor project implements an integer number-system conversion and arithmetic unit using Verilog HDL. It demonstrates how a digital system can convert an unsigned integer into base 2, base 8, base 10 or base 16 and perform basic arithmetic operations.

## 2. Objectives
- Understand number-system representation.
- Implement repeated-division base conversion in Verilog.
- Design combinational arithmetic circuits.
- Verify the design using a Verilog testbench and simulation.

## 3. Supported features
### Conversion
The converter accepts an unsigned 32-bit value and a target base:
- `2` = binary
- `8` = octal
- `10` = decimal
- `16` = hexadecimal

The output is a packed sequence of 4-bit digit values. The least-significant digit is in `converted_digits[3:0]`, the next digit is in `[7:4]`, and so on. `digit_count` tells how many digits are valid. For hexadecimal, digit values 10 to 15 represent A to F.

### Arithmetic
The arithmetic block accepts two unsigned binary integer operands:
- `00` = addition
- `01` = subtraction
- `10` = multiplication
- `11` = integer division

The `valid` output becomes 0 for an unsupported base, subtraction underflow, or division by zero.

## 4. Project structure
```text
number_system_conversion_verilog/
├── src/
│   ├── base_converter.v
│   ├── base_arithmetic.v
│   └── number_system_top.v
├── tb/
│   └── tb_number_system_top.v
└── README.md
```

## 5. Conversion algorithm
Repeated division is used:
1. Divide the input value by the selected base.
2. Store the remainder as the next digit.
3. Replace the input value with the quotient.
4. Repeat until the quotient becomes zero.

The remainders are generated from least-significant digit to most-significant digit.

## 6. Example conversions
- Decimal 25 = Binary 11001
- Decimal 83 = Octal 123
- Decimal 255 = Hexadecimal FF

## 7. Simulation using Icarus Verilog
Install Icarus Verilog, open a terminal in the project directory, and run:

```bash
iverilog -g2012 -o sim.out src/base_converter.v src/base_arithmetic.v src/number_system_top.v tb/tb_number_system_top.v
vvp sim.out
```

You can also open the source and testbench in ModelSim or QuestaSim and run the testbench.

## 8. Limitations
- This version converts unsigned integer values only; fractional values such as `(231.3)4` are not implemented.
- The input to the converter is the numeric value in binary form, not a string of digits in an arbitrary source base.
- The arithmetic block operates on unsigned binary integers. It does not directly perform arithmetic on digit strings in a selectable base.
- The design uses a 32-bit result and is intended as an educational project.

## 9. Future improvements
- Add fractional/fixed-point conversion.
- Add conversion from an arbitrary input base to decimal.
- Add a seven-segment display interface.
- Add FPGA board switches and display outputs.
- Add a UART or keypad interface for user input.

## 10. Suggested GitHub description
A Verilog HDL minor project implementing integer number-system conversion between binary, octal, decimal and hexadecimal, along with a basic arithmetic unit and simulation testbench.
