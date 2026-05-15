// opcode constants
localparam logic [3:0] 
  BR  = 4'h0,
  ADD = 4'h1,
  LD  = 4'h2,
  ST  = 4'h3,
  AND = 4'h5,
  LDR = 4'h6,
  STR = 4'h7,
  NOT = 4'h9,
  LDI = 4'hA,
  STI = 4'hB,
  JMP = 4'hC,
  LEA = 4'hE;

function bit decode_model
  (
    input bit [15: 0] instr_dout,
    input bit [15: 0] npc_in,
    output bit [15: 0] ir,
    output bit [15: 0] npc_out,
    output bit [5: 0] e_control,
    output bit [1: 0] w_control,
    output bit mem_control
  );

  // Replace test code below with lc3 decode model
  ir = instr_dout;
  npc_out = npc_in;

  casex (instr_dout[15: 12])
    ADD : begin
      w_control = 0;
      e_control = (instr_dout[5] == 1) ? (6'b000000) : (6'b000001);
      mem_control = 0;
    end

    AND : begin
      w_control = 0;
      e_control = (instr_dout[5] == 1) ? (6'b010000) : (6'b010001);
      mem_control = 0;
    end

    NOT : begin
      w_control = 0;
      e_control = 6'b100000;
      mem_control = 0;
    end

    BR : begin
      w_control = 0;
      e_control = 6'b000110;
      mem_control = 0;
    end

    JMP : begin
      w_control = 0;
      e_control = 6'b001100;
      mem_control = 0;
    end

    LD : begin
      w_control = 1;
      e_control = 6'b000110;
      mem_control = 0;
    end

    LDR : begin
      w_control = 1;
      e_control = 6'b001000;
      mem_control = 0;
    end

    LDI : begin
      w_control = 1;
      e_control = 6'b000110;
      mem_control = 1;
    end

    LEA : begin
      w_control = 2;
      e_control = 6'b000110;
      mem_control = 0;
    end

    ST : begin
      w_control = 0;
      e_control = 6'b000110;
      mem_control = 0;
    end

    STR : begin
      w_control = 0;
      e_control = 6'b001000;
      mem_control = 0;
    end

    STI : begin
      w_control = 0;
      e_control = 6'b000110;
      mem_control = 1;
    end

  endcase

  return (0);
endfunction

