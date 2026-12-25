// -----------------------------------------------------------------------------
// A3 Build Challenge: village water-tank level indicator.
// -----------------------------------------------------------------------------
module tank_level
  import tank_pkg::*;
(
  input  logic [3:0]  level,
  input  logic        sensor_ok,
  output tank_state_e state,
  output logic [3:0]  led,
  output logic        pump_on,
  output logic        fault
);

  always_comb begin
    // Default outputs
    state   = EMPTY;
    led     = 4'b0001;
    pump_on = 1'b0;
    fault   = 1'b0;

    if (!sensor_ok) begin
      fault   = 1'b1;
      state   = EMPTY;
      led     = 4'b1010;
      pump_on = 1'b0;
    end
    else begin
      if (level <= 2) begin
        state   = EMPTY;
        led     = 4'b0001;
        pump_on = 1'b1;
      end
      else if (level <= 6) begin
        state = LOW;
        led   = 4'b0011;
      end
      else if (level <= 11) begin
        state = HALF;
        led   = 4'b0111;
      end
      else begin
        state = FULL;
        led   = 4'b1111;
      end
    end
  end

endmodule
