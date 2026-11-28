onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /cyclic_prefix_tb/cp/clk
add wave -noupdate /cyclic_prefix_tb/cp/rst_n
add wave -noupdate -expand -group Data_Input -color {Cornflower Blue} /cyclic_prefix_tb/cp/ecrip_frame
add wave -noupdate -expand -group Data_Input -color {Cornflower Blue} /cyclic_prefix_tb/cp/valid
add wave -noupdate -expand -group Data_Output /cyclic_prefix_tb/cp/cp_frame
add wave -noupdate -expand -group Data_Output /cyclic_prefix_tb/cp/ready
add wave -noupdate -expand -group Next_Logic -color {Sky Blue} /cyclic_prefix_tb/cp/cyclic_part
add wave -noupdate -expand -group Next_Logic -color {Sky Blue} /cyclic_prefix_tb/cp/ready_next
add wave -noupdate -expand -group Next_Logic /cyclic_prefix_tb/cp/cp_frame_next
add wave -noupdate -expand -group Q_logic /cyclic_prefix_tb/cp/ready_q
add wave -noupdate -expand -group Q_logic /cyclic_prefix_tb/cp/cp_frame_q
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ns} 0}
quietly wave cursor active 0
configure wave -namecolwidth 325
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
WaveRestoreZoom {0 ns} {857 ns}
