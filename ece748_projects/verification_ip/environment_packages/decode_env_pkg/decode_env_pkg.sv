package decode_env_pkg;
	
	import uvm_pkg::*; `include "uvm_macros.svh"
	import decode_in_pkg::*;
	import decode_out_pkg::*;

	`uvm_analysis_imp_decl(_in)
    `uvm_analysis_imp_decl(_out)
	`uvm_analysis_imp_decl(_predicted)
	`uvm_analysis_imp_decl(_actual)

	`include "src/decode_env_configuration.svh"
	`include "src/decode_scoreboard.svh"

	`include "src/decode_model.svh"

	`include "src/decode_predictor.svh"
	`include "src/decode_environment.svh"


endpackage : decode_env_pkg

