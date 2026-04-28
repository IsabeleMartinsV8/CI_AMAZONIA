// DEF HEAD MODULE
module MooreState101(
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

    states_t current_state = S0;
    states_t next_state = S0;

    // UPDATE CURRENT STATE
    always_ff @( posedge clk or posedge ctrl_rst ) begin 
        if (ctrl_rst) begin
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
                next_state = (data_in) ? S1 : S0; 
            end

            S1: begin
                next_state = (data_in) ? S1 : S2;
            end

            S2: begin
                next_state = (data_in) ? S3 : S0;
            end

            S3: begin
                next_state = (data_in) ? S1 : S2;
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