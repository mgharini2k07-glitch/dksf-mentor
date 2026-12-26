# Week 2 reflection

1. The bug that took longest, and what finally showed you the cause: The ALU bug took the longest because signed and unsigned operations were confusing. Comparing the RV32I rules with the test results helped me identify the mistakes.

2. Where the contract stopped an argument or a guess: The RV32I specification and rv32i_pkg defined the exact operation codes and immediate formats. They helped me avoid guessing bit positions and operation behaviour.

3. One instruction traced from its 32 bits to the ALU result: I traced the ADDI instruction. Its immediate value was extracted from instruction bits [31:20], added to the source register value, and stored in the destination register.

4. One thing I would do differently next week: Next week, I would read the complete specification first, understand the expected behaviour, and test each module with simple examples before running full checks.

5. Hours spent: live 3.5  lab 5  reading 2
