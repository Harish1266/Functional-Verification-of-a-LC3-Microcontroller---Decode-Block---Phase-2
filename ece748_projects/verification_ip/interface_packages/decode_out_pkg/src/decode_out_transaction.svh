class decode_out_transaction extends uvm_sequence_item;
	`uvm_object_utils(decode_out_transaction)

  time start_time, end_time;
  int transaction_view_h;

  rand bit [15:0] IR;
  bit [15:0] npc_out;
  bit [1:0] W_control;
  bit [5:0] E_control;
  bit Mem_control;

  constraint valid_opcodes {
    IR[15:12] dist {
      4'h1 := 1, 4'h2 := 1, 4'h3 := 1, 4'h5 := 1,
      4'h6 := 1, 4'h7 := 1, 4'h9 := 1, 4'hA := 1,
      4'hB := 1, 4'hC := 1, 4'hE := 1
    };
    IR[5] inside {1'b0, 1'b1};
  }

  function new(string name = "decode_out_transaction");
    super.new(name);
  endfunction

  virtual function void wave_view(int transaction_viewing_stream_h);
    transaction_view_h = $begin_transaction(transaction_viewing_stream_h, "decode_out_transaction", start_time);
    $add_attribute(transaction_view_h, IR, "IR");
    $add_attribute(transaction_view_h, npc_out, "npc_out");
    $add_attribute(transaction_view_h, E_control, "E_control");
    $add_attribute(transaction_view_h, W_control, "W_control");
    $end_transaction(transaction_view_h, end_time);
    $free_transaction(transaction_view_h);
  endfunction

  virtual function bit compare(decode_out_transaction rhs, uvm_comparer comparer = null);
    bit result = 1;

    if (this.IR !== rhs.IR) begin
      result = 0;
      `uvm_error("COMPARE_FAIL", $sformatf("IR mismatch: Expected=0x%0h Actual=0x%0h", this.IR, rhs.IR))
    end

    if (this.npc_out !== rhs.npc_out) begin
      result = 0;
      `uvm_error("COMPARE_FAIL", $sformatf("npc_out mismatch: Expected=0x%0h Actual=0x%0h", this.npc_out, rhs.npc_out))
    end

    if (this.E_control !== rhs.E_control) begin
      result = 0;
      `uvm_error("COMPARE_FAIL", $sformatf("E_control mismatch: Expected=0x%0h Actual=0x%0h", this.E_control, rhs.E_control))
    end

    if (this.W_control !== rhs.W_control) begin
      result = 0;
      `uvm_error("COMPARE_FAIL", $sformatf("W_control mismatch: Expected=0x%0h Actual=0x%0h", this.W_control, rhs.W_control))
    end

    if (this.Mem_control !== rhs.Mem_control) begin
      result = 0;
      `uvm_error("COMPARE_FAIL", $sformatf("Mem_control mismatch: Expected=%0b Actual=%0b", this.Mem_control, rhs.Mem_control))
    end

    return result;
endfunction

  virtual function string convert2string();
    return $sformatf(" npc_out:0x%x IR:0x%x W_control:%b E_control:%b ",
                      npc_out, IR, W_control, E_control);
  endfunction
endclass

