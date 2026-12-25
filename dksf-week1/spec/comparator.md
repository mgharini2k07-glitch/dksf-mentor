# Comparator Specification

## Purpose
The comparator module compares two W-bit binary numbers and indicates whether the first number is less than, equal to, or greater than the second number.

## Ports
- `a`: First W-bit input number.
- `b`: Second W-bit input number.
- `is_signed`: Selects signed or unsigned comparison.
- `lt`: Output is 1 when `a` is less than `b`.
- `eq`: Output is 1 when `a` is equal to `b`.
- `gt`: Output is 1 when `a` is greater than `b`.
- `W`: Parameter defining the input width. Default value is 4.

## Behaviour
R1. When `is_signed = 0`, the comparator shall compare `a` and `b` as unsigned binary numbers.

R2. When `is_signed = 1`, the comparator shall compare `a` and `b` as signed two's-complement numbers.

R3. The output `lt` shall be 1 when `a` is less than `b`.

R4. The output `eq` shall be 1 when `a` is equal to `b`.

R5. The output `gt` shall be 1 when `a` is greater than `b`.

R6. Exactly one of `lt`, `eq`, and `gt` shall be 1 for every valid input combination.

## Corner cases
- When `a` equals `b`, only `eq` shall be 1.
- When `a` is less than `b`, only `lt` shall be 1.
- When `a` is greater than `b`, only `gt` shall be 1.
- Signed comparison shall correctly handle negative and positive values.
- Unsigned comparison shall correctly handle values with the most significant bit set.
- The module shall support the default width and other supported values of W.
