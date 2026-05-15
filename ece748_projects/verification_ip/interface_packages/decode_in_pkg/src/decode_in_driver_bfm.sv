interface decode_in_driver_bfm
	(decode_in_if.initiator bus);
	
	import uvm_pkg::*;
	`include "uvm_macros.svh"

	task automatic drive_inputs(logic [15:0] dout_in,
								logic [15:0] npc_in_in,
								bit enable);

		@(negedge bus.clk);
		bus.dout <= dout_in;
		bus.npc_in <= npc_in_in;
		bus.enable_decode <= enable;

		 @(negedge bus.clk);
    	bus.enable_decode <= 0;
	
	endtask
endinterface
