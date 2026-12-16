# Assignment 1 - Numeric Data Inspector

## A. Project Overview

This project is a small x86-64 assembly program written in NASM. It shows how values of different sizes are stored in memory, moved into registers, and used in arithmetic operations.

The program loads the declared values, saves copies in other memory locations, and calculates addition, subtraction, multiplication, division, and one signed result.

## B. Environment and Program Structure

- IDE: SASM
- Assembler: NASM
- Architecture: x86-64
- Syntax: Intel

The source file is `src/numeric_inspector.asm`.

The program has three main sections:

- `.data` stores initialized variables and the constant.
- `.bss` reserves memory for values and calculation results.
- `.text` contains the instructions that the processor executes.

`global main` makes the entry point visible to the linker, and `main:` marks the start of the program. The program finishes with `ret`.

Registers are small storage locations inside the CPU. Memory stores variables and results. The program uses registers for calculations and transfers values between registers and memory.

## C. Data Representation

### Data sizes

| Variable | Directive | Size |
|---|---:|---:|
| `byte_value` | `db` | 1 byte |
| `word_value` | `dw` | 2 bytes |
| `dword_value` | `dd` | 4 bytes |
| `qword_value` | `dq` | 8 bytes |
| `first_number` | `dq` | 8 bytes |
| `second_number` | `dq` | 8 bytes |
| `signed_number` | `dq` | 8 bytes |

`db`, `dw`, `dd`, and `dq` reserve 1, 2, 4, and 8 bytes. A variable has a memory location whose value can be changed. `MULTIPLIER equ 3` is a constant: NASM replaces its name with the value 3 during assembly, and it does not reserve memory.

### Number systems

Binary uses base 2 and contains only 0 and 1. Decimal uses base 10, and hexadecimal uses base 16 (digits 0-9 and A-F).

Decimal 42 is:
- Binary: `00101010`
- Hexadecimal: `0x2A`

A byte contains 8 bits, a word contains 16 bits, a doubleword contains 32 bits, and a quadword contains 64 bits.

### Signed and unsigned integers

An unsigned integer represents zero and positive values. A signed integer can represent negative and positive values. In x86-64, negative integers are commonly stored using two's complement. To get the two's complement, invert the bits and add 1.

For example, `signed_number` is -37. Its 64-bit two's-complement representation is `0xFFFFFFFFFFFFFFDB`.

### Little-endian

x86-64 stores the least significant byte at the lowest memory address. For `qword_value = 0x1122334455667788`, the byte order in memory (from the lowest address to the highest) is:

`88 77 66 55 44 33 22 11`
x86-64 uses little-endian byte ordering because it follows the original x86 architecture. This also maintains compatibility with earlier x86 processors. The least significant byte is stored at the lowest memory address.

### Answers to the data representation questions

1. Binary is base 2, decimal is base 10, and hexadecimal is base 16.
2. 42 in binary is `00101010`; in hexadecimal it is `0x2A`.
3. Byte = 8 bits, word = 16 bits, doubleword = 32 bits, quadword = 64 bits.
4. Unsigned values are non-negative. Signed values can also represent negative numbers.
5. Two's complement is made by inverting all bits of the positive value and adding 1.
6. Little-endian stores the lowest byte first. For `qword_value`, memory contains `88 77 66 55 44 33 22 11`.
7. A register is storage inside the CPU and is used directly by instructions. A memory location stores program data outside the registers.
8. `MOVZX` copies a smaller value into a larger register and fills the new upper bits with zeros.
9. `MOV` copies a value without extending it. `MOVZX` copies a smaller unsigned value and zero-extends it.
10. The instruction pointer indicates the next instruction to execute. General-purpose registers hold data and addresses used by instructions.

## D. Implementation and Results

### Data transfer

`MOVZX` is used for the byte and word values because they are smaller than 64 bits. The dword value is loaded into `EAX`; writing to `EAX` clears the upper 32 bits of `RAX` in x86-64. The qword and number variables are loaded directly into 64-bit registers.

The loaded values are then copied into separate locations in `.bss`. This makes it possible to inspect the original and copied values in the debugger.

### Arithmetic

The program uses:
- `ADD` for addition: 125 + 8 = 133
- `SUB` for subtraction: 125 - 8 = 117
- `IMUL` for multiplication: 125 × 8 = 1000
- `DIV` for unsigned division: 125 / 8 = 15, remainder 5
- `ADD` for signed addition: -37 + 8 = -29

Before `DIV`, `RDX` is cleared and the dividend is placed in `RAX`. After division, `RAX` contains the quotient and `RDX` contains the remainder.

### Results

| Operation | Expected result | Result stored in memory |
|---|---:|---:|
| Addition | 133 | 133 |
| Subtraction | 117 | 117 |
| Multiplication | 1000 | 1000 |
| Division quotient | 15 | 15 |
| Division remainder | 5 | 5 |
| Signed addition | -29 | -29 |

The signed result is stored as a 64-bit two's-complement value: `0xFFFFFFFFFFFFFFE3`.

### Screenshots

The following screenshots were captured during program verification in SASM. They demonstrate the program structure, register operations, memory transfers, and arithmetic results.

All screenshots are stored in the `docs/screenshots/` directory.

**1. Program Structure**

![Program Structure](docs/screenshots/01_program_structure.png)

**2. Register Operations**

![Register Operations](docs/screenshots/02_register_operations.png)

**3. Memory Transfer**

![Memory Transfer](docs/screenshots/03_memory_transfer.png)

**4. Arithmetic Operations**

![Arithmetic Operations](docs/screenshots/04_arithmetic_operations.png)

**5. Division Operation**

![Division Operation](docs/screenshots/05_division_operation.png)

**6. Signed Arithmetic**

![Signed Arithmetic](docs/screenshots/06_signed_arithmetic.png)

## E. Instructions to Assemble and Run

1. Open SASM.
2. Select NASM and x86-64 mode.
3. Open `src/numeric_inspector.asm`.
4. Build the program.
5. Run it, then use the debugger or memory/register inspection window to check the values listed above.

The program does not need keyboard input or formatted console output. The results are checked in registers and memory.

## F. Reflection

While doing this assignment, I learned how NASM declares data with different sizes and how values move between memory and registers. I also practiced using arithmetic instructions and saw how division stores the quotient and remainder in different registers. The debugger is useful because the program does not print the results.

Assembly is different from a high-level language because I have to choose registers, data sizes, and instructions myself. One thing that needed attention was preparing `RDX:RAX` before division and understanding how negative numbers are stored. After checking the values in memory, it became easier to understand how the instructions work.
