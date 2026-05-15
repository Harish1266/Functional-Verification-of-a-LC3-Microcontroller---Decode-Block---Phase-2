module hdl_top;
    import uvm_pkg::*;
    import decode_in_pkg::*;
    import decode_out_pkg::*;

    logic clock = 0;
    logic rst;

    decode_in_if bus(.clk(clock), .reset(rst));
    decode_out_if out_bus(.clk(clock), .reset(rst));

    decode_in_monitor_bfm decode_pkg_in_mon_bfm(bus);
    decode_in_driver_bfm  decode_pkg_in_driver_bfm(bus);

    decode_out_monitor_bfm decode_pkg_out_mon_bfm(out_bus);

    Decode dut(
        .clock(bus.clk),
        .reset(bus.reset),
        .enable_decode(bus.enable_decode),
        .dout(bus.dout),
        .E_Control(out_bus.E_control),
        .npc_in(bus.npc_in),
        .Mem_Control(out_bus.Mem_control),
        .W_Control(out_bus.W_control),
        .IR(out_bus.IR),
        .npc_out(out_bus.npc_out)
    );

    initial forever #5 clock = ~clock;

    initial begin
        rst = 1;
        #10 rst = 0;
    end

    initial begin
        uvm_config_db#(virtual decode_in_monitor_bfm)::set(null, "*", "monitor_bfm", decode_pkg_in_mon_bfm);
        uvm_config_db#(virtual decode_in_driver_bfm)::set(null, "*", "driver_bfm", decode_pkg_in_driver_bfm);
        uvm_config_db#(virtual decode_out_monitor_bfm)::set(null, "*", "out_monitor_bfm", decode_pkg_out_mon_bfm);

        uvm_config_db#(virtual decode_in_if)::set(null, "*", "in_vif", bus);
        uvm_config_db#(virtual decode_out_if)::set(null, "*", "out_vif", out_bus);
    end

   
endmodule
