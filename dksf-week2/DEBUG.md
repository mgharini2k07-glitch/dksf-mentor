# Debug log - Week 2

## Bug 1: Incorrect ALU signed operations
Date: 2026-12-26    Block: alu    Found by: Code review and ALU self-check

Symptom: The starter ALU had incorrect implementations for SLT and SRA. SLL and SLTU were also left as TODO operations.

Hypothesis: Before inspecting the code, I had not identified the exact cause. I needed to check the operation implementations against the RV32I specification.

Root cause: SLT used an unsigned comparison instead of a signed comparison. SRA used the logical right-shift operator instead of the arithmetic right-shift operator. SLL and SLTU were not implemented.

Fix: Implemented SLL using left shift, SLTU using unsigned comparison, SLT using signed operands, and SRA using signed arithmetic right shift.

Proof: python dksf_check.py --only alu passed 11000/11000 checks and scored 25/25 with seed 1 and seed 2026. The same checker should detect regressions if these operations are broken again.

Lesson: Signed and unsigned operations are different in RISC-V, so I must select the correct interpretation of operands.

## Bug 2: Incorrect I-type immediate extension
Date: 2026-12-26    Block: imm_gen    Found by: Code review and immediate generator self-check

Symptom: The starter IMM_I implementation used zero extension instead of sign extension. IMM_B and IMM_J were also unfinished.

Hypothesis: Before inspecting the code, I had not identified the exact cause. I needed to compare each immediate format with the RISC-V instruction format.

Root cause: IMM_I filled the upper 20 bits with zeros instead of copying instruction bit 31. The B-type and J-type immediate generation logic was missing.

Fix: Changed IMM_I to sign-extend bit 31 and implemented the required B-type and J-type bit rearrangements with sign extension and a zero lowest bit.

Proof: python dksf_check.py --only imm_gen passed 10030/10030 checks and scored 20/20 with seed 1 and seed 2026. The same checker should detect regressions if the immediate logic is broken again.

Lesson: Immediate formats use different bit positions, and signed immediates must be sign-extended correctly.
