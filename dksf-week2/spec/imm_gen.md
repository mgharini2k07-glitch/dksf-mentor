# Block: RV32I Immediate Generator
Purpose: Extracts and sign-extends immediate values from 32-bit RISC-V instructions.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| insn_i | in | 32 | Complete 32-bit RISC-V instruction |
| imm_type_i | in | 3 | Selects the immediate format using imm_type_e |
| imm_o | out | 32 | Generated 32-bit immediate value |

## Behaviour
R1. IMM_I shall extract instruction bits [31:20] and sign-extend the 12-bit value to 32 bits.
R2. IMM_S shall combine instruction bits [31:25] and [11:7], then sign-extend the 12-bit value.
R3. IMM_B shall rearrange instruction bits to form the branch immediate: {insn_i[31], insn_i[7], insn_i[30:25], insn_i[11:8], 1'b0}, then sign-extend it to 32 bits.
R4. IMM_U shall place instruction bits [31:12] in output bits [31:12] and fill bits [11:0] with zeros.
R5. IMM_J shall rearrange instruction bits to form the jump immediate: {insn_i[31], insn_i[19:12], insn_i[20], insn_i[30:21], 1'b0}, then sign-extend it to 32 bits.
R6. An unsupported immediate format shall produce zero.
R7. The output shall update combinationally whenever the instruction or format changes.

## Corner cases
- Negative I-type and S-type immediate values.
- Positive and negative branch offsets.
- Positive and negative jump offsets.
- Zero immediate values.
- Minimum and maximum representable signed offsets.
- The lowest bit of B-type and J-type immediates must always be zero.

## Assumptions
- The instruction input is 32 bits wide.
- The immediate format selector follows imm_type_e from rv32i_pkg.
- The instruction opcode is decoded by another block.
- All generated immediates are 32-bit values.

## How it is tested
- R1: Check I-type extraction and sign extension.
- R2: Check S-type bit rearrangement and sign extension.
- R3: Check B-type offsets, including negative offsets.
- R4: Check U-type extraction and zero filling.
- R5: Check J-type offsets, including negative offsets.
- R6: Check the default output for unsupported format encodings.
- R7: Run Verilator lint and the immediate generator self-check.
