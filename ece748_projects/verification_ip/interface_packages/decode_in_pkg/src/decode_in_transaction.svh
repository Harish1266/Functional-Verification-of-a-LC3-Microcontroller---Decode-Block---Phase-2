class decode_in_transaction extends uvm_sequence_item;
  `uvm_object_utils(decode_in_transaction)

  time start_time, end_time;

  rand bit [15:0] npc_in;
  bit enable_decode = 1'b1;
  rand bit [15:0] instr_dout;
  int transaction_view_h;

  constraint valid_opcodes {
  instr_dout[15:12] inside {
    4'h1, 4'h2, 4'h3, 4'h5, 4'h6, 4'h7, 4'h9, 4'hA, 4'hB, 4'hC, 4'hE
  };
}

  function new(string name = "decode_in_transaction");
    super.new(name);
  endfunction

  constraint maybe_not_instr {
  (instr_dout[15:12] == 4'b1001) -> instr_dout[5:0] == 6'b111111;
}


  virtual function void wave_view(int transaction_viewing_stream_h);
    transaction_view_h = $begin_transaction(transaction_viewing_stream_h, "decode_in_transaction", start_time);
    $add_attribute(transaction_view_h, npc_in, "npc_in");
    $add_attribute(transaction_view_h, enable_decode, "enable_decode");
    $add_attribute(transaction_view_h, instr_dout, "instr_dout");
    $end_transaction(transaction_view_h, end_time);
    $free_transaction(transaction_view_h);
  endfunction

  virtual function string convert2string();
    return $sformatf(" instr_dout:0x%x npc_in:0x%x",
                      instr_dout, npc_in);
  endfunction
endclass
