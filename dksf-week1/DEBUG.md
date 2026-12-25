# Debug log - Week 1

## Bug 1: Adder carry-out calculation
Date: 2026-12-25    Block: adder    Found by: self-check

Symptom: The adder checker failed 374 out of 1518 checks. The carry-out was incorrect for some input combinations.

Hypothesis: The temporary result width might be too small to store the carry bit.

Root cause: The intermediate signal `full` was only W bits wide. The carry-out was incorrectly taken from the most significant sum bit.

Fix: Changed `full` to W+1 bits, extended both operands with a leading zero, assigned the lower W bits to sum, and assigned bit W to cout.

Proof: Adder checker passed 1518/1518 checks with seeds 1, 42, and 123.

Lesson: Always use an extra bit when calculating carry-out in an adder.

## Bug 2: Comparator outputs always zero
Date: 2026-12-25    Block: comparator    Found by: self-check

Symptom: The comparator checker failed all 512 checks because lt, eq, and gt were always zero.

Hypothesis: The comparison logic was missing from the RTL implementation.

Root cause: The three outputs were tied to constant zero instead of comparing inputs a and b.

Fix: Implemented signed and unsigned comparison using always_comb and the appropriate comparison operators.

Proof: Comparator checker passed 512/512 checks with seeds 1, 42, and 123.

Lesson: A comparator must handle both signed and unsigned comparisons correctly.
