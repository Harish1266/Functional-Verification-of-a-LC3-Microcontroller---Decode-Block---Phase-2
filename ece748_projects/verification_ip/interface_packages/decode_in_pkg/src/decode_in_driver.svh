class decode_in_driver extends uvm_driver #(decode_in_transaction);
    `uvm_component_utils(decode_in_driver)

    decode_in_configuration drv_config;
    virtual decode_in_driver_bfm bfm;

    decode_in_transaction tr;

    function new(string name="", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual decode_in_driver_bfm)::get(this, "*", "driver_bfm", bfm)) begin
            `uvm_fatal("NOVIF", "Virtual interface not set for decode_driver")
        end
        tr = decode_in_transaction::type_id::create("decode_in_transaction");
        drv_config = decode_in_configuration::type_id::create("drv_config");
    endfunction

    virtual task run_phase(uvm_phase phase);
        wait(bfm.bus.reset == 0);
        forever begin
            seq_item_port.get_next_item(tr);

             `uvm_info("DRIVER", $sformatf(
                "Received transaction from sequencer: instr_dout=0x%0h, npc_in=0x%0h, enable_decode=%0b",
                tr.instr_dout, tr.npc_in, 1'b1
                ), UVM_MEDIUM);

            drv_config.driver_bfm.drive_inputs(tr.instr_dout, tr.npc_in, tr.enable_decode);
            seq_item_port.item_done();
        end
    endtask
endclass


            
