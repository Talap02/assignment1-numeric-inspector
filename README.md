# assignment1-numeric-inspector

# Assignment 1: Assembly Basics, Data Representation, and NASM Syntax

## A. Project Overview
This project implements the **Numeric Data Inspector** (`numeric_inspector.asm`), an x86-64 assembly program written in NASM (Intel syntax) using the SASM IDE. The assignment explores low-level computer architecture fundamentals, including how integers of varying bit-widths are stored in memory, how data moves between CPU registers and RAM, and how signed and unsigned integer arithmetic operates at the hardware level.

The program declares initialized variables of different sizes (`byte`, `word`, `doubleword`, `quadword`) alongside a compile-time constant, transfers these values into 64-bit general-purpose registers using standard and zero-extending instructions, copies them into uninitialized memory buffers in `.bss`, and performs fundamental arithmetic operations (`ADD`, `SUB`, `IMUL`, `DIV`, and signed addition). Program correctness is verified directly via register and memory inspection in the SASM debugger rather than console I/O.

---

## B. Environment and Program Structure

### Development Environment
* **IDE:** SASM (SimpleASM)
* **Assembler:** NASM (Netwide Assembler)
* **Architecture:** x86-64 (64-bit execution mode)
* **Syntax:** Intel syntax

### NASM Program Sections
1. **`section .data`:** Stores initialized global variables and constants whose values are known at compile time. In this program, it holds `byte_value`, `word_value`, `dword_value`, `qword_value`, `first_number`, `second_number`, `signed_number`, and the symbolic constant `MULTIPLIER`.
2. **`section .bss` (Block Started by Symbol):** Reserves memory space for uninitialized variables that are populated during runtime. Using `.bss` keeps the compiled executable file small because the binary only records the required size rather than storing zero-filled bytes. Here, `resq 1` reserves 8-byte (quadword) slots for copied values and arithmetic outputs.
3. **`section .text`:** Contains the executable machine instructions of the program.

### Program Entry Point
The entry point is defined using `global main` followed by the `main:` label. The `global` directive exposes the `main` symbol to the linker so the C runtime environment used by SASM knows where program execution begins. Execution concludes cleanly by setting `rax` to `0` (`xor rax, rax`) and returning control via `ret`.

### Role of Registers and Memory
* **CPU Registers:** High-speed storage locations built directly into the processor core (`RAX`, `RBX`, `RCX`, `RDX`, `RSI`, `RDI`, etc.). Arithmetic and logic operations require at least one operand to reside in a register, and x86-64 does not allow direct memory-to-memory data transfers in a single `MOV` instruction.
* **Memory (RAM):** Larger, addressable storage outside the CPU core where program variables reside. Values must be loaded from memory into registers before processing and written back to memory afterward.

---

## C. Data Representation & Analysis

### Declared Data Types, Sizes, and Directives
In NASM, data definition directives allocate specific byte widths in `.data`:
* **`db` (Define Byte):** Allocates **1 byte (8 bits)** is used for `byte_value` (`0x2A`).
* **`dw` (Define Word):** Allocates **2 bytes (16 bits)** is used for `word_value` (`0x1234`).
* **`dd` (Define Doubleword):** Allocates **4 bytes (32 bits)** is used for `dword_value` (`0x12345678`).
* **`dq` (Define Quadword):** Allocates **8 bytes (64 bits)** is used for `qword_value` (`0x1122334455667788`), `first_number` (`125`), `second_number` (`8`), and `signed_number` (`-37`).

**Variables vs. Constants in NASM:** A variable (declared with `db`, `dw`, `dd`, `dq`, or `resq`) represents a memory address whose contents can be read and modified during execution. A constant (defined with `equ`, such as `MULTIPLIER equ 3`) is a compile-time text/numeric substitution handled by the assembler; it occupies no runtime memory and cannot be altered while the program runs.

### Little-Endian Representation of `qword_value`
The x86-64 architecture uses **little-endian** byte ordering, meaning the least significant byte (LSB) is stored at the lowest memory address, and the most significant byte (MSB) is stored at the highest memory address.

For `qword_value dq 0x1122334455667788`, the 8 bytes are stored sequentially in memory from lowest address (`Base + 0`) to highest address (`Base + 7`) as follows:

| Memory Offset | `Base + 0` | `Base + 1` | `Base + 2` | `Base + 3` | `Base + 4` | `Base + 5` | `Base + 6` | `Base + 7` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Byte Value (Hex)** | `0x88` (LSB) | `0x77` | `0x66` | `0x55` | `0x44` | `0x33` | `0x22` | `0x11` (MSB) |

### Answers to Theoretical Questions

