class decode_in_sequence_base extends uvm_sequence#(decode_in_transaction);
    decode_in_transaction req;
    decode_in_transaction resp;

    function new(string name="");
        super.new(name);
    endfunction

    virtual task body();
        req = decode_in_transaction::type_id::create("req");
        resp = decode_in_transaction::type_id::create("resp");
        
        `uvm_info("SEQUENCE", "Requesting to send transaction", UVM_MEDIUM)
        start_item(req);

        if(!req.randomize()) `uvm_fatal("SEQUENCE", "my_sequence::body()-randomization failed")
        `uvm_info("SEQUENCE", {"Sending:", req.convert2string()}, UVM_MEDIUM)
        finish_item(req);
        get_response(resp);
    endtask

endclass