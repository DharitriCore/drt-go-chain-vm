(module $contract_chosen_module_name
  (type (;0;) (func))
  (func $contract_chosen_function_name (type 0)
    unreachable)
  (func $init (type 0)
    call $contract_chosen_function_name)
  (memory (;0;) 1)
  (export "memory" (memory 0))
  (export "init" (func $init)))
