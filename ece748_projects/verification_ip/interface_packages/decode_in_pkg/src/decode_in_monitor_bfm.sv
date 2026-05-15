interface decode_in_monitor_bfm
	(decode_in_if.responder bus);

	import uvm_pkg::*;
	`include "uvm_macros.svh"

	tri clk_i;
	tri reset_i;
	tri enable_decode_i;
	tri [15:0] dout_i;
	tri [15:0] npc_in_i;


	assign clk_i = bus.clk;
	assign reset_i = bus.reset;
	assign enable_decode_i = bus.enable_decode;
	assign dout_i = bus.dout;
	assign npc_in_i = bus.npc_in;

	task monitor(output [15:0] npc_in_o, output [15:0] dout_o, output time start_t, output time end_t);

		while(reset_i) @(posedge clk_i);

		while (!enable_decode_i) @(posedge clk_i);
			
		start_t = $time;
		npc_in_o = npc_in_i;
		dout_o = dout_i;
		@(posedge clk_i);
		end_t = $time;

	endtask

endinterface

