module top_green_tb;
    reg clk, rst;
    reg [7:0] temp_A, moisture_A, light_A, temp_B, moisture_B, light_B;
    wire heater_A, pump_A, led_A, heater_B, pump_B, led_B;

    top_greenhouse uut (
        .clk(clk), .rst(rst),
        .temp_A(temp_A), .moisture_A(moisture_A), .light_A(light_A),
        .temp_B(temp_B), .moisture_B(moisture_B), .light_B(light_B),
        .heater_A(heater_A), .pump_A(pump_A), .led_A(led_A),
        .heater_B(heater_B), .pump_B(pump_B), .led_B(led_B)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0; rst = 1;
        {temp_A, moisture_A, light_A} = {8'd30, 8'd60, 8'd70};
        {temp_B, moisture_B, light_B} = {8'd30, 8'd60, 8'd70};
        #50 rst = 0;

        // Test Zone A Moisture Drop (Threshold is 40)
        #20 moisture_A = 8'd30; #5 temp_A = 8'd15 ;
        #100 moisture_A = 8'd65; temp_A = 8'd30 ; // Restore moisture
        
        #20 moisture_B = 8'd37; 
        #100 moisture_B = 8'd62; // Restore moisture
        
        #20 temp_B = 8'd15; #5 light_B = 8'd49; 
        #100 temp_B = 8'd30; light_B = 8'd66;
        
        #20 light_A = 8'd45; 
        #100 light_A = 8'd55;
        
        #1000 $finish;
    end
endmodule
