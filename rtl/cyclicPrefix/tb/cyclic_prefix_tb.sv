import ofdm_pkg::*;
module cyclic_prefix_tb();
    //Signals for the module
    logic clk, rst_n;
    ecrip_word_t ecrip_frame;
    logic valid;
    cp_frame_t cp_frame_out;
    logic ready;
    //Signals for the TB
    typedef logic [CYCLIC_PREFIX-1:0] cyclic_prefix_t;
    cyclic_prefix_t cyclic_part;
    cp_frame_t cp_output[$];
    cp_frame_t golden_data[$];
    ecrip_word_t data [16] = '{9'h000,9'h0FF,9'h1FF,9'h0EE,9'h1AA,9'h155,9'h0F0,9'h00F,9'h123,9'h021,9'h056,9'h154,9'h189,9'h087,9'h0BC,9'h1BA};
    int correct_data, error_data;
    initial begin
        clk = 0;
        forever clk = #5 ~clk;
    end

    cyclic_prefix cp(.clk(clk), .rst_n(rst_n), .ecrip_frame(ecrip_frame), .valid(valid), .cp_frame(cp_frame_out), .ready(ready));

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
            ecrip_frame = data[i];
            valid = 1;
            repeat(2) @(posedge clk);
            cp_output.push_back(cp_frame_out);
        end
    endtask
    task golden_model();
        for(int i = 0; i<16 ; i++)begin
            cp_frame_t golden_data_point;
            cyclic_part = data[i]>>7;
            golden_data_point = {{data[i]},cyclic_part};
            golden_data.push_back(golden_data_point);
        end
    endtask
    task compare_data();
        for(int k=0; k<cp_output.size(); k++)begin
            if(golden_data[k]===cp_output[k])begin
                correct_data++;
            end
            else begin
                error_data++;
                $display("The ERROR in index %0d with output of %0h and expected data as %0h",k,cp_output[k],golden_data[k]);
            end
        end
        $display("_____________________________________________________");
        $display("the output of the system -> correct items: %0d", correct_data);
        $display("the output of the system -> error items  : %0d", error_data);
        $display("_____________________________________________________");
    endtask



endmodule