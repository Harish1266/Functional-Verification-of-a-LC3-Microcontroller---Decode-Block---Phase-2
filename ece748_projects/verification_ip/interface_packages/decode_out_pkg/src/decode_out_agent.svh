class decode_out_agent extends uvm_agent;
    `uvm_component_utils(decode_out_agent)

    decode_out_monitor monitor;
    uvm_analysis_port #(decode_out_transaction) ap;
    decode_out_configuration agn_out_config;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if(!uvm_config_db#(decode_out_configuration)::get(this, "","decode_out_cfg", agn_out_config))
            `uvm_fatal("NOCFG", "uvm_config_db#(decode_out_configuration)::get() call for decode_configuration failed");

        agn_out_config = decode_out_configuration::type_id::create("configuration", this);

        monitor = decode_out_monitor::type_id::create("monitor", this);

	    ap = new("ap", this);

    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        monitor.ap.connect(ap);

    endfunction

endclass

