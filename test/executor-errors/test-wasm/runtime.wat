(module
  (type (;0;) (func (param i32 i32)))
  (type (;1;) (func))
  (import "env" "signalError" (func (;0;) (type 0)))
  (func (;1;) (type 1))
  (func (;2;) (type 1))
  (func (;3;) (type 1)
    unreachable)
  (func (;4;) (type 1)
    i32.const 1
    i32.const 0
    i32.div_u
    drop)
  (func (;5;) (type 1)
    i32.const 70000
    i32.load
    drop)
  (func (;6;) (type 1)
    loop  ;; label = @1
      br 0 (;@1;)
    end)
  (func (;7;) (type 1)
    call 7)
  (func (;8;) (type 1)
    call 7)
  (func (;9;) (type 1)
    i32.const 0
    i32.const 12
    call 0)
  (memory (;0;) 1)
  (export "memory" (memory 0))
  (export "init" (func 1))
  (export "ok" (func 2))
  (export "trap_unreachable" (func 3))
  (export "trap_div_zero" (func 4))
  (export "trap_out_of_bounds" (func 5))
  (export "infinite_loop" (func 6))
  (export "deep_recursion" (func 8))
  (export "signal_error" (func 9))
  (data (;0;) (i32.const 0) "custom error"))
