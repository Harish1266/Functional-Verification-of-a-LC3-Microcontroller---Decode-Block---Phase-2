class decode_predictor extends uvm_subscriber #(decode_in_transaction);
	`uvm_component_utils(decode_predictor)

	uvm_analysis_imp_in #(decode_in_transaction, decode_predictor)  in_analysis_export;
  	uvm_analysis_imp_out #(decode_out_transaction, decode_predictor) out_analysis_export;

	uvm_analysis_port #(decode_out_transaction) predicted_ap;
  	uvm_analysis_port #(decode_out_transaction) actual_ap;

	decode_in_transaction in_tr;
  	decode_out_transaction predicted_tr;

	virtual decode_in_if in_vif;

	function new(string name, uvm_component parent);
    		super.new(name, parent);
    		in_analysis_export  = new("in_analysis_export", this);
    		out_analysis_export = new("out_analysis_export", this);
    		predicted_ap        = new("predicted_ap", this);
    		actual_ap           = new("actual_ap", this);
  	endfunction

	function void build_phase(uvm_phase phase);
  		super.build_phase(phase);

  		if (!uvm_config_db#(virtual decode_in_if)::get(this, "", "in_vif", in_vif))
   			`uvm_fatal("NOVIF", "decode_predictor: Could not get virtual interface decode_in_if");

	endfunction

	virtual function void write(decode_in_transaction t);
  		`uvm_warning("UNUSED_WRITE", "decode_predictor::write() was called unexpectedly")
	endfunction

	virtual function void write_in(decode_in_transaction tr);
			bit [15:0] ir, npc_out;
    		bit [5:0]  e_control;
    		bit [1:0]  w_control;
    		bit        mem_control;

    		in_tr = tr;
    		`uvm_info("PREDICTOR", $sformatf("Received input transaction: IR=0x%0h, NPC_in=0x%0h", tr.instr_dout, tr.npc_in), UVM_MEDIUM)

    		predicted_tr = decode_out_transaction::type_id::create("predicted_tr", this);

    		decode_model(tr.instr_dout, tr.npc_in, ir, npc_out, e_control, w_control, mem_control);

    		predicted_tr.IR          = ir;
    		predicted_tr.npc_out     = npc_out;
    		predicted_tr.E_control   = e_control;
    		predicted_tr.W_control   = w_control;
    		predicted_tr.Mem_control = mem_control;
			`uvm_info("PREDICTOR", "Writing to predicted_ap", UVM_MEDIUM)
    		predicted_ap.write(predicted_tr);
  	endfunction


  	virtual function void write_out(decode_out_transaction tr);
    		`uvm_info("PREDICTOR", "Received actual output transaction from DUT", UVM_MEDIUM)
    		actual_ap.write(tr);
  	endfunction

endclass



