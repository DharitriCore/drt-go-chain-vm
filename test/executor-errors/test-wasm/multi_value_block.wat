(module
  (type (;0;) (func (result i32 i32)))
  (type (;1;) (func))
  (func (;0;) (type 1)
    block (result i32 i32)  ;; label = @1
      i32.const 1
      i32.const 2
    end
    drop
    drop)
  (memory (;0;) 1)
  (export "memory" (memory 0))
  (export "init" (func 0)))
