class decode_env_configuration extends uvm_object;
	`uvm_object_utils(decode_env_configuration)

	rand decode_in_configuration dec_in_config;
	rand decode_out_configuration dec_out_config;
	virtual decode_in_if in_vif;
	virtual decode_out_if out_vif;

	function new(string name = "");
		super.new(name);
	endfunction

	virtual function string convert2string();
		return {"\n", dec_in_config.convert2string,
			"\n", dec_out_config.convert2string};
	endfunction

	function void initialize(string parent_path = "*",
                           string in_if_name  = "decode_in_if",
                           string out_if_name = "decode_out_if",
                           uvm_active_passive_enum in_activity  = UVM_ACTIVE,
                           uvm_active_passive_enum out_activity = UVM_PASSIVE);

    	dec_in_config  = decode_in_configuration::type_id::create("dec_in_config");
    	dec_out_config = decode_out_configuration::type_id::create("dec_out_config");

    	if (in_vif != null)
      		dec_in_config.vif = in_vif;

    	if (out_vif != null)
      		dec_out_config.vif = out_vif;

   		 if (!uvm_config_db#(virtual decode_out_monitor_bfm)::get(null, "*", "out_monitor_bfm", dec_out_config.out_monitor_bfm))
      		`uvm_fatal("NOBFM", "decode_out_monitor_bfm not found in config DB");

    	if (!uvm_config_db#(virtual decode_in_monitor_bfm)::get(null, "*", "monitor_bfm", dec_in_config.monitor_bfm))
      		`uvm_fatal("NOBFM", "decode_in_monitor_bfm not found in config DB");

    	dec_in_config.initialize(in_activity);
    	dec_out_config.initialize(out_activity);

    	`uvm_info("ENV_CFG",$sformatf("Initialized environment config:\n in_active=%s, out_active=%s",
        		(in_activity == UVM_ACTIVE) ? "ACTIVE" : "PASSIVE",
        		(out_activity == UVM_ACTIVE) ? "ACTIVE" : "PASSIVE"),
      			UVM_LOW)
  endfunction
endclass
		

