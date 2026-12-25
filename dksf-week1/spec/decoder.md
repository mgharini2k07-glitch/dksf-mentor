# Decoder Specification

## Purpose
The decoder module converts a 3-bit binary input into an 8-bit one-hot output when enabled.

## Ports
- `en`: 1-bit enable input.
- `a`: 3-bit address input.
- `y`: 8-bit output.

## Behaviour
R1. When `en = 1`, the decoder shall set output bit `y[a]` to 1.

R2. When `en = 1`, all other output bits shall be 0.

R3. When `en = 0`, the entire output `y` shall be 0.

R4. The decoder shall support all eight possible 3-bit address values.

## Corner cases
- When `en = 0`, the output shall remain zero for every address.
- When `en = 1` and `a = 3'b000`, the output shall be `8'b00000001`.
- When `en = 1` and `a = 3'b111`, the output shall be `8'b10000000`.
- Exactly one output bit shall be high whenever the decoder is enabled.