1. **Difference between binary, decimal, and hexadecimal number systems:**
   * **Decimal (Base-10):** Uses ten digits (`0–9`), where each position represents a power of $10$. It is the standard human counting system.
   * **Binary (Base-2):** Uses two digits (`0` and `1`), where each bit represents a power of $2$. Digital computers operate natively in binary because hardware transistors represent two stable voltage states (off/on).
   * **Hexadecimal (Base-16):** Uses sixteen symbols (`0–9` and `A–F`), where each digit represents a power of $16$. Because $16 = 2^4$, one hexadecimal digit maps cleanly to exactly 4 bits (a nibble), making it a compact, human-readable shorthand for binary addresses and machine data.

2. **Convert `42` from decimal to binary and hexadecimal:**
   * **Decimal:** $42_{10}$
   * **Binary:** $32 + 8 + 2 = 2^5 + 2^3 + 2^1 = \mathbf{00101010_2}$ (8-bit representation)
   * **Hexadecimal:** $42 \div 16 = 2$ remainder $10\text{ (A)} \rightarrow \mathbf{0x2A}$

3. **Bits contained in a byte, word, doubleword, and quadword:**
   * **Byte:** 8 bits (1 byte)
   * **Word:** 16 bits (2 bytes)
   * **Doubleword (dword):** 32 bits (4 bytes)
   * **Quadword (qword):** 64 bits (8 bytes)

4. **Difference between signed and unsigned integers:**
   * **Unsigned integers** represent only non-negative numbers ($0$ to $2^n - 1$ for $n$ bits). All bits contribute to the magnitude of the number.
   * **Signed integers** can represent both positive and negative numbers ($-2^{n-1}$ to $2^{n-1} - 1$). The most significant bit (MSB) acts as the sign bit (`0` for non-negative, `1` for negative).

5. **How a negative integer is represented using two's complement:**
   To encode a negative integer in two's complement, take the binary representation of its positive magnitude, **invert all bits** (one's complement: `0` becomes `1`, `1` becomes `0`), and **add 1** to the least significant bit. For example, for `-37` in 8 bits: $+37 = 00100101_2 \rightarrow \text{invert} = 11011010_2 \rightarrow +1 = 11011011_2$ (`0xDB`, or `0xFFFFFFFFFFFFFFDB` in 64 bits).

6. **Why x86-64 uses little-endian byte ordering:**
   Little-endian ordering was inherited from early Intel processors (such as the 8086) for hardware efficiency and backward compatibility. It allows a processor to read the least significant bytes first when performing multi-byte arithmetic (which propagates carries from right to left) and permits casting a larger integer pointer to a smaller type (e.g., reading a 64-bit `qword` address as a 32-bit `dword` or 8-bit `byte`) without shifting the memory address offset. *(See the table above for the `qword_value` byte layout.)*

7. **Difference between a CPU register and a memory location:**
   A **CPU register** is an internal, ultra-fast storage cell located directly on the processor die, accessed by symbolic names (`RAX`, `RBX`, etc.) in a single clock cycle, with a strictly limited count. A **memory location** resides in external system RAM, is accessed via numerical virtual addresses, has vastly greater capacity (gigabytes), and requires significantly more clock cycles to read or write due to bus latency.

8. **What happens when a value is loaded into a 64-bit register using `MOVZX`:**
   `MOVZX` (Move with Zero-Extend) copies a smaller source operand (8-bit or 16-bit) into the lower bits of a larger destination register (such as a 64-bit register) and fills all remaining upper bits with `0`s. This preserves the exact numeric value of an unsigned integer while eliminating any residual data ("garbage") previously stored in the upper bits of the register.

9. **Difference between `MOV` and `MOVZX`:**
   * **`MOV`** copies data between operands of **identical bit sizes** (e.g., 64-bit to 64-bit, or 8-bit to 8-bit). If you move an 8-bit value into `AL` using `MOV`, the upper 56 bits of `RAX` remain unchanged.
   * **`MOVZX`** moves data from a **smaller** source operand into a **larger** destination register while zeroing out all upper bits of the destination.

10. **Role of the instruction pointer and general-purpose registers in program execution:**
    * **Instruction Pointer (`RIP`):** Holds the memory address of the **next** machine instruction to be fetched and executed. After each instruction is fetched, `RIP` automatically increments (or updates during jumps/calls) to drive the sequential fetch-decode-execute cycle.
    * **General-Purpose Registers (`RAX`, `RBX`, `RCX`, `RDX`, `RSI`, `RDI`, `R8–R15`):** Serve as temporary scratchpads for holding operands, intermediate arithmetic results, counters, and memory pointers during instruction execution.

---

## D. Implementation and Results

