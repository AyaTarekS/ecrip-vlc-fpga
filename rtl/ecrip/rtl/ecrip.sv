import ofdm_pkg::*;
module ecrip(
    input logic clk,
    input logic rst_n,
    input quan_ifft_word_t real_frame,
    input quan_ifft_word_t imaj_frame,
    input logic valid,
    output ecrip_word_t combined_frame,
    output logic ready
);

    ecrip_word_t combined_frame_q;
    ecrip_word_t combined_frame_next;
    ecrip_word_t temp;
    logic ready_next, ready_q;



    adder #(.INPUT_WIDTH(FIXED_PR_IFFT),.OUTPUT_WIDTH(ECRIP_WIDTH))frame_adder (.a(real_frame),.b(imaj_frame),.sum(temp));   
 

    //current state logic 
    always_ff @( posedge clk or negedge rst_n ) begin
        if(~rst_n)begin
            combined_frame_q <= '0;
            ready_q <= '0;
        end
        else begin
            combined_frame_q <= combined_frame_next;
            ready_q <= ready_next;
        end
    end

    //next state logic 
    always_comb begin
        combined_frame_next = '0;
        if(valid)begin
            combined_frame_next = temp;
            ready_next <= 1'b1;
        end
        else begin
            combined_frame_next <= '0;
            ready_next <= '0;
        end
    end

    assign combined_frame = combined_frame_q;
    assign ready = ready_q;

endmodule