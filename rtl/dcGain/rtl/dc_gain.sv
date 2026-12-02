import ofdm_pkg::*;
module dc_gain(
    input logic clk,
    input logic rst_n,
    input cp_frame_t cp_in,
    input logic valid,
    output ofdm_frame_t ofdm_frame,
    output logic ready
    );
    logic ready_q, ready_next;
    ofdm_frame_t ofdm_frame_q, ofdm_frame_next;
    ofdm_frame_t temp;

 
    adder #(.INPUT_WIDTH(CYCLIC_PREFIX_WIDTH),.OUTPUT_WIDTH(OFDM_WIDTH))gain(.a(cp_in),.b(DC_VALUE),.sum(temp));
    

    always_ff @(posedge clk or negedge rst_n)begin
      if(!rst_n)begin
        ofdm_frame_q <= '0;
        ready_q <= '0;
      end
      else begin
        ofdm_frame_q <= ofdm_frame_next;
        ready_q <= ready_next;
      end  
    end

    always_comb begin
        if(valid)begin
            ofdm_frame_next = temp;
            ready_next = 1'b1;
        end
        else begin
            ofdm_frame_next = '0;
            ready_next = 1'b0;
        end
    end

    assign ready = ready_q;
    assign ofdm_frame = ofdm_frame_q;
    
endmodule