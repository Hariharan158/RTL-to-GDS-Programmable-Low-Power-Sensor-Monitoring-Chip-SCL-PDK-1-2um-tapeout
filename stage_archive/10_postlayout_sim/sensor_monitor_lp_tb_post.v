`timescale 1ns/1ps

module sensor_monitor_lp_tb;
    localparam WIDTH = 8;

    reg              clk       = 1'b0;
    reg              rst_n     = 1'b0;
    reg              en        = 1'b0;
    reg              load_high = 1'b0;
    reg              load_low  = 1'b0;
    reg  [WIDTH-1:0] data_in   = 8'd0;
    wire             high_alert;
    wire             low_alert;

    integer err_cnt = 0;

    sensor_monitor_lp uut (
        .clk       (clk),
        .rst_n     (rst_n),
        .en        (en),
        .load_high (load_high),
        .load_low  (load_low),
        .data_in   (data_in),
        .high_alert(high_alert),
        .low_alert (low_alert)
    );

    // 20 MHz clock (50 ns period) matching SDC
    always #25 clk = ~clk;

    task check_alerts;
        input exp_high;
        input exp_low;
        input [8*32-1:0] label;
        begin
            if (high_alert !== exp_high || low_alert !== exp_low) begin
                $display("FAIL [%0s] t=%0t: got high=%b low=%b, expected high=%b low=%b",
                         label, $time, high_alert, low_alert, exp_high, exp_low);
                err_cnt = err_cnt + 1;
            end else begin
                $display("PASS [%0s] t=%0t: high=%b low=%b",
                         label, $time, high_alert, low_alert);
            end
        end
    endtask

    initial begin
        $dumpfile("sensor_monitor_lp.vcd");
        $dumpvars(0, sensor_monitor_lp_tb);
        $sdf_annotate("/home/echiphub/dff_example_pkg/dff/sensor_monitor_lp/runs/RUN/results/sta/sensor_monitor_lp_rt.sdf", uut);

        // Reset pulse
        #60;
        rst_n = 1'b1;

        // 1. Program high threshold = 200
        @(negedge clk);
        load_high = 1'b1;
        data_in   = 8'd200;
        @(posedge clk);

        // 2. Program low threshold = 50
        @(negedge clk);
        load_high = 1'b0;
        load_low  = 1'b1;
        data_in   = 8'd50;
        @(posedge clk);

        // 3. Enable monitoring with normal sensor value = 100 (within [50, 200])
        @(negedge clk);
        load_low = 1'b0;
        en       = 1'b1;
        data_in  = 8'd100;
        @(posedge clk); // sensor_reg captures 100
        @(posedge clk); // alert evaluates sensor_reg=100
        #10 check_alerts(1'b0, 1'b0, "in_range_100");

        // 4. Sensor exceeds high threshold: 220 > 200 -> high_alert = 1
        @(negedge clk);
        data_in = 8'd220;
        @(posedge clk); // sensor_reg captures 220
        @(posedge clk); // alert evaluates sensor_reg=220
        #10 check_alerts(1'b1, 1'b0, "over_high_220");

        // 5. Sensor drops below low threshold: 20 < 50 -> low_alert = 1
        @(negedge clk);
        data_in = 8'd20;
        @(posedge clk); // sensor_reg captures 20
        @(posedge clk); // alert evaluates sensor_reg=20
        #10 check_alerts(1'b0, 1'b1, "under_low_20");

        // 6. Low-power disable (en = 0) -> alerts cleared regardless of data_in
        @(negedge clk);
        en      = 1'b0;
        data_in = 8'd250;
        @(posedge clk);
        #10 check_alerts(1'b0, 1'b0, "low_power_idle");

        // 7. Re-enable and verify boundary value = 200 (not strictly greater -> no alert)
        @(negedge clk);
        en      = 1'b1;
        data_in = 8'd200;
        @(posedge clk);
        @(posedge clk);
        #10 check_alerts(1'b0, 1'b0, "boundary_200");

        // 8. Re-program high threshold independently to 150 -> 200 > 150 triggers high_alert
        @(negedge clk);
        load_high = 1'b1;
        data_in   = 8'd150;
        @(posedge clk);
        @(negedge clk);
        load_high = 1'b0;
        data_in   = 8'd200;
        @(posedge clk);
        #10 check_alerts(1'b1, 1'b0, "reprog_high_150");

        if (err_cnt == 0)
            $display("ALL TESTS PASSED");
        else
            $display("TEST FAILED with %0d errors", err_cnt);

        #50 $finish;
    end
endmodule
