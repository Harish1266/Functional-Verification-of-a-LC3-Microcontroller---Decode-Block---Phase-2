#-------------------------------------------------------
# Project Makefile for ECE748 Decode Testbench
#-------------------------------------------------------

export ECE748_PROJECT_HOME ?= $(PWD)/../../..

include $(ECE748_PROJECT_HOME)/verification_ip/interface_packages/decode_in_pkg/Makefile
include $(ECE748_PROJECT_HOME)/project_benches/decode/tb/tests/decode_test_pkg/Makefile
include $(ECE748_PROJECT_HOME)/verification_ip/interface_packages/decode_out_pkg/Makefile
include $(ECE748_PROJECT_HOME)/verification_ip/environment_packages/decode_env_pkg/Makefile

clean:
	rm design.bin
	rm -rf qrun.out
	rm -rf .visualizer
	rm qwave.db
	rm run.log

comp_RTL:
	vlog ../rtl/LC3_veloce_encrypted/Controller_Pipeline.v
	vlog ../rtl/LC3_veloce_encrypted/data_defs.v
	vlog ../rtl/LC3_veloce_encrypted/Decode_Pipelined.v
	vlog ../rtl/LC3_veloce_encrypted/Execute.v
	vlog ../rtl/LC3_veloce_encrypted/Fetch.v
	vlog ../rtl/LC3_veloce_encrypted/Mem_Access.v
	vlog ../rtl/LC3_veloce_encrypted/TopLevelLC3.v
	vlog ../rtl/LC3_veloce_encrypted/WriteBack.v

comp_bench: comp_decode_in_pkg comp_decode_test_pkg comp_decode_out_pkg comp_decode_env_pkg
	vlog -sv ../tb/testbench/hvl_top.sv
	vlog -sv ../tb/testbench/hdl_top.sv

optimize:
	vopt +cover=bcefsx +acc hvl_top -o optimized_debug_top_tb

compile: comp_RTL comp_bench optimize

simulate:
	vsim  -i -classdebug -msgmode both -do "set NoQuitOnFinish 1; run 0; do viswave.do; run -all" optimized_debug_top_tb

p2_debug:
	qrun -64 -gui -visualizer -onfinish stop \
	-l run.log \
	-f p2_filelist.f \
	-do "set IterationLimit 140000; set NoQuitOnFinish 1; run 0; do Wave1.do; run -all; coverage report;" \
	+UVM_TESTNAME=test_top \
	-debug,livesim \
	-qwavedb=+signal+transaction+memory=1024+report+parameter+class+assertion+uvm_schematic+msg+classmemory=1024+statictaskfunc \
	-top hvl_top \
	-cover bcesf \
	-coverage
