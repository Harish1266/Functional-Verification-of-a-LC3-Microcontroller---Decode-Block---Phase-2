class decode_in_monitor extends uvm_monitor;
    `uvm_component_utils(decode_in_monitor)

    decode_in_configuration mon_config;
    decode_in_transaction tr;
    virtual decode_in_monitor_bfm bfm;
    int transaction_viewing_stream_h;

    uvm_analysis_port #(decode_in_transaction) ap;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        ap = new("ap", this);
        mon_config = decode_in_configuration::type_id::create("mon_config");
    endfunction

    virtual function void start_of_simulation_phase(uvm_phase phase);
        super.start_of_simulation_phase(phase);
        transaction_viewing_stream_h = $create_transaction_stream({"..",get_full_name(), ".", "txn_stream"}, "TVM");
    endfunction
        
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual decode_in_monitor_bfm)::get(this, "*", "monitor_bfm", bfm)) begin
            `uvm_fatal("NOVIF", "Virtual Interface not set for decode_monitor")
        end
        
    endfunction

    task run_phase(uvm_phase phase);
        forever begin
            tr = decode_in_transaction::type_id::create("decode_in_transaction");
            mon_config.monitor_bfm.monitor(tr.npc_in, tr.instr_dout, tr.start_time, tr.end_time);
            tr.wave_view(transaction_viewing_stream_h);
            ap.write(tr);
            `uvm_info("MONITOR", $sformatf("Received transaction: NPC_in=0x%0h, dout=0x%0h, start=%0t, end=%0t",
                     tr.npc_in, tr.instr_dout, tr.start_time, tr.end_time), UVM_MEDIUM);
        end
    endtask

endclass
