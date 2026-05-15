class decode_out_monitor extends uvm_monitor;
	`uvm_component_utils(decode_out_monitor)

	decode_out_configuration mon_out_config;
	decode_out_transaction tr;

	virtual decode_out_monitor_bfm mon_out_bfm;
	int transaction_viewing_stream_h;

	uvm_analysis_port #(decode_out_transaction) ap;

	function new(string name, uvm_component parent);
        	super.new(name, parent);
        	ap = new("ap", this);
    	endfunction

    	virtual function void start_of_simulation_phase(uvm_phase phase);
        	super.start_of_simulation_phase(phase);
        	transaction_viewing_stream_h = $create_transaction_stream({"..",get_full_name(), ".", "txn_stream"}, "TVM");
    	endfunction

    	function void build_phase(uvm_phase phase);
        	super.build_phase(phase);

			if (!uvm_config_db#(decode_out_configuration)::get(this, "", "decode_out_cfg", mon_out_config))
      				`uvm_fatal("NOCFG", "Failed to get decode_out_configuration")

    	endfunction

    	task run_phase(uvm_phase phase);
        	forever begin
            		tr = decode_out_transaction::type_id::create("decode_out_transaction");
            		mon_out_config.out_monitor_bfm.monitor(tr.IR, tr.npc_out, tr.E_control, tr.W_control, tr.Mem_control, tr.start_time, tr.end_time);
            		tr.wave_view(transaction_viewing_stream_h);
            		ap.write(tr);
            		`uvm_info("MONITOR", $sformatf("Received transaction: NPC_out=0x%0h, IR=0x%0h, E_control=0x%0h, W_control=0x%0h, Mem_control= 0x%0h, start=%0t, end=%0t",
                     			tr.npc_out, tr.IR, tr.E_control, tr.W_control, tr.Mem_control, tr.start_time, tr.end_time), UVM_MEDIUM);
        	end
    	endtask

endclass



