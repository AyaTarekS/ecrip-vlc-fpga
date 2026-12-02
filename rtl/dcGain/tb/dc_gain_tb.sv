import ofdm_pkg::*;
module dc_gain_tb;
    //Signals to the modules
    logic clk , rst_n;
    cp_frame_t cp_in;
    logic valid;
    ofdm_frame_t ofdm_frame;
    logic ready;
    //Signals to the TB
    cp_frame_t data [16] = '{11'sh000, 11'sh7FF, 11'sh6DF, 11'sh5FF, 11'sh4DF, 11'sh3FF, 11'sh2DF, 11'sh1FF, 11'sh0DF, 11'sh0FF, 11'sh1DF, 11'sh2FF, 11'sh3DF, 11'sh4FF, 11'sh5DF, 11'sh6FF};
    ofdm_frame_t dc_gain_out [$];
    ofdm_frame_t golden_data [$];
    int correct_data, error_data;

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    dc_gain dc (.clk(clk),.rst_n(rst_n),.cp_in(cp_in),.valid(valid),.ofdm_frame(ofdm_frame),.ready(ready));
    
    initial begin
        assert_reset();
        @(posedge clk);
        generate_data();
        @(posedge clk);
        golden_model();
        @(posedge clk);
        compare_data();
        @(posedge clk);
        $finish();
    end

    task assert_reset();
        @(posedge clk);
        rst_n = '0;
        repeat(3)@(posedge clk);
        rst_n = 1;
        @(posedge clk);
    endtask

    task generate_data();
        for (int i = 0; i<16 ; i++)begin
            @(posedge clk);
            cp_in = data[i];
            valid = 1;
            repeat(3) @(posedge clk);
            dc_gain_out.push_back(ofdm_frame);
            @(posedge clk);
        end
    endtask
    task golden_model();
        for(int i = 0; i<16 ; i++)begin
            ofdm_frame_t golden_data_point;
            golden_data_point = data[i]+ DC_VALUE;
            golden_data.push_back(golden_data_point);
        end
    endtask
    task compare_data();
        for(int k=0; k<dc_gain_out.size(); k++)begin
            if(golden_data[k]===dc_gain_out[k])begin
                correct_data++;
            end
            else begin
                error_data++;
                $display("The ERROR in index %0d with output of %0h and expected data as %0h",k,dc_gain_out[k],golden_data[k]);
            end
        end
        $display("_____________________________________________________");
        $display("the output of the system -> correct items: %0d", correct_data);
        $display("the output of the system -> error items  : %0d", error_data);
        $display("_____________________________________________________");
    endtask



endmodule