module green_zone (
    input  wire clk,
    input  wire rst,
    
    // 8-bit digital sensor inputs
    input  wire [7:0] temp_sensor,
    input  wire [7:0] moisture_sensor,
    input  wire [7:0] light_sensor,
    
    // Thresholds
    input  wire [7:0] temp_threshold,
    input  wire [7:0] moisture_threshold,
    input  wire [7:0] light_threshold,
    
    // Actuators
    output reg heater,
    output reg pump,
    output reg led_grow_light
);

    // FSM States
    parameter IDLE       = 2'b00;
    parameter MONITORING = 2'b01;
    parameter ACTUATING  = 2'b10;
    parameter SAFETY_GAP = 2'b11;

    reg [1:0] current_state, next_state;
    reg [3:0] safety_counter; 

    always @(posedge clk or posedge rst) 
    begin
        if (rst) current_state <= IDLE;
        else current_state <= next_state;
    end

    // Next State Logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = MONITORING;
            MONITORING: begin
                if ((temp_sensor < temp_threshold) || 
                    (moisture_sensor < moisture_threshold) || 
                    (light_sensor < light_threshold))
                    next_state = ACTUATING;
                else
                    next_state = MONITORING;
            end
            ACTUATING: begin
                if ((temp_sensor >= temp_threshold) && 
                    (moisture_sensor >= moisture_threshold) && 
                    (light_sensor >= light_threshold))
                    next_state = SAFETY_GAP;
                else
                    next_state = ACTUATING;
            end
            SAFETY_GAP: begin
                if (safety_counter == 4'h5) next_state = MONITORING;
                else next_state = SAFETY_GAP;
            end
            default: next_state = IDLE;
        endcase
    end

    // Output Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            {heater, pump, led_grow_light} <= 3'b000;
            safety_counter <= 0;
        end 
        else begin
            if (current_state == ACTUATING) begin
                heater         <= (temp_sensor < temp_threshold);
                pump           <= (moisture_sensor < moisture_threshold);
                led_grow_light <= (light_sensor < light_threshold);
            end 
            else begin
                {heater, pump, led_grow_light} <= 3'b000;
            end            
            if (current_state == SAFETY_GAP) safety_counter <= safety_counter + 1;
            else safety_counter <= 0;
        end
    end
endmodule
