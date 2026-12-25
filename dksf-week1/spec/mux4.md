# MUX4 Specification

## Purpose
The MUX4 module is a 4-to-1 multiplexer. It selects one of four W-bit input data values based on a 2-bit select signal.

## Ports
- `d0`: First W-bit data input.
- `d1`: Second W-bit data input.
- `d2`: Third W-bit data input.
- `d3`: Fourth W-bit data input.
- `sel`: 2-bit select input.
- `y`: W-bit output.
- `W`: Parameter defining the data width. Default value is 8.

## Behaviour
R1. When `sel = 2'b00`, the output `y` shall equal `d0`.

R2. When `sel = 2'b01`, the output `y` shall equal `d1`.

R3. When `sel = 2'b10`, the output `y` shall equal `d2`.

R4. When `sel = 2'b11`, the output `y` shall equal `d3`.

R5. The output shall always reflect the input selected by `sel`.

## Corner cases
- All four select values shall select the correct input.
- The output shall work correctly when the selected input is zero.
- The output shall work correctly when the selected input contains all ones.
- Changes in the select signal shall select the corresponding input.
- The module shall support the default width and other supported values of W.
