class decode_environment extends uvm_env;
	`uvm_component_utils(decode_environment)

	decode_in_agent in_agn;
	decode_out_agent out_agn;
	decode_predictor pred;
	decode_scoreboard sb;
	decode_out_coverage cov;
	decode_env_configuration env_cfg;

	function new(string name, uvm_component parent);
		super.new(name, parent);
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		if (!uvm_config_db#(decode_env_configuration)::get(this, "", "env_cfg", env_cfg))
      			`uvm_fatal("NOCFG", "decode_env_configuration not found in config DB");

		in_agn = decode_in_agent::type_id::create("in_agn",this);
		out_agn = decode_out_agent::type_id::create("out_agn", this);
		
		uvm_config_db#(decode_in_configuration)::set(this, "in_agn*", "decode_in_cfg", env_cfg.dec_in_config);
		uvm_config_db#(decode_out_configuration)::set(this, "out_agn*", "decode_out_cfg", env_cfg.dec_out_config);

		pred = decode_predictor::type_id::create("pred", this);
		sb = decode_scoreboard::type_id::create("sb", this);
		cov = decode_out_coverage::type_id::create("cov", this);
	endfunction

	function void connect_phase(uvm_phase phase);

		super.connect_phase(phase);

		in_agn.ap.connect(pred.in_analysis_export);
		out_agn.ap.connect(pred.out_analysis_export);
		pred.predicted_ap.connect(sb.predicted_export);
		pred.actual_ap.connect(sb.actual_export);
		out_agn.ap.connect(cov.analysis_export);
  	endfunction

endclass


