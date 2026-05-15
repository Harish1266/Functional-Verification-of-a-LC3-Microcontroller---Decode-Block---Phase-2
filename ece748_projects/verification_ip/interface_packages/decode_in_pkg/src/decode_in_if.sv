interface decode_in_if
(
	input logic clk,
    input logic reset
);

logic enable_decode;
logic [15:0] dout;
logic [15:0] npc_in;

logic [1:0] W_control;
logic [5:0] E_control;
logic [15:0] IR;
logic [15:0] npc_out;
logic Mem_control;

modport initiator (output dout, npc_in, enable_decode,
                   input clk, reset);

modport responder (input IR, npc_out, E_control, W_control,
                   input dout, npc_in, enable_decode,
                   input clk, reset);

endinterface