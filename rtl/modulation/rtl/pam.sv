import ofdm_pkg::*;
module pam(
    input logic clk,
    input logic rst_n,
    input [MODULATION_BITS-1:0] bits_in,
    input logic valid,
    output symbol_t pam_symbol,
    output logic ready
);

    always_ff @(posedge clk or negedge rst_n)begin
        if(~rst_n)begin
            pam_symbol <= '0;
            ready <= '0;
        end
        else begin
            if(valid)begin
                case (bits_in) 
                    // Gray encoding
                    //Normalize to unit sqrt(average energy): E[amp^2] = (M^2-1)/3
                    // Q2.6 representation

                    3'b000: pam_symbol <= -8'sd98;
                    3'b001: pam_symbol <= -8'sd70;
                    3'b011: pam_symbol <= -8'sd42;
                    3'b010: pam_symbol <= -8'sd14;

                    3'b110: pam_symbol <=  8'sd14;
                    3'b111: pam_symbol <=  8'sd42;
                    3'b101: pam_symbol <=  8'sd70;
                    3'b100: pam_symbol <=  8'sd98;

                    default: pam_symbol <= '0;
                endcase
                ready <= 1'b1;
            end
        end
    end

endmodule