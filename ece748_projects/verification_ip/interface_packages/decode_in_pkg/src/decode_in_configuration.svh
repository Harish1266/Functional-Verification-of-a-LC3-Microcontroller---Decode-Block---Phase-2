class decode_in_configuration extends uvm_object;
    `uvm_object_utils( decode_in_configuration )

    virtual decode_in_monitor_bfm monitor_bfm;
    virtual decode_in_driver_bfm driver_bfm;
    virtual decode_in_if vif;
    uvm_active_passive_enum is_active;

    uvm_sequencer #(decode_in_transaction) sequencer;

    function new( string name = "");
        super.new(name);

        if(!uvm_config_db#(virtual decode_in_monitor_bfm)::get(null, "*","monitor_bfm", monitor_bfm))
          `uvm_fatal("DECODE MONITOR", "uvm_config_db#(virtual decode_in_monitor_bfm)::get() call failed")

        if(!uvm_config_db#(virtual decode_in_driver_bfm)::get(null, "*","driver_bfm", driver_bfm))
          `uvm_fatal("DECODE DRIVER", "uvm_config_db#(virtual decode_in_driver_bfm)::get() call failed")
        
    endfunction

  function void initialize(uvm_active_passive_enum activity);

      is_active = activity;

      `uvm_info("DECODE_IN_CFG",$sformatf("Initialized decode_in_configuration: is_active=%s",
              (is_active == UVM_ACTIVE) ? "ACTIVE" : "PASSIVE"), UVM_LOW)

  endfunction

    virtual function string convert2string();
      return $sformatf("monitor_bfm:%p driver_bfm:%p vif:%p sequencer:%p",
                     monitor_bfm, driver_bfm, vif, sequencer);
    endfunction

endclass