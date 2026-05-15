class decode_in_random_sequence extends decode_in_sequence_base;

    `uvm_object_utils( decode_in_random_sequence )

    function new(string name = "decode_in_random_sequence");
        super.new(name);
    endfunction

    task body();

        req = decode_in_transaction::type_id::create("req");
        if (!req.randomize()) begin
            `uvm_error("RANDOMIZE_FAIL", "Failed to randomize decode_in_transaction")
        end

        `uvm_info("SEQ", $sformatf("Generated instruction: %s", req.convert2string()), UVM_MEDIUM)

        start_item(req);
        finish_item(req);

    endtask
endclass




