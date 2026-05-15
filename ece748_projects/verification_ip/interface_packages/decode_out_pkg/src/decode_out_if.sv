interface decode_out_if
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

modport initiator (output IR, npc_out, W_control, E_control, Mem_control,
		   input clk, reset, enable_decode);

modport responder (input IR, npc_out, W_control, E_control, Mem_control, clk, reset, enable_decode);

endinterface
