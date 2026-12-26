# Block: RV32I Arithmetic Logic Unit (ALU)
Purpose: Performs arithmetic, comparison, bitwise and shift operations for the RV32I processor.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| a_i | in | 32 | First operand |
| b_i | in | 32 | Second operand |
| op_i | in | 4 | Selects the ALU operation using alu_op_e |
| res_o | out | 32 | Result of the selected operation |

## Behaviour
R1. ALU_ADD shall add a_i and b_i and return the 32-bit result.
R2. ALU_SUB shall subtract b_i from a_i and return the 32-bit result.
R3. ALU_SLL shall shift a_i left by the unsigned shift amount b_i[4:0].
R4. ALU_SLT shall return 1 when signed a_i is less than signed b_i; otherwise return 0.
R5. ALU_SLTU shall return 1 when unsigned a_i is less than unsigned b_i; otherwise return 0.
R6. ALU_XOR shall return the bitwise XOR of a_i and b_i.
R7. ALU_SRL shall logically shift a_i right by b_i[4:0], filling with zeros.
R8. ALU_SRA shall arithmetically shift a_i right by b_i[4:0], preserving the sign bit.
R9. ALU_OR shall return the bitwise OR of a_i and b_i.
R10. ALU_AND shall return the bitwise AND of a_i and b_i.
R11. An unsupported operation encoding shall produce zero.
R12. All operations shall be combinational, with no clock or stored state.

## Corner cases
- Addition and subtraction overflow and underflow.
- Signed comparison with positive and negative operands.
- Unsigned comparison when the most significant bit is set.
- Equal operands in comparison operations.
- Shift amounts of 0 and 31.
- Shift amounts with upper bits of b_i set; only b_i[4:0] shall be used.
- Arithmetic right shift of negative values.

## Assumptions
- Both operands are 32-bit values.
- The operation selector follows alu_op_e from rv32i_pkg.
- Addition and subtraction return the lower 32 bits of the result.
- The ALU is a combinational block.

## How it is tested
- R1-R2: Check addition and subtraction using directed and randomized operands.
- R3: Check left shifts with different shift amounts.
- R4-R5: Check signed and unsigned comparisons.
- R6-R10: Check bitwise and shift operations.
- R11: Check the default result for unsupported operation encodings.
- R12: Run Verilator lint and the ALU self-check.
