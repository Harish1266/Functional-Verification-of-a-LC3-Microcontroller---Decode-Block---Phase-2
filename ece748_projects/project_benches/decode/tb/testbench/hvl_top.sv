module hvl_top;

    import uvm_pkg::*;
    import decode_test_pkg::*;
    import decode_in_pkg::*;
    import decode_out_pkg::*;

    hdl_top dut_top();

    initial begin
        run_test("test_top");
    end
    
endmodule
