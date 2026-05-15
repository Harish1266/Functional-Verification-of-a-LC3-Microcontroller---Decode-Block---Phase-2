# Add hardware signals
add wave -divider "Clock and Reset"
add wave /hvl_top/dut_top/bus/clk
add wave /hvl_top/dut_top/bus/reset

add wave -divider "Interface Signals"  
add wave /hvl_top/dut_top/bus/enable_decode
add wave /hvl_top/dut_top/bus/dout
add wave /hvl_top/dut_top/bus/npc_in

add wave -divider "DUT Outputs"
add wave /hvl_top/dut_top/dut/IR
add wave /hvl_top/dut_top/dut/npc_out
add wave /hvl_top/dut_top/dut/E_Control
add wave /hvl_top/dut_top/dut/W_Control
add wave /hvl_top/dut_top/dut/Mem_Control

add wave -divider "Transaction Stream"
add wave -transaction /uvm_test_top/agent/monitor/txn_stream

# Configure wave display
configure wave -namecolwidth 200
configure wave -valuecolwidth 100
configure wave -justifyvalue left

# Run the actual simulation
#run -all