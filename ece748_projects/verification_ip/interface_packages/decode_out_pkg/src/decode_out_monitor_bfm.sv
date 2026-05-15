interface decode_out_monitor_bfm
	(decode_out_if.responder bus);

	import uvm_pkg::*;
	`include "uvm_macros.svh"

	tri clk_i;
	tri reset_i;
	tri enable_decode_i;
	tri [15:0] IR_i;
	tri [15:0] npc_out_i;
	tri [5:0]  E_control_i;
  	tri [1:0]  W_control_i;
  	tri        Mem_control_i;

	 assign clk_i         = bus.clk;
     assign reset_i       = bus.reset;
	 assign enable_decode_i = bus.enable_decode;
  	 assign IR_i          = bus.IR;
   	 assign npc_out_i     = bus.npc_out;
  	 assign E_control_i   = bus.E_control;
  	 assign W_control_i   = bus.W_control;
  	 assign Mem_control_i = bus.Mem_control;

	task automatic monitor(output [15:0] IR_o, output [15:0] npc_out_o, output [5:0]  E_ctrl_o, output [1:0]  W_ctrl_o, output bit Mem_ctrl_o, output time start_t, output time end_t);

		while (reset_i) @(posedge clk_i);

    	@(posedge clk_i);

		while (!enable_decode_i) @(posedge clk_i);

		start_t      = $time;
		IR_o         = IR_i;
		npc_out_o    = npc_out_i;
		E_ctrl_o     = E_control_i;
		W_ctrl_o     = W_control_i;
		Mem_ctrl_o   = Mem_control_i;

		@(posedge clk_i);
		end_t = $time;

		`uvm_info("OUT_MON_BFM", $sformatf("Captured decode_out: IR=0x%0h, npc_out=0x%0h, E_ctrl=%0h, W_ctrl=%0h, Mem_ctrl=%0b",
                                       IR_o, npc_out_o, E_ctrl_o, W_ctrl_o, Mem_ctrl_o), UVM_MEDIUM)

  	endtask

endinterface
