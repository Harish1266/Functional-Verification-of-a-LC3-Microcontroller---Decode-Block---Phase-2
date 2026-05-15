class decode_scoreboard extends uvm_component;
	`uvm_component_utils(decode_scoreboard)

  uvm_analysis_imp_predicted #(decode_out_transaction, decode_scoreboard) predicted_export;
  uvm_analysis_imp_actual    #(decode_out_transaction, decode_scoreboard) actual_export;
  decode_out_transaction predicted_q[$];
  decode_out_transaction actual_q[$];

  int total_cmp = 0;
    int total_match = 0;
    int total_mismatch = 0;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    predicted_export = new("predicted_export", this);
    actual_export    = new("actual_export", this);
  endfunction


  virtual function void write_predicted(decode_out_transaction t);
    predicted_q.push_back(t);
    `uvm_info("SCOREBOARD", $sformatf("Stored predicted transaction: %s", t.convert2string()), UVM_HIGH)
  endfunction

  virtual function void write_actual(decode_out_transaction t);
    actual_q.push_back(t);
    `uvm_info("SCOREBOARD", $sformatf("Stored actual transaction: %s", t.convert2string()), UVM_HIGH)
    compare_results();
  endfunction

  virtual function void compare_results();
    decode_out_transaction exp;
    decode_out_transaction act;
    bit result = 1;

    if (predicted_q.size() == 0 || actual_q.size() == 0)
      return;

    exp = predicted_q.pop_front();
    act = actual_q.pop_front();

    result = exp.compare(act);

    if (result) begin
      total_match++;
      `uvm_info("SCOREBOARD",
        $sformatf("MATCH: Expected %s == Actual %s",
                  exp.convert2string(), act.convert2string()), UVM_LOW)
    end
    else begin
      total_mismatch++;
      `uvm_error("SCOREBOARD",
        $sformatf("MISMATCH: Expected %s != Actual %s",
                  exp.convert2string(), act.convert2string()))
    end

    total_cmp++;
  endfunction

  function void report_phase(uvm_phase phase);
  `uvm_info("SCOREBOARD",
    $sformatf("Total Comparisons: %0d | Matches: %0d | Mismatches: %0d",
              total_cmp, total_match, total_mismatch),
    UVM_NONE)
  endfunction

endclass
