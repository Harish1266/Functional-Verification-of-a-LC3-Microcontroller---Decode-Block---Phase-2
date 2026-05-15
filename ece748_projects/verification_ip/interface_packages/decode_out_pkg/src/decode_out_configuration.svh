class decode_out_configuration extends uvm_object;
	`uvm_object_utils( decode_out_configuration )

	virtual decode_out_monitor_bfm out_monitor_bfm;
	virtual decode_out_if vif;
	uvm_active_passive_enum is_active;

	function new(string name = "");
		super.new(name);

		if(!uvm_config_db#(virtual decode_out_monitor_bfm)::get(null, "*","out_monitor_bfm", out_monitor_bfm))
          	`uvm_fatal("DECODE MONITOR", "uvm_config_db#(virtual decode_out_monitor_bfm)::get() call failed")

	endfunction

	function void initialize(uvm_active_passive_enum activity);

    	is_active = activity;

    	`uvm_info("DECODE_OUT_CFG",$sformatf("Initialized decode_out_configuration: is_active=%s",(is_active == UVM_ACTIVE) ? "ACTIVE" : "PASSIVE"), UVM_LOW)

    endfunction

	virtual function string convert2string();
      		return $sformatf("monitor_bfm:%p vif:%p", out_monitor_bfm, vif);
    endfunction

endclass

