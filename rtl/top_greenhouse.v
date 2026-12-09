module top_greenhouse (
    input wire clk, rst,
    input wire [7:0] temp_A, moisture_A, light_A,
    input wire [7:0] temp_B, moisture_B, light_B,
    output wire heater_A, pump_A, led_A,
    output wire heater_B, pump_B, led_B
);
    wire [7:0] T_SET = 8'd25; wire [7:0] M_SET = 8'd40; wire [7:0] L_SET = 8'd50;

    green_zone Zone_A (
        .clk(clk), .rst(rst),
        .temp_sensor(temp_A), .moisture_sensor(moisture_A), .light_sensor(light_A),
        .temp_threshold(T_SET), .moisture_threshold(M_SET), .light_threshold(L_SET),
        .heater(heater_A), .pump(pump_A), .led_grow_light(led_A)
    );

    green_zone Zone_B (
        .clk(clk), .rst(rst),
        .temp_sensor(temp_B), .moisture_sensor(moisture_B), .light_sensor(light_B),
        .temp_threshold(T_SET), .moisture_threshold(M_SET), .light_threshold(L_SET),
        .heater(heater_B), .pump(pump_B), .led_grow_light(led_B)
    );
endmodule
