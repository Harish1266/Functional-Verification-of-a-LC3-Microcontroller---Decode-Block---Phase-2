class test_top extends uvm_test;
  `uvm_component_utils(test_top)

  decode_environment env;
  decode_env_configuration env_cfg;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    env = decode_environment::type_id::create("env", this);
    env_cfg = decode_env_configuration::type_id::create("env_cfg");

    if (!uvm_config_db#(virtual decode_in_if)::get(this, "", "in_vif", env_cfg.in_vif))
      `uvm_warning("NOVIF", "in_vif not found in config DB");
    if (!uvm_config_db#(virtual decode_out_if)::get(this, "", "out_vif", env_cfg.out_vif))
      `uvm_warning("NOVIF", "out_vif not found in config DB");

    env_cfg.initialize("*", "decode_in_if", "decode_out_if", UVM_ACTIVE, UVM_PASSIVE);
    uvm_config_db#(decode_env_configuration)::set(this, "*", "env_cfg", env_cfg);
  endfunction

  task run_phase(uvm_phase phase);

    decode_in_random_sequence seq;

    phase.raise_objection(this);
    `uvm_info("TEST", "Starting decode_in random sequences...", UVM_LOW)

    for (int i = 0; i < 52; i++) begin
        seq = decode_in_random_sequence::type_id::create($sformatf("seq_%0d", i));
        seq.start(env.in_agn.sequencer);
    end

    phase.drop_objection(this);
    `uvm_info("TEST", "Completed all sequences.", UVM_LOW)
   endtask
endclass
