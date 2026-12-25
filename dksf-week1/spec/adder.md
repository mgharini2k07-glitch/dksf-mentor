# Adder Specification

## 1. Purpose
The adder module performs binary addition of two W-bit input numbers along with a carry-in bit. It produces a W-bit sum and a carry-out bit.

## Ports
- `a`: First W-bit binary input.
- `b`: Second W-bit binary input.
- `cin`: 1-bit carry-in input.
- `sum`: W-bit addition result.
- `cout`: 1-bit carry-out output.
- `W`: Parameter that defines the input and output width. Default value is 4.

## Behaviour
R1. The adder shall add inputs `a`, `b`, and `cin`.

R2. The lower W bits of the addition result shall be assigned to `sum`.

R3. Any carry generated beyond the W-bit result shall be assigned to `cout`.

R4. The adder shall produce the correct result for every valid combination of inputs.

R5. The adder shall support different widths through the parameter W.

## Corner cases
- When both inputs are zero and carry-in is zero, the sum and carry-out shall be zero.
- When both inputs contain their maximum value, carry-out shall be generated.
- When `cin` is one, it shall be included in the addition.
- Carry shall propagate correctly across all bit positions.
- The module shall work correctly for the default width and other supported widths.
