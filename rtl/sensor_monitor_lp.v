// ============================================================================
// Programmable Low-Power Sensor Monitoring Chip (sensor_monitor_lp)
// ============================================================================
// Features:
//   - Independently programmable high and low thresholds (high_thresh, low_thresh)
//   - Synchronous sensor sampling and window-limit comparison
//   - Separate high_alert (sensor > high_thresh) and low_alert (sensor < low_thresh)
//   - Low-power techniques:
//       1) Clock-enable register gating: threshold & sensor registers update only
//          when enabled and needed (input-change detection on sensor_reg)
//       2) Operand isolation: comparator inputs are forced to 0 when monitoring
//          is disabled (en=0) or during threshold programming (load_high/load_low)
// ============================================================================
module sensor_monitor_lp #(
    parameter WIDTH = 8
)(
    input  wire             clk,
    input  wire             rst_n,
    input  wire             en,
    input  wire             load_high,
    input  wire             load_low,
    input  wire [WIDTH-1:0] data_in,
    output reg              high_alert,
    output reg              low_alert
);
    // Programmable threshold registers and input-gated sensor register.
    // high_thresh is stored inverted (high_thresh_n) so async reset maps to
    // DFCL11 (clear-FF) with default high_thresh = 8'hFF, avoiding DFPR11.
    reg  [WIDTH-1:0] high_thresh_n;
    reg  [WIDTH-1:0] low_thresh;
    reg  [WIDTH-1:0] sensor_reg;
    wire [WIDTH-1:0] high_thresh = ~high_thresh_n;

    // Active monitoring only when enabled and not programming thresholds
    wire monitor_active = en && !load_high && !load_low;

    // Operand isolation: block switching inside comparators when idle/programming
    wire [WIDTH-1:0] cmp_sensor = monitor_active ? sensor_reg  : {WIDTH{1'b0}};
    wire [WIDTH-1:0] cmp_high   = monitor_active ? high_thresh : {WIDTH{1'b0}};
    wire [WIDTH-1:0] cmp_low    = monitor_active ? low_thresh  : {WIDTH{1'b0}};

    wire over_high = monitor_active && (cmp_sensor > cmp_high);
    wire under_low = monitor_active && (cmp_sensor < cmp_low);

    // Threshold programming registers (independent write enables)
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            high_thresh_n <= {WIDTH{1'b0}}; // ~0 = 255 default max
            low_thresh    <= {WIDTH{1'b0}}; //   0 default min
        end else begin
            if (load_high)
                high_thresh_n <= ~data_in;
            if (load_low)
                low_thresh    <= data_in;
        end
    end

    // Low-power sensor sampling & alert generation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sensor_reg <= {WIDTH{1'b0}};
            high_alert <= 1'b0;
            low_alert  <= 1'b0;
        end else if (!en) begin
            // Low-power sleep/idle mode: hold sensor_reg, deassert alerts
            high_alert <= 1'b0;
            low_alert  <= 1'b0;
        end else if (monitor_active) begin
            // Update sensor_reg only when incoming reading changes
            if (data_in != sensor_reg)
                sensor_reg <= data_in;
            high_alert <= over_high;
            low_alert  <= under_low;
        end
    end
endmodule
