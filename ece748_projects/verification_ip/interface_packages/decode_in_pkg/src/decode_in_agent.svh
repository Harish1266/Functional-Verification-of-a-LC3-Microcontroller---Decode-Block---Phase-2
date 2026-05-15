class decode_in_agent extends uvm_agent;
    `uvm_component_utils(decode_in_agent)

    decode_in_driver driver;
    decode_in_monitor monitor;
    uvm_sequencer #(decode_in_transaction) sequencer;
    uvm_analysis_port #(decode_in_transaction) ap;

    decode_in_configuration agn_config;

    function new(string name, uvm_component parent);
        super.new(name, parent);
          ap = new("ap", this);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if(!uvm_config_db#(decode_in_configuration)::get(this, "","decode_in_cfg", agn_config))
            `uvm_fatal("NOCFG", "uvm_config_db#(decode_in_configuration)::get() call for decode_configuration failed")

        monitor = decode_in_monitor::type_id::create("monitor", this);

        if (agn_config.is_active == UVM_ACTIVE) begin
            driver = decode_in_driver::type_id::create("driver", this);
            sequencer = uvm_sequencer#(decode_in_transaction)::type_id::create("sequencer", this);
            agn_config.sequencer = sequencer;
        end
        
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        if (agn_config.is_active == UVM_ACTIVE) begin
            driver.seq_item_port.connect(sequencer.seq_item_export);
        end

        monitor.ap.connect(this.ap);

    endfunction

endclass

