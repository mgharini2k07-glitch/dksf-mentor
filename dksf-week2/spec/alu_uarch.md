# Microarchitecture: RV32I ALU
Purpose: Performs the arithmetic, logical, comparison and shift operations required by the RV32I processor execution unit.

## Sub-blocks
| Sub-block | Operations it serves | Inputs | Output |
|---|---|---|---|
| Arithmetic unit | ADD, SUB | a_i, b_i | Arithmetic result |
| Left shifter | SLL | a_i, b_i[4:0] | Shifted result |
| Comparator | SLT, SLTU | a_i, b_i | Comparison result |
| Logic unit | XOR, OR, AND | a_i, b_i | Logical result |
| Right shifter | SRL, SRA | a_i, b_i[4:0] | Shifted result |
| Result selector | All operations | op_i and operation results | res_o |

## Datapath
The two 32-bit operands a_i and b_i are provided to the required operation logic. The operation selector op_i determines which operation is performed. The arithmetic unit handles addition and subtraction, the comparator handles signed and unsigned comparisons, the logic unit performs bitwise operations, and the shifters perform left and right shifts. The result selector sends the selected operation's result to res_o.

Datapath flow:

a_i, b_i
    |
    v
Operation logic (arithmetic / comparator / logic / shifters)
    |
    v
Result selection using op_i
    |
    v
res_o

## Decisions
- A combinational design is used instead of a clocked design because the ALU must produce results without storing state.
- The shift amount uses only b_i[4:0] because RV32I shift operations use a 5-bit shift amount.
- Signed comparison and arithmetic right shift use signed interpretation of operands to preserve correct sign behaviour.
- A default result of zero is selected for unsupported operation encodings to avoid unintended values.

## Review questions
- Can the arithmetic operations share hardware to reduce area?
- Is the result selection logic efficient for timing and area?
- Are signed and unsigned comparisons handled correctly for all 32-bit operand values?
