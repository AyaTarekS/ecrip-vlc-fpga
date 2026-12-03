import ofdm_pkg::*;
module float32_to_fixed(
    input logic clk,
    input logic rst_n,
    input ifft_word_t ifft_frame,
    input logic valid,
    output quan_ifft_word_t qunatized_frame,
    output logic ready
);

    logic sign;
    logic [22:0] fraction;
    logic [23:0] mantissa;
    logic [7:0]  exponent;
    int shift_amount;

    ifft_word_t retained;
    ifft_word_t discarded;
    logic gaurd_bit;
    logic round_bit;
    logic sticky_bit;
    logic lsb;
    logic increment;
    quan_ifft_word_t qunatized_frame_next;
    quan_ifft_word_t qunatized_frame_q;
    logic ready_next, ready_q;

    always_ff @(posedge clk or negedge rst_n)begin
        if(!rst_n)begin
            qunatized_frame_q <= '0;
            ready_q <= '0;
        end
        else begin 
            qunatized_frame_q <= qunatized_frame_next;
            ready_q <= ready_next;
        end
    end






    always_comb begin : NEXT_LOGIC

        gaurd_bit  = '0;
        round_bit  = '0;
        sticky_bit = '0;
        lsb        = '0;
        increment  = '0;
        ready_next = '0;

        if(valid)begin

            sign = ifft_frame[31];
            fraction = ifft_frame[22:0];
            mantissa  = {1'b1,fraction};
            exponent = ifft_frame[30:23]; 


            shift_amount = (MANTISSA + BAIS) - exponent - NORMALIZED_BITS + FLOATING_BITS;

            if(shift_amount >= 1 && shift_amount <= 24)begin

                retained = mantissa >> shift_amount ;

                discarded = mantissa[shift_amount-1:0];

                gaurd_bit   = mantissa[shift_amount-1];

                round_bit   = (shift_amount >= 2)? mantissa[shift_amount-2]: 1'b0;

                for(int i = 0; i< shift_amount-2 ; i++)begin
                    sticky_bit |= mantissa[i];
                end

                lsb = retained[0];

                increment = gaurd_bit & (round_bit | sticky_bit | lsb);
            
                qunatized_frame_next = (increment == 1'b1)? retained+1 : retained;

                qunatized_frame_next = (sign == 1'b1)? -1*qunatized_frame_next : qunatized_frame_next;

                if(qunatized_frame_next > 128 ||  qunatized_frame_next < -127 )begin
                    qunatized_frame_next = (qunatized_frame_next > 128)? MAX_VALUE : MIN_VALUE;
                end

                ready_next = 1;
            end
        end
        else begin
            qunatized_frame_next = '0;
            ready_next = '0;
        end
    end

    assign qunatized_frame = qunatized_frame_q;
    assign ready = ready_q;


endfunction