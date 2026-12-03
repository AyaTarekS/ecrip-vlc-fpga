package ofdm_pkg;
    parameter int MODULATION_BITS = 3;
    parameter int SYMBOL_WIDTH = 8; //signed bits
    parameter int SYMBOL_NUM = 16;
    parameter int IFFT_BINS = 64;
    parameter int IFFT_RADIX = 2;
    parameter int IFFT_STAGES = $clog2(IFFT_BINS);
    parameter int CYCLIC_PREFIX = 2;
    parameter int FIXED_PR_IFFT = 8; // FIXED POINT REPRESENTATION
    parameter int NORMALIZED_BITS = 6;
    parameter int FLOATING_BITS = 6;
    // FLOAT32 REPRESENTATION -> x=(-1)^S*(1.M)*2^{E-127}
    parameter int MANTISSA = 23;
    parameter int BAIS = 127;

    parameter int MAX_VALUE = 2^(FIXED_PR_IFFT-1);
    parameter int MIN_VALUE = -(2^(FIXED_PR_IFFT-1) - 1);

    // IFFT INPUT IMAJ,REAL -> TO CONSTRUCTE REAL 32 -> 8*4 AS SYMBOLS

    parameter int IFFT_WIDTH = IFFT_BINS;

    parameter int ECRIP_WIDTH= FIXED_PR_IFFT +1;
     
    parameter int CYCLIC_PREFIX_WIDTH = (CYCLIC_PREFIX + ECRIP_WIDTH);

    parameter int OFDM_WIDTH = CYCLIC_PREFIX_WIDTH + 1;

    parameter logic signed [CYCLIC_PREFIX_WIDTH-1:0] DC_VALUE = 11'sh400; 




    typedef logic signed [SYMBOL_WIDTH-1:0]        symbol_t;
    typedef logic signed [IFFT_WIDTH-1:0]          ifft_word_t;
    typedef logic signed [FIXED_PR_IFFT-1:0]       quan_ifft_word_t;
    typedef logic signed [ECRIP_WIDTH-1:0]         ecrip_word_t;
    typedef logic signed [CYCLIC_PREFIX_WIDTH-1:0] cp_frame_t;
    typedef logic signed [OFDM_WIDTH-1:0]          ofdm_frame_t;
endpackage