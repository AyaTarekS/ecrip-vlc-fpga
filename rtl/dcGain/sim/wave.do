onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /dc_gain_tb/dc/clk
add wave -noupdate /dc_gain_tb/dc/rst_n
add wave -noupdate -expand -group Data_Input -color {Cornflower Blue} /dc_gain_tb/dc/cp_in
add wave -noupdate -expand -group Data_Input -color {Cornflower Blue} /dc_gain_tb/dc/valid
add wave -noupdate -expand -group Data_Output -color Orchid /dc_gain_tb/dc/ofdm_frame
add wave -noupdate -expand -group Data_Output -color Orchid /dc_gain_tb/dc/ready
add wave -noupdate /dc_gain_tb/dc/ready_q
add wave -noupdate -expand -group Next_Logic -color Magenta /dc_gain_tb/dc/ready_next
add wave -noupdate -expand -group Next_Logic /dc_gain_tb/dc/temp
add wave -noupdate -expand -group Next_Logic -color Magenta /dc_gain_tb/dc/ofdm_frame_next
add wave -noupdate -color {Medium Slate Blue} /dc_gain_tb/dc/ofdm_frame_q
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ns} 0}
quietly wave cursor active 0
configure wave -namecolwidth 222
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {942 ns}
