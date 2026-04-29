// DEF HEAD MODULE
module moore_detector_sequential_101(
    input logic clk,
    input logic ctrl_rst,
    input logic data_in,
    output logic sequence_detected
);


    // CREATE STATES
    typedef enum  logic [3:0]{
        S0 = 4'b0001,           // INITIAL STATE
        S1 = 4'b0010,           // DETECTOU 1 
        S2 = 4'b0100,           // DETECTOU 10 
        S3 = 4'b1000            // DETECTOU 101 (GOAL)   
    } states_t;

    states_t current_state, next_state;

    // UPDATE CURRENT STATE
    // Change on clock edge or negative edge of reset
    always_ff @( posedge clk or negedge ctrl_rst ) begin 
        if (!ctrl_rst) begin
            current_state <= S0;
        end else begin
            current_state <=next_state;
        end    
    end

    // DEFINE NEXT STATE
    always_comb begin
        next_state = current_state;

        unique case (current_state)

            S0: begin
                if(data_in == 1'b1) next_state = S1;
                else next_state = S0; 
            end

            S1: begin
                if(data_in == 1'b0) next_state = S2;
                else next_state = S1;
            end

            S2: begin
                if(data_in == 1'b1) next_state = S3;
                else next_state = S0;
            end

            S3: begin
                if(data_in == 1'b1) next_state = S1;
                else next_state = S2;
            end

            default: begin
                next_state = S0;
            end

        endcase
    end

    // DEFINE OUTPUT
    always_comb begin
        sequencie_detected = 1'b0;

        unique case (current_state)
            S0: sequencie_detected = 1'b0;
            S1: sequencie_detected = 1'b0;
            S2: sequencie_detected = 1'b0;
            S3: sequencie_detected = 1'b1;
            default: sequencie_detected = 1'b0;
        endcase
    end
endmodule