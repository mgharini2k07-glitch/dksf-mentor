# Tank Level Controller Specification

## Purpose
The tank level controller monitors the water level in a village water tank. It displays the tank level using LEDs and controls the water pump.

## Ports
- `level`: 4-bit input representing the water level (0–15).
- `sensor_ok`: 1-bit input indicating whether the water-level sensor is working.
- `state`: Output indicating EMPTY, LOW, HALF, or FULL.
- `led`: 4-bit LED indicator output.
- `pump_on`: Output controlling the water pump.
- `fault`: Output indicating sensor failure.

## Behaviour
R1. When `sensor_ok = 1` and `level` is between 0 and 2, the state shall be EMPTY and the LED output shall be `0001`.

R2. When `sensor_ok = 1` and `level` is between 3 and 6, the state shall be LOW and the LED output shall be `0011`.

R3. When `sensor_ok = 1` and `level` is between 7 and 11, the state shall be HALF and the LED output shall be `0111`.

R4. When `sensor_ok = 1` and `level` is between 12 and 15, the state shall be FULL and the LED output shall be `1111`.

R5. The pump shall turn ON only when the sensor is working and the tank level is between 0 and 2.

R6. When the sensor is working, the fault output shall be 0.

R7. When `sensor_ok = 0`, the fault output shall be 1, the pump shall be OFF, the LED output shall be `1010`, and the state shall be EMPTY.

## Corner cases
- The controller shall handle all 16 possible water-level values.
- Level 2 shall indicate EMPTY, while level 3 shall indicate LOW.
- Level 6 shall indicate LOW, while level 7 shall indicate HALF.
- Level 11 shall indicate HALF, while level 12 shall indicate FULL.
- Level 0 shall turn the pump ON when the sensor is working.
- Level 15 shall indicate FULL and keep the pump OFF.
- Sensor failure shall override normal level indication and keep the pump OFF.
