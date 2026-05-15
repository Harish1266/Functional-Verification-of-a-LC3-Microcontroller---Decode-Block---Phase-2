onerror resume
wave tags  sim
wave update off
wave zoom range 0 1050
wave comment {Clock and Reset}
wave add hvl_top.dut_top.bus.clk -tag sim -radix hexadecimal
wave add hvl_top.dut_top.bus.reset -tag sim -radix hexadecimal
wave comment {Interface Signals}
wave add hvl_top.dut_top.bus.enable_decode -tag sim -radix hexadecimal
wave add hvl_top.dut_top.bus.dout -tag sim -radix hexadecimal
wave add hvl_top.dut_top.bus.npc_in -tag sim -radix hexadecimal
wave comment {DUT Outputs}
wave add hvl_top.dut_top.dut.IR -tag sim -radix hexadecimal
wave add hvl_top.dut_top.dut.npc_out -tag sim -radix hexadecimal
wave add hvl_top.dut_top.dut.E_Control -tag sim -radix hexadecimal
wave add hvl_top.dut_top.dut.W_Control -tag sim -radix hexadecimal
wave add hvl_top.dut_top.dut.Mem_Control -tag sim -radix hexadecimal
wave comment {Transaction Stream}
wave group Transaction -backgroundcolor #004466
wave add -group Transaction uvm_test_top.env.in_agn.monitor.txn_stream -tag sim -radix string -expand -subitemconfig { npc_in {-radix hexadecimal} enable_decode {-radix hexadecimal} instr_dout {-radix hexadecimal} }
wave add -group Transaction uvm_test_top.env.out_agn.monitor.txn_stream -tag sim -radix string -expand -subitemconfig { IR {-radix hexadecimal -select} npc_out {-radix hexadecimal -select} E_control {-radix hexadecimal -select} W_control {-radix hexadecimal -select} } -select
wave insertion [expr [wave index insertpoint] + 1]
wave update on
wave top 0