### Data Transfer & Arithmetic Instructions
* **Data Transfer:** `MOVZX` was used to safely widen `byte_value` (`db`) and `word_value` (`dw`) into 64-bit registers (`RAX` and `RBX`). For `dword_value` (`dd`), `MOV ecx, dword [dword_value]` was used because writing to a 32-bit register in x86-64 automatically zero-extends into the full 64-bit `RCX` register. Standard `MOV` instructions transferred 64-bit `qword` values between registers and `.bss` memory variables.
* **Arithmetic Operations:**
  * `ADD` and `SUB` computed the sum (`133`) and difference (`117`) of `first_number` (`125`) and `second_number` (`8`).
  * `IMUL` computed the product (`1000`).
  * `DIV` performed unsigned 64-bit division (`RDX:RAX / RCX`). Before executing `DIV`, `RDX` was explicitly cleared (`xor rdx, rdx`) to prevent overflow or incorrect dividend formation; the quotient (`15`) was stored from `RAX` and the remainder (`5`) from `RDX`.
  * Signed addition loaded `signed_number` (`-37`) into `RAX` and added `second_number` (`8`), yielding `-29` (`0xFFFFFFFFFFFFFFE3` in two's complement).

### Verification Results Table

| Operation / Variable | Operand(s) | Instruction | Expected Result | Actual Result (SASM) | Status |
| :--- | :--- | :--- | :---: | :---: | :---: |
| `saved_byte` | `0x2A` (42) | `MOVZX` / `MOV` | `42` (`0x2A`) | `42` (`0x2A`) | Pass |
| `saved_word` | `0x1234` (4660) | `MOVZX` / `MOV` | `4660` (`0x1234`) | `4660` (`0x1234`) | Pass |
| `saved_dword` | `0x12345678` | `MOV` | `305419896` (`0x12345678`) | `305419896` (`0x12345678`) | Pass |
| `saved_qword` | `0x1122334455667788` | `MOV` | `0x1122334455667788` | `0x1122334455667788` | Pass |
| `res_add` (Addition) | `125 + 8` | `ADD` | `133` | `133` | Pass |
| `res_sub` (Subtraction) | `125 - 8` | `SUB` | `117` | `117` | Pass |
| `res_mul` (Multiplication) | `125 * 8` | `IMUL` | `1000` | `1000` | Pass |
| `res_div_quot` (Quotient) | `125 / 8` | `DIV` | `15` | `15` | Pass |
| `res_div_rem` (Remainder) | `125 % 8` | `DIV` | `5` | `5` | Pass |
| `res_signed_add` (Signed) | `-37 + 8` | `ADD` | `-29` | `-29` (`0x...ffe3`) | Pass |

### Debugger Screenshots

1. **Register Inspection After Data Transfer (Part B, Task 1):**
   ![Register values after loading variables](https://github.com/Talap02/assignment1-numeric-inspector/blob/main/src/docs/screenshots/01_registers_load.png)

2. **Memory Inspection of Saved Variables in `.bss` (Part B, Task 2):**
   ![Saved variables in BSS memory]([docs/screenshots/02_memory_saved.png](https://github.com/Talap02/assignment1-numeric-inspector/blob/main/src/docs/screenshots/02_memory_saved.png))

3. **Arithmetic Results & Final Register State (Part C & D):**
   ![Arithmetic results in memory and final registers]([docs/screenshots/03_arithmetic_results.png](https://github.com/Talap02/assignment1-numeric-inspector/blob/main/src/docs/screenshots/03_arithmetic_results.png))

---

## E. Instructions to Assemble and Run

1. **Launch SASM:** Open the SASM IDE on your workstation.
2. **Configure Environment:**
   * Navigate to **Settings $\rightarrow$ Settings** (tab **Build**).
   * Set **Mode** to **x64** and **Assembler** to **NASM**, then click **OK**.
3. **Open Source File:**
   * Go to **File $\rightarrow$ Open** and select `src/numeric_inspector.asm`.
4. **Build and Debug:**
   * Press **`F9`** (or **Build $\rightarrow$ Build**) to assemble and link the program without running.
   * To inspect values, place a breakpoint on the `xor rax, rax` instruction under the `done:` label (click the left margin next to the line number) and press **`F5`** (**Debug $\rightarrow$ Debug**).
   * Open **Debug $\rightarrow$ Show registers** and **Debug $\rightarrow$ Show memory** to view register states and `.bss` variable values.

---

F. Reflection

Completing this assignment provided practical insight into how high-level abstractions like typed variables and arithmetic expressions translate directly into hardware operations. Working in NASM demonstrated that the CPU does not inherently enforce variable types; instead, I must explicitly manage bit widths, choose between zero-extending and standard transfers, and respect strict architectural conventions.

One of the key challenges during implementation was tracking how registers get overwritten across consecutive arithmetic blocks and configuring the SASM debugger's memory watch window to display 64-bit signed and unsigned integers in readable decimal formats. Unlike high-level languages that automatically allocate registers, manage stack frames, and handle type conversions behind the scenes, assembly programming requires deliberate planning of every data movement between RAM and CPU registers, reinforcing a much clearer understanding of memory layout and processor execution.

---

Acknowledgment

Parts of this documentation (`README.md`), including structural formatting and draft explanations for the theoretical analysis questions, were refined with the assistance of an AI tool. All assembly source code (`src/numeric_inspector.asm`) was verified, assembled, debugged, and tested directly in the SASM IDE manually with AI assistant tool turned off, but source codes were tested and checked by AI tools for any mistakes.
