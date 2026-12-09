(module
  (type (;0;) (func (param i32 i32 i32) (result i32)))
  (type (;1;) (func (param i32 i32) (result i32)))
  (type (;2;) (func (param i32 i32 i32 i32)))
  (type (;3;) (func (param i32) (result i32)))
  (type (;4;) (func (param i32 i32)))
  (type (;5;) (func (param i32 i32) (result i64)))
  (type (;6;) (func (param i32 i32 i32 i32) (result i32)))
  (type (;7;) (func (result i32)))
  (type (;8;) (func (param i64) (result i32)))
  (type (;9;) (func (param i32)))
  (type (;10;) (func (param i32 i32 i64) (result i32)))
  (type (;11;) (func (param i32 i32 i32)))
  (type (;12;) (func))
  (type (;13;) (func (param i32 i32 i32 i32 i32) (result i32)))
  (type (;14;) (func (param i32 i32 i32 i32 i32)))
  (import "env" "signalError" (func $signalError (type 4)))
  (import "env" "int64storageLoad" (func $int64storageLoad (type 5)))
  (import "env" "storageStore" (func $storageStore (type 6)))
  (import "env" "storageLoadLength" (func $storageLoadLength (type 1)))
  (import "env" "getNumArguments" (func $getNumArguments (type 7)))
  (import "env" "bigIntNew" (func $bigIntNew (type 8)))
  (import "env" "bigIntGetCallValue" (func $bigIntGetCallValue (type 9)))
  (import "env" "bigIntStorageStoreUnsigned" (func $bigIntStorageStoreUnsigned (type 0)))
  (import "env" "int64storageStore" (func $int64storageStore (type 10)))
  (import "env" "bigIntCmp" (func $bigIntCmp (type 1)))
  (import "env" "getArgumentLength" (func $getArgumentLength (type 3)))
  (import "env" "getArgument" (func $getArgument (type 1)))
  (func $_ZN11numbat_wasm13ContractIOApi22signal_esd_light_error17h5aad63b4a7c11c3fE (type 4) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 2
    i64.const 1
    i64.store
    local.get 2
    i32.const 1048892
    i32.const 30
    call $_ZN5alloc3vec12Vec$LT$T$GT$17extend_from_slice17h885ec418d81f8f57E
    local.get 2
    i32.const 1048622
    i32.const 2
    call $_ZN5alloc3vec12Vec$LT$T$GT$17extend_from_slice17h885ec418d81f8f57E
    local.get 2
    i32.const 1048922
    i32.const 3
    call $_ZN5alloc3vec12Vec$LT$T$GT$17extend_from_slice17h885ec418d81f8f57E
    local.get 2
    i32.const 1048624
    i32.const 3
    call $_ZN5alloc3vec12Vec$LT$T$GT$17extend_from_slice17h885ec418d81f8f57E
    local.get 2
    local.get 0
    local.get 1
    call $_ZN5alloc3vec12Vec$LT$T$GT$17extend_from_slice17h885ec418d81f8f57E
    local.get 2
    i32.load
    local.get 2
    i32.load offset=8
    call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$12signal_error17hb4d72fb69486f18cE
    unreachable)
  (func $_ZN5alloc3vec12Vec$LT$T$GT$17extend_from_slice17h885ec418d81f8f57E (type 11) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 4
          local.get 0
          i32.load offset=8
          local.tee 5
          i32.sub
          local.get 2
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          local.get 2
          i32.add
          local.tee 6
          local.get 5
          i32.lt_u
          br_if 1 (;@2;)
          local.get 4
          i32.const 1
          i32.shl
          local.tee 5
          local.get 6
          local.get 5
          local.get 6
          i32.gt_u
          select
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              br_if 0 (;@5;)
              local.get 3
              i32.const 8
              i32.add
              local.get 5
              call $_ZN62_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..AllocRef$GT$5alloc17h623d5b51e8dfa69cE.85
              local.get 3
              i32.load offset=8
              local.tee 6
              i32.eqz
              br_if 4 (;@1;)
              local.get 3
              i32.load offset=12
              local.set 4
              br 1 (;@4;)
            end
            local.get 0
            i32.load
            local.set 6
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                local.get 4
                i32.eq
                local.tee 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                i32.const 0
                local.get 7
                select
                local.set 6
                br 1 (;@5;)
              end
              local.get 6
              local.get 4
              i32.const 1
              local.get 5
              call $__rust_realloc
              local.set 6
              local.get 5
              local.set 4
            end
            local.get 6
            i32.eqz
            br_if 3 (;@1;)
          end
          local.get 0
          local.get 4
          i32.store offset=4
          local.get 0
          local.get 6
          i32.store
        end
        local.get 0
        i32.load
        local.get 0
        i32.load offset=8
        local.tee 4
        i32.add
        local.get 1
        local.get 2
        call $memcpy
        drop
        local.get 0
        local.get 4
        local.get 2
        i32.add
        i32.store offset=8
        local.get 3
        i32.const 16
        i32.add
        global.set 0
        return
      end
      call $_ZN5alloc7raw_vec17capacity_overflow17hcf310d98621fb430E
      unreachable
    end
    call $_ZN5alloc5alloc18handle_alloc_error17h51cb9237ca3f54cfE
    unreachable)
  (func $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$12signal_error17hb4d72fb69486f18cE (type 4) (param i32 i32)
    local.get 0
    local.get 1
    call $_ZN16numbat_wasm_node9ext_error12signal_error17h8b8c33102e27df70E
    unreachable)
  (func $_ZN11numbat_wasm9esd_light8codec_de22decode_from_byte_slice17h57734fb83c804aefE (type 11) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    local.get 2
    call $_ZN5alloc5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6to_vec17he1dd821cd45286a7E
    local.get 0
    i32.const 12
    i32.add
    local.get 3
    i32.const 8
    i32.add
    i32.load
    i32.store
    local.get 0
    local.get 3
    i64.load
    i64.store offset=4 align=4
    local.get 0
    i32.const 0
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  (func $_ZN5alloc5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6to_vec17he1dd821cd45286a7E (type 11) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 8
    i32.add
    local.get 2
    call $_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$11allocate_in17h1b043b23d3cdc5e0E
    local.get 3
    i32.const 0
    i32.store offset=24
    local.get 3
    local.get 3
    i64.load offset=8
    i64.store offset=16
    local.get 3
    i32.const 16
    i32.add
    local.get 1
    local.get 2
    call $_ZN5alloc3vec12Vec$LT$T$GT$17extend_from_slice17h885ec418d81f8f57E
    local.get 0
    i32.const 8
    i32.add
    local.get 3
    i32.load offset=24
    i32.store
    local.get 0
    local.get 3
    i64.load offset=16
    i64.store align=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  (func $_ZN16numbat_wasm_node9ext_error12signal_error17h8b8c33102e27df70E (type 4) (param i32 i32)
    local.get 0
    local.get 1
    call $signalError
    unreachable)
  (func $_ZN4core3ptr13drop_in_place17hbaca6dd90d4fc6e9E (type 9) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=8
    i32.const 12
    i32.mul
    local.set 1
    local.get 0
    i32.load
    local.set 2
    block  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.const -12
        i32.add
        local.set 1
        local.get 2
        call $_ZN4core3ptr13drop_in_place17hbb6d7e8c79d071d3E
        local.get 2
        i32.const 12
        i32.add
        local.set 2
        br 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 12
      i32.mul
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.const 4
      call $__rust_dealloc
    end)
  (func $_ZN4core3ptr13drop_in_place17hbb6d7e8c79d071d3E (type 9) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.get 1
      i32.const 1
      call $__rust_dealloc
    end)
  (func $__rust_dealloc (type 11) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    call $__rg_dealloc)
  (func $_ZN4core4iter5range101_$LT$impl$u20$core..iter..traits..iterator..Iterator$u20$for$u20$core..ops..range..Range$LT$A$GT$$GT$4next17hf1a1bbd091bde304E (type 4) (param i32 i32)
    (local i32 i32 i32)
    i32.const 0
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 3
      local.get 1
      i32.load offset=4
      i32.ge_u
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.add
      local.tee 4
      local.get 3
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 4
      i32.store
      i32.const 1
      local.set 2
    end
    local.get 0
    local.get 3
    i32.store offset=4
    local.get 0
    local.get 2
    i32.store)
  (func $_ZN5alloc3vec12Vec$LT$T$GT$13with_capacity17hb78980d83d5ab125E (type 4) (param i32 i32)
    (local i32 i64 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i64.extend_i32_u
          i64.const 12
          i64.mul
          local.tee 3
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          br_if 0 (;@3;)
          local.get 3
          i32.wrap_i64
          local.tee 1
          i32.const -1
          i32.le_s
          br_if 1 (;@2;)
          local.get 2
          i32.const 8
          i32.add
          local.get 1
          i32.const 4
          call $_ZN62_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..AllocRef$GT$5alloc17h623d5b51e8dfa69cE
          local.get 2
          i32.load offset=8
          local.tee 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=12
          local.set 4
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 0
          local.get 1
          i32.store
          local.get 0
          local.get 4
          i32.const 12
          i32.div_u
          i32.store offset=4
          local.get 2
          i32.const 16
          i32.add
          global.set 0
          return
        end
        call $_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$11allocate_in28_$u7b$$u7b$closure$u7d$$u7d$17hed14c48eaf6b3a83E
        unreachable
      end
      call $_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$11allocate_in28_$u7b$$u7b$closure$u7d$$u7d$17h776bf0053a687668E
      unreachable
    end
    call $_ZN5alloc5alloc18handle_alloc_error17h51cb9237ca3f54cfE
    unreachable)
  (func $_ZN62_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..AllocRef$GT$5alloc17h623d5b51e8dfa69cE (type 11) (param i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
        br 1 (;@1;)
      end
      local.get 1
      local.get 2
      call $__rust_alloc
      local.set 2
    end
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 2
    i32.store)
  (func $_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$11allocate_in28_$u7b$$u7b$closure$u7d$$u7d$17hed14c48eaf6b3a83E (type 12)
    call $_ZN5alloc7raw_vec17capacity_overflow17hcf310d98621fb430E
    unreachable)
  (func $_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$11allocate_in28_$u7b$$u7b$closure$u7d$$u7d$17h776bf0053a687668E (type 12)
    call $_ZN5alloc7raw_vec17capacity_overflow17hcf310d98621fb430E
    unreachable)
  (func $_ZN5alloc5alloc18handle_alloc_error17h51cb9237ca3f54cfE (type 12)
    call $rust_oom
    unreachable)
  (func $_ZN5alloc3vec12Vec$LT$T$GT$4push17h366b61e4a58aa827E (type 4) (param i32 i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 3
        local.get 0
        i32.load offset=4
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.set 4
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 1
          i32.add
          local.tee 4
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
          local.get 3
          i32.const 1
          i32.shl
          local.tee 5
          local.get 4
          local.get 5
          local.get 4
          i32.gt_u
          select
          i64.extend_i32_u
          i64.const 12
          i64.mul
          local.tee 6
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          br_if 0 (;@3;)
          local.get 6
          i32.wrap_i64
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load
              i32.const 0
              local.get 3
              select
              local.tee 4
              br_if 0 (;@5;)
              local.get 2
              local.get 5
              i32.const 4
              call $_ZN62_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..AllocRef$GT$5alloc17h623d5b51e8dfa69cE
              local.get 2
              i32.load
              local.tee 4
              i32.eqz
              br_if 3 (;@2;)
              local.get 2
              i32.load offset=4
              local.set 5
              br 1 (;@4;)
            end
            local.get 3
            i32.const 12
            i32.mul
            local.tee 3
            local.get 5
            i32.eq
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 3
              i32.const 4
              local.get 5
              call $__rust_realloc
              local.tee 4
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 2
            i32.const 8
            i32.add
            local.get 5
            i32.const 4
            call $_ZN62_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..AllocRef$GT$5alloc17h623d5b51e8dfa69cE
            local.get 2
            i32.load offset=8
            local.tee 4
            i32.eqz
            br_if 2 (;@2;)
            local.get 2
            i32.load offset=12
            local.set 5
          end
          local.get 0
          local.get 4
          i32.store
          local.get 0
          local.get 5
          i32.const 12
          i32.div_u
          i32.store offset=4
          local.get 0
          i32.load offset=8
          local.set 3
          br 2 (;@1;)
        end
        call $_ZN5alloc7raw_vec17capacity_overflow17hcf310d98621fb430E
        unreachable
      end
      call $_ZN5alloc5alloc18handle_alloc_error17h51cb9237ca3f54cfE
      unreachable
    end
    local.get 4
    local.get 3
    i32.const 12
    i32.mul
    i32.add
    local.tee 3
    local.get 1
    i64.load align=4
    i64.store align=4
    local.get 3
    i32.const 8
    i32.add
    local.get 1
    i32.const 8
    i32.add
    i32.load
    i32.store
    local.get 0
    local.get 0
    i32.load offset=8
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  (func $__rust_realloc (type 6) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $__rg_realloc)
  (func $_ZN5alloc7raw_vec17capacity_overflow17hcf310d98621fb430E (type 12)
    call $_ZN4core9panicking5panic17h006470e608bed950E
    unreachable)
  (func $_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$11allocate_in17h1b043b23d3cdc5e0E (type 4) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const -1
        i32.le_s
        br_if 0 (;@2;)
        local.get 2
        i32.const 8
        i32.add
        local.get 1
        call $_ZN62_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..AllocRef$GT$5alloc17h623d5b51e8dfa69cE.85
        local.get 2
        i32.load offset=8
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=12
        local.set 3
        local.get 0
        local.get 1
        i32.store
        local.get 0
        local.get 3
        i32.store offset=4
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        return
      end
      call $_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$11allocate_in28_$u7b$$u7b$closure$u7d$$u7d$17he2a58a52f4e6ca02E
      unreachable
    end
    call $_ZN5alloc5alloc18handle_alloc_error17h51cb9237ca3f54cfE
    unreachable)
  (func $__rust_alloc (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    call $__rg_alloc)
  (func $_ZN63_$LT$$RF$str$u20$as$u20$numbat_wasm..sc_error..ErrorMessage$GT$18with_message_slice17h8f9a3965494811d8E (type 4) (param i32 i32)
    local.get 0
    local.get 1
    call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$12signal_error17hb4d72fb69486f18cE
    unreachable)
  (func $_ZN63_$LT$$RF$str$u20$as$u20$numbat_wasm..sc_error..ErrorMessage$GT$18with_message_slice17h963e2bdcb693a85cE (type 4) (param i32 i32)
    local.get 0
    local.get 1
    call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$12signal_error17hb4d72fb69486f18cE
    unreachable)
  (func $_ZN63_$LT$$RF$str$u20$as$u20$numbat_wasm..sc_error..ErrorMessage$GT$18with_message_slice17hc7bebdd9e2ce746cE (type 4) (param i32 i32)
    local.get 0
    local.get 1
    call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$12signal_error17hb4d72fb69486f18cE
    unreachable)
  (func $_ZN67_$LT$usize$u20$as$u20$numbat_wasm..esd_light..codec_ser..Encode$GT$13dep_encode_to17hd0e8180d95de17fcE (type 4) (param i32 i32)
    (local i32 i64 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 0
    i64.store offset=8
    local.get 0
    i64.extend_i32_u
    local.set 3
    i32.const 24
    local.set 0
    local.get 2
    i32.const 8
    i32.add
    local.set 4
    block  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.const -8
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        local.get 3
        local.get 0
        i32.const 56
        i32.and
        i64.extend_i32_u
        i64.shr_u
        i64.store8
        local.get 4
        i32.const 1
        i32.add
        local.set 4
        local.get 0
        i32.const -8
        i32.add
        local.set 0
        br 0 (;@2;)
      end
    end
    local.get 1
    local.get 2
    i32.const 8
    i32.add
    i32.const 4
    call $_ZN5alloc3vec12Vec$LT$T$GT$17extend_from_slice17h885ec418d81f8f57E
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  (func $_ZN77_$LT$alloc..vec..Vec$LT$T$GT$$u20$as$u20$core..ops..index..Index$LT$I$GT$$GT$5index17h2322c65e5314b3b5E (type 0) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 3
      local.get 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      local.get 2
      call $_ZN4core9panicking18panic_bounds_check17h95b04dd9865918b6E
      unreachable
    end
    local.get 0
    i32.load
    local.get 1
    i32.const 12
    i32.mul
    i32.add)
  (func $_ZN4core9panicking18panic_bounds_check17h95b04dd9865918b6E (type 11) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 0
    i32.store
    local.get 3
    i32.const 28
    i32.add
    i32.const 2
    i32.store
    local.get 3
    i32.const 44
    i32.add
    i32.const 1
    i32.store
    local.get 3
    i64.const 2
    i64.store offset=12 align=4
    local.get 3
    i32.const 1049112
    i32.store offset=8
    local.get 3
    i32.const 1
    i32.store offset=36
    local.get 3
    local.get 3
    i32.const 32
    i32.add
    i32.store offset=24
    local.get 3
    local.get 3
    i32.store offset=40
    local.get 3
    local.get 3
    i32.const 4
    i32.add
    i32.store offset=32
    local.get 3
    i32.const 8
    i32.add
    local.get 2
    call $_ZN4core9panicking9panic_fmt17h121ecdeb7ea416dfE
    unreachable)
  (func $_ZN163_$LT$auction_mock..storage..AuctionMockStorageImpl$LT$T$C$BigInt$C$BigUint$GT$$u20$as$u20$auction_mock..storage..AuctionMockStorage$LT$T$C$BigInt$C$BigUint$GT$$GT$14_get_num_nodes17h8b25cd587de65702E (type 7) (result i32)
    i32.const 1048641
    i32.const 9
    call $int64storageLoad
    i32.wrap_i64)
  (func $_ZN163_$LT$auction_mock..storage..AuctionMockStorageImpl$LT$T$C$BigInt$C$BigUint$GT$$u20$as$u20$auction_mock..storage..AuctionMockStorage$LT$T$C$BigInt$C$BigUint$GT$$GT$20_set_unStake_bls_key17haba1e9260f025ee6E (type 4) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 1048676
    i32.const 15
    call $_ZN5alloc5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6to_vec17he1dd821cd45286a7E
    local.get 0
    local.get 2
    call $_ZN67_$LT$usize$u20$as$u20$numbat_wasm..esd_light..codec_ser..Encode$GT$13dep_encode_to17hd0e8180d95de17fcE
    local.get 2
    i32.load
    local.get 2
    i32.load offset=8
    local.get 1
    i32.load
    local.get 1
    i32.load offset=8
    call $storageStore
    drop
    local.get 2
    call $_ZN4core3ptr13drop_in_place17hbb6d7e8c79d071d3E
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  (func $_ZN163_$LT$auction_mock..storage..AuctionMockStorageImpl$LT$T$C$BigInt$C$BigUint$GT$$u20$as$u20$auction_mock..storage..AuctionMockStorage$LT$T$C$BigInt$C$BigUint$GT$$GT$19_is_staking_failure17hd809ade6fe29b175E (type 7) (result i32)
    i32.const 1048691
    i32.const 15
    call $storageLoadLength
    i32.const 0
    i32.ne)
  (func $_ZN131_$LT$auction_mock..AuctionMockImpl$LT$T$C$BigInt$C$BigUint$GT$$u20$as$u20$auction_mock..AuctionMock$LT$T$C$BigInt$C$BigUint$GT$$GT$8callback17h749cbb2ce61140e3E (type 12)
    i32.const 1048868
    i32.const 24
    call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$12signal_error17hb4d72fb69486f18cE
    unreachable)
  (func $init (type 12)
    call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$17check_not_payable17h73555974bcee850dE
    block  ;; label = @1
      call $getNumArguments
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1048597
      i32.const 25
      call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$12signal_error17hb4d72fb69486f18cE
      unreachable
    end)
  (func $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$17check_not_payable17h73555974bcee850dE (type 12)
    (local i32)
    i64.const 0
    call $bigIntNew
    local.tee 0
    call $bigIntGetCallValue
    block  ;; label = @1
      local.get 0
      i64.const 0
      call $bigIntNew
      call $bigIntCmp
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      return
    end
    call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$12signal_error17hb4d72fb69486f18cE.121
    unreachable)
  (func $stake (type 12)
    (local i32 i32 i32 i64 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        call $getNumArguments
        local.tee 1
        i32.const 1
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        i32.const 64
        i32.add
        i32.const 0
        call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$16get_argument_vec17h4e1cc18fac7ce4e3E
        block  ;; label = @3
          local.get 0
          i32.load offset=72
          local.tee 2
          i32.const 9
          i32.ge_u
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 2
            br_if 0 (;@4;)
            i64.const 0
            local.set 3
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=64
          local.set 4
          i64.const 0
          local.set 3
          loop  ;; label = @4
            local.get 2
            i32.eqz
            br_if 3 (;@1;)
            local.get 2
            i32.const -1
            i32.add
            local.set 2
            local.get 3
            i64.const 8
            i64.shl
            local.get 4
            i64.load8_u
            i64.or
            local.set 3
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            br 0 (;@4;)
          end
        end
        i32.const 1048576
        i32.const 21
        call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$12signal_error17hb4d72fb69486f18cE
        unreachable
      end
      i32.const 1048597
      i32.const 25
      call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$12signal_error17hb4d72fb69486f18cE
      unreachable
    end
    local.get 0
    i32.const 64
    i32.add
    call $_ZN4core3ptr13drop_in_place17hbb6d7e8c79d071d3E
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i64.const 4294967296
          i64.ge_u
          br_if 0 (;@3;)
          local.get 0
          i32.const 24
          i32.add
          local.get 3
          i32.wrap_i64
          local.tee 5
          i32.const 1
          i32.shl
          call $_ZN5alloc3vec12Vec$LT$T$GT$13with_capacity17hb78980d83d5ab125E
          local.get 0
          local.get 0
          i32.load offset=28
          i32.store offset=44
          local.get 0
          i32.const 0
          i32.store offset=40
          local.get 0
          i32.const 64
          i32.add
          i32.const 4
          i32.or
          local.set 4
          i32.const 1
          local.set 2
          block  ;; label = @4
            loop  ;; label = @5
              local.get 0
              i32.const 16
              i32.add
              local.get 0
              i32.const 40
              i32.add
              call $_ZN4core4iter5range101_$LT$impl$u20$core..iter..traits..iterator..Iterator$u20$for$u20$core..ops..range..Range$LT$A$GT$$GT$4next17hf1a1bbd091bde304E
              block  ;; label = @6
                local.get 0
                i32.load offset=16
                br_if 0 (;@6;)
                i64.const 0
                call $bigIntNew
                local.tee 4
                call $bigIntGetCallValue
                local.get 2
                local.get 1
                i32.ge_s
                br_if 2 (;@4;)
                i32.const 1048597
                i32.const 25
                call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$12signal_error17hb4d72fb69486f18cE
                unreachable
              end
              local.get 1
              local.get 2
              i32.eq
              br_if 3 (;@2;)
              local.get 0
              i32.const 48
              i32.add
              local.get 2
              call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$16get_argument_vec17h4e1cc18fac7ce4e3E
              local.get 0
              i32.const 64
              i32.add
              local.get 0
              i32.load offset=48
              local.get 0
              i32.load offset=56
              call $_ZN11numbat_wasm9esd_light8codec_de22decode_from_byte_slice17h57734fb83c804aefE
              local.get 0
              i32.load offset=64
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              local.get 0
              i32.const 80
              i32.add
              i32.const 8
              i32.add
              local.get 4
              i32.const 8
              i32.add
              i32.load
              i32.store
              local.get 0
              local.get 4
              i64.load align=4
              i64.store offset=80
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              local.get 0
              i32.const 48
              i32.add
              call $_ZN4core3ptr13drop_in_place17hbb6d7e8c79d071d3E
              local.get 0
              i32.const 24
              i32.add
              local.get 0
              i32.const 80
              i32.add
              call $_ZN5alloc3vec12Vec$LT$T$GT$4push17h366b61e4a58aa827E
              br 0 (;@5;)
            end
          end
          local.get 0
          i32.const 80
          i32.add
          i32.const 8
          i32.add
          local.get 0
          i32.const 24
          i32.add
          i32.const 8
          i32.add
          i32.load
          i32.store
          local.get 0
          local.get 0
          i64.load offset=24
          i64.store offset=80
          block  ;; label = @4
            block  ;; label = @5
              call $_ZN163_$LT$auction_mock..storage..AuctionMockStorageImpl$LT$T$C$BigInt$C$BigUint$GT$$u20$as$u20$auction_mock..storage..AuctionMockStorage$LT$T$C$BigInt$C$BigUint$GT$$GT$19_is_staking_failure17hd809ade6fe29b175E
              br_if 0 (;@5;)
              i32.const 1048627
              i32.const 14
              local.get 4
              call $bigIntStorageStoreUnsigned
              drop
              i32.const 1048641
              i32.const 9
              local.get 3
              i64.const 4294967295
              i64.and
              call $int64storageStore
              drop
              local.get 0
              local.get 5
              i32.store offset=52
              local.get 0
              i32.const 0
              i32.store offset=48
              loop  ;; label = @6
                local.get 0
                local.get 0
                i32.const 48
                i32.add
                call $_ZN4core4iter5range101_$LT$impl$u20$core..iter..traits..iterator..Iterator$u20$for$u20$core..ops..range..Range$LT$A$GT$$GT$4next17hf1a1bbd091bde304E
                local.get 0
                i32.load
                i32.eqz
                br_if 2 (;@4;)
                local.get 0
                i32.const 80
                i32.add
                local.get 0
                i32.load offset=4
                local.tee 2
                i32.const 1
                i32.shl
                local.tee 1
                i32.const 1048756
                call $_ZN77_$LT$alloc..vec..Vec$LT$T$GT$$u20$as$u20$core..ops..index..Index$LT$I$GT$$GT$5index17h2322c65e5314b3b5E
                local.set 4
                local.get 0
                i32.const 64
                i32.add
                i32.const 1048650
                i32.const 13
                call $_ZN5alloc5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6to_vec17he1dd821cd45286a7E
                local.get 2
                local.get 0
                i32.const 64
                i32.add
                call $_ZN67_$LT$usize$u20$as$u20$numbat_wasm..esd_light..codec_ser..Encode$GT$13dep_encode_to17hd0e8180d95de17fcE
                local.get 0
                i32.load offset=64
                local.get 0
                i32.load offset=72
                local.get 4
                i32.load
                local.get 4
                i32.load offset=8
                call $storageStore
                drop
                local.get 0
                i32.const 64
                i32.add
                call $_ZN4core3ptr13drop_in_place17hbb6d7e8c79d071d3E
                local.get 0
                i32.const 80
                i32.add
                local.get 1
                i32.const 1
                i32.or
                i32.const 1048772
                call $_ZN77_$LT$alloc..vec..Vec$LT$T$GT$$u20$as$u20$core..ops..index..Index$LT$I$GT$$GT$5index17h2322c65e5314b3b5E
                local.set 4
                local.get 0
                i32.const 64
                i32.add
                i32.const 1048663
                i32.const 13
                call $_ZN5alloc5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6to_vec17he1dd821cd45286a7E
                local.get 2
                local.get 0
                i32.const 64
                i32.add
                call $_ZN67_$LT$usize$u20$as$u20$numbat_wasm..esd_light..codec_ser..Encode$GT$13dep_encode_to17hd0e8180d95de17fcE
                local.get 0
                i32.load offset=64
                local.get 0
                i32.load offset=72
                local.get 4
                i32.load
                local.get 4
                i32.load offset=8
                call $storageStore
                drop
                local.get 0
                i32.const 64
                i32.add
                call $_ZN4core3ptr13drop_in_place17hbb6d7e8c79d071d3E
                br 0 (;@6;)
              end
            end
            local.get 0
            i32.const 80
            i32.add
            call $_ZN4core3ptr13drop_in_place17hbaca6dd90d4fc6e9E
            i32.const 1048706
            i32.const 39
            call $_ZN63_$LT$$RF$str$u20$as$u20$numbat_wasm..sc_error..ErrorMessage$GT$18with_message_slice17h8f9a3965494811d8E
            unreachable
          end
          local.get 0
          i32.const 80
          i32.add
          call $_ZN4core3ptr13drop_in_place17hbaca6dd90d4fc6e9E
          local.get 0
          i32.const 96
          i32.add
          global.set 0
          return
        end
        i32.const 1048576
        i32.const 21
        call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$12signal_error17hb4d72fb69486f18cE
        unreachable
      end
      i32.const 1048597
      i32.const 25
      call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$12signal_error17hb4d72fb69486f18cE
      unreachable
    end
    local.get 0
    i32.const 80
    i32.add
    i32.const 8
    i32.add
    local.get 4
    i32.const 8
    i32.add
    i32.load
    i32.store
    local.get 0
    local.get 4
    i64.load align=4
    i64.store offset=80
    local.get 0
    i32.const 8
    i32.add
    local.get 0
    i32.const 80
    i32.add
    call $_ZN11numbat_wasm9esd_light9codec_err11DecodeError13message_bytes17h2e3f16713f4af2e4E
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=12
    call $_ZN11numbat_wasm13ContractIOApi22signal_esd_light_error17h5aad63b4a7c11c3fE
    unreachable)
  (func $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$16get_argument_vec17h4e1cc18fac7ce4e3E (type 4) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    call $getArgumentLength
    local.tee 3
    call $_ZN5alloc3vec12Vec$LT$T$GT$13with_capacity17h9e470279c4edb566E
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 1
    local.get 2
    i32.load
    call $getArgument
    drop
    local.get 0
    i32.const 8
    i32.add
    local.get 2
    i32.load offset=8
    i32.store
    local.get 0
    local.get 2
    i64.load
    i64.store align=4
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  (func $_ZN11numbat_wasm9esd_light9codec_err11DecodeError13message_bytes17h2e3f16713f4af2e4E (type 4) (param i32 i32)
    (local i32 i32)
    i32.const 1049508
    local.set 2
    i32.const 15
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load
              br_table 4 (;@1;) 1 (;@4;) 2 (;@3;) 3 (;@2;) 0 (;@5;) 4 (;@1;)
            end
            local.get 1
            i32.const 8
            i32.add
            i32.load
            local.set 3
            local.get 1
            i32.load offset=4
            local.set 2
            br 3 (;@1;)
          end
          i32.const 1049494
          local.set 2
          i32.const 14
          local.set 3
          br 2 (;@1;)
        end
        i32.const 1049481
        local.set 2
        i32.const 13
        local.set 3
        br 1 (;@1;)
      end
      i32.const 1049460
      local.set 2
      i32.const 21
      local.set 3
    end
    local.get 0
    local.get 3
    i32.store offset=4
    local.get 0
    local.get 2
    i32.store)
  (func $unStake (type 12)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 0
    global.set 0
    call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$17check_not_payable17h73555974bcee850dE
    local.get 0
    i32.const 16
    i32.add
    call $getNumArguments
    local.tee 1
    call $_ZN5alloc3vec12Vec$LT$T$GT$13with_capacity17hb78980d83d5ab125E
    local.get 0
    i32.const 48
    i32.add
    i32.const 4
    i32.or
    local.set 2
    i32.const 0
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            local.get 3
            local.get 1
            i32.ge_s
            br_if 1 (;@3;)
            local.get 0
            i32.const 32
            i32.add
            local.get 3
            call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$16get_argument_vec17h4e1cc18fac7ce4e3E
            local.get 0
            i32.const 48
            i32.add
            local.get 0
            i32.load offset=32
            local.get 0
            i32.load offset=40
            call $_ZN11numbat_wasm9esd_light8codec_de22decode_from_byte_slice17h57734fb83c804aefE
            local.get 0
            i32.load offset=48
            i32.const 1
            i32.eq
            br_if 2 (;@2;)
            local.get 0
            i32.const 64
            i32.add
            i32.const 8
            i32.add
            local.get 2
            i32.const 8
            i32.add
            i32.load
            i32.store
            local.get 0
            local.get 2
            i64.load align=4
            i64.store offset=64
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 0
            i32.const 32
            i32.add
            call $_ZN4core3ptr13drop_in_place17hbb6d7e8c79d071d3E
            local.get 0
            i32.const 16
            i32.add
            local.get 0
            i32.const 64
            i32.add
            call $_ZN5alloc3vec12Vec$LT$T$GT$4push17h366b61e4a58aa827E
            br 0 (;@4;)
          end
        end
        local.get 0
        i32.const 48
        i32.add
        i32.const 8
        i32.add
        local.get 0
        i32.const 16
        i32.add
        i32.const 8
        i32.add
        i32.load
        i32.store
        local.get 0
        local.get 0
        i64.load offset=16
        i64.store offset=48
        block  ;; label = @3
          call $_ZN163_$LT$auction_mock..storage..AuctionMockStorageImpl$LT$T$C$BigInt$C$BigUint$GT$$u20$as$u20$auction_mock..storage..AuctionMockStorage$LT$T$C$BigInt$C$BigUint$GT$$GT$19_is_staking_failure17hd809ade6fe29b175E
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1048706
          local.set 3
          i32.const 39
          local.set 2
          br 2 (;@1;)
        end
        block  ;; label = @3
          call $_ZN163_$LT$auction_mock..storage..AuctionMockStorageImpl$LT$T$C$BigInt$C$BigUint$GT$$u20$as$u20$auction_mock..storage..AuctionMockStorage$LT$T$C$BigInt$C$BigUint$GT$$GT$14_get_num_nodes17h8b25cd587de65702E
          local.tee 3
          local.get 0
          i32.load offset=56
          i32.eq
          br_if 0 (;@3;)
          i32.const 1048788
          local.set 3
          i32.const 47
          local.set 2
          br 2 (;@1;)
        end
        local.get 0
        local.get 3
        i32.store offset=68
        local.get 0
        i32.const 0
        i32.store offset=64
        block  ;; label = @3
          loop  ;; label = @4
            local.get 0
            i32.const 8
            i32.add
            local.get 0
            i32.const 64
            i32.add
            call $_ZN4core4iter5range101_$LT$impl$u20$core..iter..traits..iterator..Iterator$u20$for$u20$core..ops..range..Range$LT$A$GT$$GT$4next17hf1a1bbd091bde304E
            local.get 0
            i32.load offset=8
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=12
            local.tee 3
            local.get 0
            i32.const 48
            i32.add
            local.get 3
            i32.const 1048836
            call $_ZN77_$LT$alloc..vec..Vec$LT$T$GT$$u20$as$u20$core..ops..index..Index$LT$I$GT$$GT$5index17h2322c65e5314b3b5E
            call $_ZN163_$LT$auction_mock..storage..AuctionMockStorageImpl$LT$T$C$BigInt$C$BigUint$GT$$u20$as$u20$auction_mock..storage..AuctionMockStorage$LT$T$C$BigInt$C$BigUint$GT$$GT$20_set_unStake_bls_key17haba1e9260f025ee6E
            br 0 (;@4;)
          end
        end
        local.get 0
        i32.const 48
        i32.add
        call $_ZN4core3ptr13drop_in_place17hbaca6dd90d4fc6e9E
        local.get 0
        i32.const 80
        i32.add
        global.set 0
        return
      end
      local.get 0
      i32.const 64
      i32.add
      i32.const 8
      i32.add
      local.get 2
      i32.const 8
      i32.add
      i32.load
      i32.store
      local.get 0
      local.get 2
      i64.load align=4
      i64.store offset=64
      local.get 0
      local.get 0
      i32.const 64
      i32.add
      call $_ZN11numbat_wasm9esd_light9codec_err11DecodeError13message_bytes17h2e3f16713f4af2e4E
      local.get 0
      i32.load
      local.get 0
      i32.load offset=4
      call $_ZN11numbat_wasm13ContractIOApi22signal_esd_light_error17h5aad63b4a7c11c3fE
      unreachable
    end
    local.get 0
    i32.const 48
    i32.add
    call $_ZN4core3ptr13drop_in_place17hbaca6dd90d4fc6e9E
    local.get 3
    local.get 2
    call $_ZN63_$LT$$RF$str$u20$as$u20$numbat_wasm..sc_error..ErrorMessage$GT$18with_message_slice17hc7bebdd9e2ce746cE
    unreachable)
  (func $unBond (type 12)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 0
    global.set 0
    call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$17check_not_payable17h73555974bcee850dE
    local.get 0
    i32.const 16
    i32.add
    call $getNumArguments
    local.tee 1
    call $_ZN5alloc3vec12Vec$LT$T$GT$13with_capacity17hb78980d83d5ab125E
    local.get 0
    i32.const 48
    i32.add
    i32.const 4
    i32.or
    local.set 2
    i32.const 0
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            local.get 3
            local.get 1
            i32.ge_s
            br_if 1 (;@3;)
            local.get 0
            i32.const 32
            i32.add
            local.get 3
            call $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$16get_argument_vec17h4e1cc18fac7ce4e3E
            local.get 0
            i32.const 48
            i32.add
            local.get 0
            i32.load offset=32
            local.get 0
            i32.load offset=40
            call $_ZN11numbat_wasm9esd_light8codec_de22decode_from_byte_slice17h57734fb83c804aefE
            local.get 0
            i32.load offset=48
            i32.const 1
            i32.eq
            br_if 2 (;@2;)
            local.get 0
            i32.const 64
            i32.add
            i32.const 8
            i32.add
            local.get 2
            i32.const 8
            i32.add
            i32.load
            i32.store
            local.get 0
            local.get 2
            i64.load align=4
            i64.store offset=64
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 0
            i32.const 32
            i32.add
            call $_ZN4core3ptr13drop_in_place17hbb6d7e8c79d071d3E
            local.get 0
            i32.const 16
            i32.add
            local.get 0
            i32.const 64
            i32.add
            call $_ZN5alloc3vec12Vec$LT$T$GT$4push17h366b61e4a58aa827E
            br 0 (;@4;)
          end
        end
        local.get 0
        i32.const 48
        i32.add
        i32.const 8
        i32.add
        local.get 0
        i32.const 16
        i32.add
        i32.const 8
        i32.add
        i32.load
        i32.store
        local.get 0
        local.get 0
        i64.load offset=16
        i64.store offset=48
        block  ;; label = @3
          call $_ZN163_$LT$auction_mock..storage..AuctionMockStorageImpl$LT$T$C$BigInt$C$BigUint$GT$$u20$as$u20$auction_mock..storage..AuctionMockStorage$LT$T$C$BigInt$C$BigUint$GT$$GT$19_is_staking_failure17hd809ade6fe29b175E
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1048706
          local.set 3
          i32.const 39
          local.set 2
          br 2 (;@1;)
        end
        block  ;; label = @3
          call $_ZN163_$LT$auction_mock..storage..AuctionMockStorageImpl$LT$T$C$BigInt$C$BigUint$GT$$u20$as$u20$auction_mock..storage..AuctionMockStorage$LT$T$C$BigInt$C$BigUint$GT$$GT$14_get_num_nodes17h8b25cd587de65702E
          local.tee 3
          local.get 0
          i32.load offset=56
          i32.eq
          br_if 0 (;@3;)
          i32.const 1048788
          local.set 3
          i32.const 47
          local.set 2
          br 2 (;@1;)
        end
        local.get 0
        local.get 3
        i32.store offset=68
        local.get 0
        i32.const 0
        i32.store offset=64
        block  ;; label = @3
          loop  ;; label = @4
            local.get 0
            i32.const 8
            i32.add
            local.get 0
            i32.const 64
            i32.add
            call $_ZN4core4iter5range101_$LT$impl$u20$core..iter..traits..iterator..Iterator$u20$for$u20$core..ops..range..Range$LT$A$GT$$GT$4next17hf1a1bbd091bde304E
            local.get 0
            i32.load offset=8
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=12
            local.tee 3
            local.get 0
            i32.const 48
            i32.add
            local.get 3
            i32.const 1048852
            call $_ZN77_$LT$alloc..vec..Vec$LT$T$GT$$u20$as$u20$core..ops..index..Index$LT$I$GT$$GT$5index17h2322c65e5314b3b5E
            call $_ZN163_$LT$auction_mock..storage..AuctionMockStorageImpl$LT$T$C$BigInt$C$BigUint$GT$$u20$as$u20$auction_mock..storage..AuctionMockStorage$LT$T$C$BigInt$C$BigUint$GT$$GT$20_set_unStake_bls_key17haba1e9260f025ee6E
            br 0 (;@4;)
          end
        end
        local.get 0
        i32.const 48
        i32.add
        call $_ZN4core3ptr13drop_in_place17hbaca6dd90d4fc6e9E
        local.get 0
        i32.const 80
        i32.add
        global.set 0
        return
      end
      local.get 0
      i32.const 64
      i32.add
      i32.const 8
      i32.add
      local.get 2
      i32.const 8
      i32.add
      i32.load
      i32.store
      local.get 0
      local.get 2
      i64.load align=4
      i64.store offset=64
      local.get 0
      local.get 0
      i32.const 64
      i32.add
      call $_ZN11numbat_wasm9esd_light9codec_err11DecodeError13message_bytes17h2e3f16713f4af2e4E
      local.get 0
      i32.load
      local.get 0
      i32.load offset=4
      call $_ZN11numbat_wasm13ContractIOApi22signal_esd_light_error17h5aad63b4a7c11c3fE
      unreachable
    end
    local.get 0
    i32.const 48
    i32.add
    call $_ZN4core3ptr13drop_in_place17hbaca6dd90d4fc6e9E
    local.get 3
    local.get 2
    call $_ZN63_$LT$$RF$str$u20$as$u20$numbat_wasm..sc_error..ErrorMessage$GT$18with_message_slice17h963e2bdcb693a85cE
    unreachable)
  (func $callBack (type 12)
    call $_ZN131_$LT$auction_mock..AuctionMockImpl$LT$T$C$BigInt$C$BigUint$GT$$u20$as$u20$auction_mock..AuctionMock$LT$T$C$BigInt$C$BigUint$GT$$GT$8callback17h749cbb2ce61140e3E
    unreachable)
  (func $__rg_alloc (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    call $_ZN72_$LT$wee_alloc..WeeAlloc$u20$as$u20$core..alloc..global..GlobalAlloc$GT$5alloc17hd206abad5cf7a069E)
  (func $__rg_dealloc (type 11) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    call $_ZN72_$LT$wee_alloc..WeeAlloc$u20$as$u20$core..alloc..global..GlobalAlloc$GT$7dealloc17hd74b3c6de83d0a3cE)
  (func $__rg_realloc (type 6) (param i32 i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 3
      local.get 2
      call $_ZN72_$LT$wee_alloc..WeeAlloc$u20$as$u20$core..alloc..global..GlobalAlloc$GT$5alloc17hd206abad5cf7a069E
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 0
      local.get 3
      local.get 1
      local.get 1
      local.get 3
      i32.gt_u
      select
      call $memcpy
      drop
      local.get 0
      local.get 1
      local.get 2
      call $_ZN72_$LT$wee_alloc..WeeAlloc$u20$as$u20$core..alloc..global..GlobalAlloc$GT$7dealloc17hd74b3c6de83d0a3cE
    end
    local.get 4)
  (func $rust_oom (type 12)
    i32.const 1049577
    i32.const 16
    call $_ZN16numbat_wasm_node9ext_error12signal_error17h8b8c33102e27df70E.118
    unreachable)
  (func $_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$11allocate_in28_$u7b$$u7b$closure$u7d$$u7d$17h893a7c22a8c1dcabE (type 12)
    call $_ZN5alloc5alloc18handle_alloc_error17h51cb9237ca3f54cfE
    unreachable)
  (func $_ZN4core9panicking5panic17h006470e608bed950E (type 12)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 20
    i32.add
    i32.const 0
    i32.store
    local.get 0
    i32.const 1049460
    i32.store offset=16
    local.get 0
    i64.const 1
    i64.store offset=4 align=4
    local.get 0
    i32.const 17
    i32.store offset=28
    local.get 0
    i32.const 1048925
    i32.store offset=24
    local.get 0
    local.get 0
    i32.const 24
    i32.add
    i32.store
    local.get 0
    i32.const 1048944
    call $_ZN4core9panicking9panic_fmt17h121ecdeb7ea416dfE
    unreachable)
  (func $_ZN109_$LT$alloc..vec..Vec$LT$T$GT$$u20$as$u20$alloc..vec..SpecExtend$LT$$RF$T$C$core..slice..Iter$LT$T$GT$$GT$$GT$11spec_extend17hf6035f072d255589E (type 11) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 4
            i32.add
            i32.load
            local.tee 3
            local.get 0
            i32.const 8
            i32.add
            i32.load
            local.tee 4
            i32.sub
            local.get 2
            local.get 1
            i32.sub
            local.tee 2
            i32.lt_u
            br_if 0 (;@4;)
            local.get 0
            i32.load
            local.set 5
            br 1 (;@3;)
          end
          local.get 4
          local.get 2
          i32.add
          local.tee 5
          local.get 4
          i32.lt_u
          br_if 1 (;@2;)
          local.get 3
          i32.const 1
          i32.shl
          local.tee 6
          local.get 5
          local.get 6
          local.get 5
          i32.gt_u
          select
          local.tee 6
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load
                local.tee 5
                br_if 1 (;@5;)
              end
              block  ;; label = @6
                local.get 6
                br_if 0 (;@6;)
                i32.const 1
                local.set 5
                br 2 (;@4;)
              end
              local.get 6
              i32.const 1
              call $__rust_alloc
              local.tee 5
              br_if 1 (;@4;)
              br 4 (;@1;)
            end
            block  ;; label = @5
              local.get 3
              local.get 6
              i32.eq
              br_if 0 (;@5;)
              local.get 5
              local.get 3
              i32.const 1
              local.get 6
              call $__rust_realloc
              local.set 5
            end
            local.get 5
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.const 8
            i32.add
            i32.load
            local.set 4
          end
          local.get 0
          local.get 5
          i32.store
          local.get 0
          i32.const 4
          i32.add
          local.get 6
          i32.store
        end
        local.get 5
        local.get 4
        i32.add
        local.get 1
        local.get 2
        call $memcpy
        drop
        local.get 0
        i32.const 8
        i32.add
        local.get 4
        local.get 2
        i32.add
        i32.store
        return
      end
      call $_ZN5alloc7raw_vec17capacity_overflow17hcf310d98621fb430E
      unreachable
    end
    call $_ZN5alloc5alloc18handle_alloc_error17h51cb9237ca3f54cfE
    unreachable)
  (func $_ZN4core3ptr13drop_in_place17h03cafa185c492177E (type 9) (param i32))
  (func $_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_str17hb5e5f50e598a51a0E (type 0) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load
    local.get 1
    local.get 1
    local.get 2
    i32.add
    call $_ZN109_$LT$alloc..vec..Vec$LT$T$GT$$u20$as$u20$alloc..vec..SpecExtend$LT$$RF$T$C$core..slice..Iter$LT$T$GT$$GT$$GT$11spec_extend17hf6035f072d255589E
    i32.const 0)
  (func $_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$10write_char17h485320787d13cd1dE (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load
    local.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.const 128
                i32.lt_u
                br_if 0 (;@6;)
                local.get 2
                i32.const 0
                i32.store offset=12
                local.get 1
                i32.const 2048
                i32.lt_u
                br_if 1 (;@5;)
                local.get 2
                i32.const 12
                i32.add
                local.set 3
                block  ;; label = @7
                  local.get 1
                  i32.const 65536
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 1
                  i32.const 63
                  i32.and
                  i32.const 128
                  i32.or
                  i32.store8 offset=14
                  local.get 2
                  local.get 1
                  i32.const 6
                  i32.shr_u
                  i32.const 63
                  i32.and
                  i32.const 128
                  i32.or
                  i32.store8 offset=13
                  local.get 2
                  local.get 1
                  i32.const 12
                  i32.shr_u
                  i32.const 15
                  i32.and
                  i32.const 224
                  i32.or
                  i32.store8 offset=12
                  i32.const 3
                  local.set 1
                  br 5 (;@2;)
                end
                local.get 2
                local.get 1
                i32.const 63
                i32.and
                i32.const 128
                i32.or
                i32.store8 offset=15
                local.get 2
                local.get 1
                i32.const 18
                i32.shr_u
                i32.const 240
                i32.or
                i32.store8 offset=12
                local.get 2
                local.get 1
                i32.const 6
                i32.shr_u
                i32.const 63
                i32.and
                i32.const 128
                i32.or
                i32.store8 offset=14
                local.get 2
                local.get 1
                i32.const 12
                i32.shr_u
                i32.const 63
                i32.and
                i32.const 128
                i32.or
                i32.store8 offset=13
                i32.const 4
                local.set 1
                br 4 (;@2;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=8
                  local.tee 3
                  local.get 0
                  i32.const 4
                  i32.add
                  i32.load
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 3
                i32.const 1
                i32.add
                local.tee 4
                local.get 3
                i32.lt_u
                br_if 2 (;@4;)
                local.get 3
                i32.const 1
                i32.shl
                local.tee 5
                local.get 4
                local.get 5
                local.get 4
                i32.gt_u
                select
                local.tee 5
                i32.const 0
                i32.lt_s
                br_if 2 (;@4;)
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load
                      local.tee 4
                      br_if 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 5
                      br_if 0 (;@9;)
                      i32.const 1
                      local.set 4
                      br 2 (;@7;)
                    end
                    local.get 5
                    i32.const 1
                    call $__rust_alloc
                    local.tee 4
                    br_if 1 (;@7;)
                    br 5 (;@3;)
                  end
                  block  ;; label = @8
                    local.get 3
                    local.get 5
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 3
                    i32.const 1
                    local.get 5
                    call $__rust_realloc
                    local.set 4
                  end
                  local.get 4
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 0
                  i32.load offset=8
                  local.set 3
                end
                local.get 0
                local.get 4
                i32.store
                local.get 0
                i32.const 4
                i32.add
                local.get 5
                i32.store
              end
              local.get 4
              local.get 3
              i32.add
              local.get 1
              i32.store8
              local.get 0
              local.get 0
              i32.load offset=8
              i32.const 1
              i32.add
              i32.store offset=8
              br 4 (;@1;)
            end
            local.get 2
            local.get 1
            i32.const 63
            i32.and
            i32.const 128
            i32.or
            i32.store8 offset=13
            local.get 2
            local.get 1
            i32.const 6
            i32.shr_u
            i32.const 31
            i32.and
            i32.const 192
            i32.or
            i32.store8 offset=12
            local.get 2
            i32.const 12
            i32.add
            local.set 3
            i32.const 2
            local.set 1
            br 2 (;@2;)
          end
          call $_ZN5alloc7raw_vec17capacity_overflow17hcf310d98621fb430E
          unreachable
        end
        call $_ZN5alloc5alloc18handle_alloc_error17h51cb9237ca3f54cfE
        unreachable
      end
      local.get 0
      local.get 3
      local.get 3
      local.get 1
      i32.add
      call $_ZN109_$LT$alloc..vec..Vec$LT$T$GT$$u20$as$u20$alloc..vec..SpecExtend$LT$$RF$T$C$core..slice..Iter$LT$T$GT$$GT$$GT$11spec_extend17hf6035f072d255589E
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    i32.const 0)
  (func $_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_fmt17h25e737dbe68f14c1E (type 1) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.load
    i32.store offset=4
    local.get 2
    i32.const 8
    i32.add
    i32.const 16
    i32.add
    local.get 1
    i32.const 16
    i32.add
    i64.load align=4
    i64.store
    local.get 2
    i32.const 8
    i32.add
    i32.const 8
    i32.add
    local.get 1
    i32.const 8
    i32.add
    i64.load align=4
    i64.store
    local.get 2
    local.get 1
    i64.load align=4
    i64.store offset=8
    local.get 2
    i32.const 4
    i32.add
    i32.const 1048984
    local.get 2
    i32.const 8
    i32.add
    call $_ZN4core3fmt5write17h0815aa0ef80ae9b5E
    local.set 1
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  (func $_ZN4core3fmt5write17h0815aa0ef80ae9b5E (type 0) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 36
    i32.add
    local.get 1
    i32.store
    local.get 3
    i32.const 3
    i32.store8 offset=40
    local.get 3
    i64.const 137438953472
    i64.store offset=8
    local.get 3
    local.get 0
    i32.store offset=32
    i32.const 0
    local.set 4
    local.get 3
    i32.const 0
    i32.store offset=24
    local.get 3
    i32.const 0
    i32.store offset=16
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=8
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load
            local.set 6
            local.get 2
            i32.load offset=4
            local.tee 7
            local.get 2
            i32.const 12
            i32.add
            i32.load
            local.tee 8
            local.get 8
            local.get 7
            i32.gt_u
            select
            local.tee 9
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.const 20
            i32.add
            i32.load
            local.set 10
            local.get 2
            i32.load offset=16
            local.set 11
            i32.const 1
            local.set 8
            local.get 0
            local.get 6
            i32.load
            local.get 6
            i32.load offset=4
            local.get 1
            i32.load offset=12
            call_indirect (type 0)
            br_if 3 (;@1;)
            local.get 5
            i32.const 16
            i32.add
            local.set 2
            local.get 6
            i32.const 8
            i32.add
            local.set 0
            i32.const 1
            local.set 4
            block  ;; label = @5
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 3
                  local.get 2
                  i32.const -12
                  i32.add
                  i32.load
                  i32.store offset=12
                  local.get 3
                  local.get 2
                  i32.const 12
                  i32.add
                  i32.load8_u
                  i32.store8 offset=40
                  local.get 3
                  local.get 2
                  i32.const -8
                  i32.add
                  i32.load
                  i32.store offset=8
                  local.get 2
                  i32.const 8
                  i32.add
                  i32.load
                  local.set 8
                  i32.const 0
                  local.set 5
                  i32.const 0
                  local.set 1
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.const 4
                        i32.add
                        i32.load
                        br_table 1 (;@9;) 0 (;@10;) 2 (;@8;) 1 (;@9;)
                      end
                      local.get 8
                      local.get 10
                      i32.ge_u
                      br_if 3 (;@6;)
                      local.get 8
                      i32.const 3
                      i32.shl
                      local.set 12
                      i32.const 0
                      local.set 1
                      local.get 11
                      local.get 12
                      i32.add
                      local.tee 12
                      i32.load offset=4
                      i32.const 2
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 12
                      i32.load
                      i32.load
                      local.set 8
                    end
                    i32.const 1
                    local.set 1
                  end
                  local.get 3
                  local.get 8
                  i32.store offset=20
                  local.get 3
                  local.get 1
                  i32.store offset=16
                  local.get 2
                  i32.load
                  local.set 8
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.const -4
                        i32.add
                        i32.load
                        br_table 1 (;@9;) 0 (;@10;) 2 (;@8;) 1 (;@9;)
                      end
                      local.get 8
                      local.get 10
                      i32.ge_u
                      br_if 4 (;@5;)
                      local.get 8
                      i32.const 3
                      i32.shl
                      local.set 1
                      local.get 11
                      local.get 1
                      i32.add
                      local.tee 1
                      i32.load offset=4
                      i32.const 2
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 1
                      i32.load
                      i32.load
                      local.set 8
                    end
                    i32.const 1
                    local.set 5
                  end
                  local.get 3
                  local.get 8
                  i32.store offset=28
                  local.get 3
                  local.get 5
                  i32.store offset=24
                  block  ;; label = @8
                    local.get 2
                    i32.const -16
                    i32.add
                    i32.load
                    local.tee 8
                    local.get 10
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 11
                    local.get 8
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 8
                    i32.load
                    local.get 3
                    i32.const 8
                    i32.add
                    local.get 8
                    i32.load offset=4
                    call_indirect (type 1)
                    br_if 6 (;@2;)
                    local.get 4
                    local.get 9
                    i32.ge_u
                    br_if 5 (;@3;)
                    local.get 0
                    i32.const 4
                    i32.add
                    local.set 1
                    local.get 0
                    i32.load
                    local.set 5
                    local.get 2
                    i32.const 32
                    i32.add
                    local.set 2
                    local.get 0
                    i32.const 8
                    i32.add
                    local.set 0
                    i32.const 1
                    local.set 8
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    local.get 3
                    i32.load offset=32
                    local.get 5
                    local.get 1
                    i32.load
                    local.get 3
                    i32.load offset=36
                    i32.load offset=12
                    call_indirect (type 0)
                    i32.eqz
                    br_if 1 (;@7;)
                    br 7 (;@1;)
                  end
                end
                local.get 8
                local.get 10
                i32.const 1049396
                call $_ZN4core9panicking18panic_bounds_check17h95b04dd9865918b6E
                unreachable
              end
              local.get 8
              local.get 10
              i32.const 1049380
              call $_ZN4core9panicking18panic_bounds_check17h95b04dd9865918b6E
              unreachable
            end
            local.get 8
            local.get 10
            i32.const 1049380
            call $_ZN4core9panicking18panic_bounds_check17h95b04dd9865918b6E
            unreachable
          end
          local.get 2
          i32.load
          local.set 6
          local.get 2
          i32.load offset=4
          local.tee 7
          local.get 2
          i32.const 20
          i32.add
          i32.load
          local.tee 8
          local.get 8
          local.get 7
          i32.gt_u
          select
          local.tee 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=16
          local.set 2
          i32.const 1
          local.set 8
          local.get 0
          local.get 6
          i32.load
          local.get 6
          i32.load offset=4
          local.get 1
          i32.load offset=12
          call_indirect (type 0)
          br_if 2 (;@1;)
          local.get 6
          i32.const 8
          i32.add
          local.set 0
          i32.const 1
          local.set 4
          loop  ;; label = @4
            local.get 2
            i32.load
            local.get 3
            i32.const 8
            i32.add
            local.get 2
            i32.const 4
            i32.add
            i32.load
            call_indirect (type 1)
            br_if 2 (;@2;)
            local.get 4
            local.get 10
            i32.ge_u
            br_if 1 (;@3;)
            local.get 0
            i32.const 4
            i32.add
            local.set 1
            local.get 0
            i32.load
            local.set 5
            local.get 2
            i32.const 8
            i32.add
            local.set 2
            local.get 0
            i32.const 8
            i32.add
            local.set 0
            i32.const 1
            local.set 8
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            local.get 3
            i32.load offset=32
            local.get 5
            local.get 1
            i32.load
            local.get 3
            i32.load offset=36
            i32.load offset=12
            call_indirect (type 0)
            i32.eqz
            br_if 0 (;@4;)
            br 3 (;@1;)
          end
        end
        block  ;; label = @3
          local.get 7
          local.get 4
          i32.le_u
          br_if 0 (;@3;)
          i32.const 1
          local.set 8
          local.get 3
          i32.load offset=32
          local.get 6
          local.get 4
          i32.const 3
          i32.shl
          i32.add
          local.tee 2
          i32.load
          local.get 2
          i32.load offset=4
          local.get 3
          i32.load offset=36
          i32.load offset=12
          call_indirect (type 0)
          br_if 2 (;@1;)
        end
        i32.const 0
        local.set 8
        br 1 (;@1;)
      end
      i32.const 1
      local.set 8
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0
    local.get 8)
  (func $_ZN4core3ops8function6FnOnce9call_once17hb996119de11214eeE (type 1) (param i32 i32) (result i32)
    local.get 0
    i32.load
    drop
    loop (result i32)  ;; label = @1
      br 0 (;@1;)
    end)
  (func $_ZN4core9panicking9panic_fmt17h121ecdeb7ea416dfE (type 4) (param i32 i32)
    local.get 0
    call $rust_begin_unwind
    unreachable)
  (func $_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$3fmt17hf1508a55b24cdfddE (type 1) (param i32 i32) (result i32)
    (local i32 i32 i64 i64 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    i32.const 39
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i64.load32_u
        local.tee 4
        i64.const 10000
        i64.ge_u
        br_if 0 (;@2;)
        local.get 4
        local.set 5
        br 1 (;@1;)
      end
      i32.const 39
      local.set 3
      loop  ;; label = @2
        local.get 2
        i32.const 9
        i32.add
        local.get 3
        i32.add
        local.tee 0
        i32.const -4
        i32.add
        local.get 4
        local.get 4
        i64.const 10000
        i64.div_u
        local.tee 5
        i64.const -10000
        i64.mul
        i64.add
        i32.wrap_i64
        local.tee 6
        i32.const 65535
        i32.and
        i32.const 100
        i32.div_u
        local.tee 7
        i32.const 1
        i32.shl
        i32.const 1049178
        i32.add
        i32.load16_u align=1
        i32.store16 align=1
        local.get 0
        i32.const -2
        i32.add
        local.get 7
        i32.const -100
        i32.mul
        local.get 6
        i32.add
        i32.const 65535
        i32.and
        i32.const 1
        i32.shl
        i32.const 1049178
        i32.add
        i32.load16_u align=1
        i32.store16 align=1
        local.get 3
        i32.const -4
        i32.add
        local.set 3
        local.get 4
        i64.const 99999999
        i64.gt_u
        local.set 0
        local.get 5
        local.set 4
        local.get 0
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 5
      i32.wrap_i64
      local.tee 0
      i32.const 99
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 9
      i32.add
      local.get 3
      i32.const -2
      i32.add
      local.tee 3
      i32.add
      local.get 5
      i32.wrap_i64
      local.tee 6
      i32.const 65535
      i32.and
      i32.const 100
      i32.div_u
      local.tee 0
      i32.const -100
      i32.mul
      local.get 6
      i32.add
      i32.const 65535
      i32.and
      i32.const 1
      i32.shl
      i32.const 1049178
      i32.add
      i32.load16_u align=1
      i32.store16 align=1
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 10
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        i32.const 9
        i32.add
        local.get 3
        i32.const -2
        i32.add
        local.tee 3
        i32.add
        local.get 0
        i32.const 1
        i32.shl
        i32.const 1049178
        i32.add
        i32.load16_u align=1
        i32.store16 align=1
        br 1 (;@1;)
      end
      local.get 2
      i32.const 9
      i32.add
      local.get 3
      i32.const -1
      i32.add
      local.tee 3
      i32.add
      local.get 0
      i32.const 48
      i32.add
      i32.store8
    end
    local.get 1
    i32.const 1049460
    i32.const 0
    local.get 2
    i32.const 9
    i32.add
    local.get 3
    i32.add
    i32.const 39
    local.get 3
    i32.sub
    call $_ZN4core3fmt9Formatter12pad_integral17he9272bdccac60deaE
    local.set 3
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 3)
  (func $_ZN4core3fmt9Formatter12pad_integral17he9272bdccac60deaE (type 13) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load
    local.tee 5
    i32.const 1
    i32.and
    local.tee 6
    local.get 4
    i32.add
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.const 4
        i32.and
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
        br 1 (;@1;)
      end
      i32.const 0
      local.set 8
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.set 9
        local.get 1
        local.set 10
        loop  ;; label = @3
          local.get 8
          local.get 10
          i32.load8_u
          i32.const 192
          i32.and
          i32.const 128
          i32.eq
          i32.add
          local.set 8
          local.get 10
          i32.const 1
          i32.add
          local.set 10
          local.get 9
          i32.const -1
          i32.add
          local.tee 9
          br_if 0 (;@3;)
        end
      end
      local.get 7
      local.get 2
      i32.add
      local.get 8
      i32.sub
      local.set 7
    end
    i32.const 43
    i32.const 1114112
    local.get 6
    select
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        i32.const 1
        local.set 10
        local.get 0
        local.get 8
        local.get 1
        local.get 2
        call $_ZN4core3fmt9Formatter12pad_integral12write_prefix17hd782275e8020c074E
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=24
        local.get 3
        local.get 4
        local.get 0
        i32.const 28
        i32.add
        i32.load
        i32.load offset=12
        call_indirect (type 0)
        local.set 10
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.const 12
        i32.add
        i32.load
        local.tee 9
        local.get 7
        i32.gt_u
        br_if 0 (;@2;)
        i32.const 1
        local.set 10
        local.get 0
        local.get 8
        local.get 1
        local.get 2
        call $_ZN4core3fmt9Formatter12pad_integral12write_prefix17hd782275e8020c074E
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=24
        local.get 3
        local.get 4
        local.get 0
        i32.const 28
        i32.add
        i32.load
        i32.load offset=12
        call_indirect (type 0)
        return
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.const 8
          i32.and
          br_if 0 (;@3;)
          i32.const 0
          local.set 10
          local.get 9
          local.get 7
          i32.sub
          local.tee 9
          local.set 5
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                i32.const 1
                local.get 0
                i32.load8_u offset=32
                local.tee 7
                local.get 7
                i32.const 3
                i32.eq
                select
                br_table 2 (;@4;) 1 (;@5;) 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              local.get 9
              i32.const 1
              i32.shr_u
              local.set 10
              local.get 9
              i32.const 1
              i32.add
              i32.const 1
              i32.shr_u
              local.set 5
              br 1 (;@4;)
            end
            i32.const 0
            local.set 5
            local.get 9
            local.set 10
          end
          local.get 10
          i32.const 1
          i32.add
          local.set 10
          loop  ;; label = @4
            local.get 10
            i32.const -1
            i32.add
            local.tee 10
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=24
            local.get 0
            i32.load offset=4
            local.get 0
            i32.load offset=28
            i32.load offset=16
            call_indirect (type 1)
            i32.eqz
            br_if 0 (;@4;)
          end
          i32.const 1
          return
        end
        local.get 0
        i32.load offset=4
        local.set 5
        local.get 0
        i32.const 48
        i32.store offset=4
        local.get 0
        i32.load8_u offset=32
        local.set 6
        i32.const 1
        local.set 10
        local.get 0
        i32.const 1
        i32.store8 offset=32
        local.get 0
        local.get 8
        local.get 1
        local.get 2
        call $_ZN4core3fmt9Formatter12pad_integral12write_prefix17hd782275e8020c074E
        br_if 1 (;@1;)
        i32.const 0
        local.set 10
        local.get 9
        local.get 7
        i32.sub
        local.tee 9
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 1
              local.get 0
              i32.load8_u offset=32
              local.tee 8
              local.get 8
              i32.const 3
              i32.eq
              select
              br_table 2 (;@3;) 1 (;@4;) 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 9
            i32.const 1
            i32.shr_u
            local.set 10
            local.get 9
            i32.const 1
            i32.add
            i32.const 1
            i32.shr_u
            local.set 2
            br 1 (;@3;)
          end
          i32.const 0
          local.set 2
          local.get 9
          local.set 10
        end
        local.get 10
        i32.const 1
        i32.add
        local.set 10
        block  ;; label = @3
          loop  ;; label = @4
            local.get 10
            i32.const -1
            i32.add
            local.tee 10
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=24
            local.get 0
            i32.load offset=4
            local.get 0
            i32.load offset=28
            i32.load offset=16
            call_indirect (type 1)
            i32.eqz
            br_if 0 (;@4;)
          end
          i32.const 1
          return
        end
        local.get 0
        i32.load offset=4
        local.set 9
        i32.const 1
        local.set 10
        local.get 0
        i32.load offset=24
        local.get 3
        local.get 4
        local.get 0
        i32.load offset=28
        i32.load offset=12
        call_indirect (type 0)
        br_if 1 (;@1;)
        local.get 2
        i32.const 1
        i32.add
        local.set 8
        local.get 0
        i32.load offset=28
        local.set 2
        local.get 0
        i32.load offset=24
        local.set 1
        block  ;; label = @3
          loop  ;; label = @4
            local.get 8
            i32.const -1
            i32.add
            local.tee 8
            i32.eqz
            br_if 1 (;@3;)
            i32.const 1
            local.set 10
            local.get 1
            local.get 9
            local.get 2
            i32.load offset=16
            call_indirect (type 1)
            br_if 3 (;@1;)
            br 0 (;@4;)
          end
        end
        local.get 0
        local.get 6
        i32.store8 offset=32
        local.get 0
        local.get 5
        i32.store offset=4
        i32.const 0
        return
      end
      local.get 0
      i32.load offset=4
      local.set 9
      i32.const 1
      local.set 10
      local.get 0
      local.get 8
      local.get 1
      local.get 2
      call $_ZN4core3fmt9Formatter12pad_integral12write_prefix17hd782275e8020c074E
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.get 3
      local.get 4
      local.get 0
      i32.load offset=28
      i32.load offset=12
      call_indirect (type 0)
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.add
      local.set 8
      local.get 0
      i32.load offset=28
      local.set 2
      local.get 0
      i32.load offset=24
      local.set 0
      loop  ;; label = @2
        block  ;; label = @3
          local.get 8
          i32.const -1
          i32.add
          local.tee 8
          br_if 0 (;@3;)
          i32.const 0
          return
        end
        i32.const 1
        local.set 10
        local.get 0
        local.get 9
        local.get 2
        i32.load offset=16
        call_indirect (type 1)
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    local.get 10)
  (func $rust_begin_unwind (type 9) (param i32)
    (local i32 i32)
    global.get 0
    i32.const 64
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            br_if 0 (;@4;)
            local.get 1
            i32.const 40
            i32.add
            i32.const 22
            call $_ZN5alloc3vec12Vec$LT$T$GT$13with_capacity17h9e470279c4edb566E
            local.get 1
            i32.const 40
            i32.add
            i32.const 1049593
            i32.const 22
            call $_ZN5alloc3vec12Vec$LT$T$GT$17extend_from_slice17h885ec418d81f8f57E
            local.get 1
            i32.load offset=48
            local.set 0
            local.get 1
            i32.load offset=40
            local.set 2
            br 1 (;@3;)
          end
          local.get 1
          local.get 0
          i32.store offset=12
          local.get 1
          i32.const 3
          i32.store offset=20
          local.get 1
          local.get 1
          i32.const 12
          i32.add
          i32.store offset=16
          i32.const 32
          i32.const 1
          call $__rust_alloc
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i64.const 32
          i64.store offset=28 align=4
          local.get 1
          local.get 0
          i32.store offset=24
          local.get 1
          local.get 1
          i32.const 24
          i32.add
          i32.store offset=36
          local.get 1
          i32.const 60
          i32.add
          i32.const 1
          i32.store
          local.get 1
          i64.const 1
          i64.store offset=44 align=4
          local.get 1
          i32.const 1049616
          i32.store offset=40
          local.get 1
          local.get 1
          i32.const 16
          i32.add
          i32.store offset=56
          local.get 1
          i32.const 36
          i32.add
          i32.const 1048984
          local.get 1
          i32.const 40
          i32.add
          call $_ZN4core3fmt5write17h0815aa0ef80ae9b5E
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=24
          local.set 2
          local.get 1
          i32.load offset=32
          local.set 0
        end
        local.get 2
        local.get 0
        call $_ZN16numbat_wasm_node9ext_error12signal_error17h8b8c33102e27df70E.118
        unreachable
      end
      call $_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$11allocate_in28_$u7b$$u7b$closure$u7d$$u7d$17h893a7c22a8c1dcabE
      unreachable
    end
    i32.const 1049008
    i32.const 51
    local.get 1
    i32.const 40
    i32.add
    i32.const 1049060
    i32.const 1049076
    call $_ZN4core6option18expect_none_failed17h6842c05609a11aa4E
    unreachable)
  (func $_ZN4core3fmt9Formatter12pad_integral12write_prefix17hd782275e8020c074E (type 6) (param i32 i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 1114112
        i32.eq
        br_if 0 (;@2;)
        i32.const 1
        local.set 4
        local.get 0
        i32.load offset=24
        local.get 1
        local.get 0
        i32.const 28
        i32.add
        i32.load
        i32.load offset=16
        call_indirect (type 1)
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        i32.const 0
        return
      end
      local.get 0
      i32.load offset=24
      local.get 2
      local.get 3
      local.get 0
      i32.const 28
      i32.add
      i32.load
      i32.load offset=12
      call_indirect (type 0)
      local.set 4
    end
    local.get 4)
  (func $_ZN44_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$3fmt17he9b89351f47d2944E (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 16
    i32.add
    i32.load
    local.set 2
    local.get 0
    i32.load offset=4
    local.set 3
    local.get 0
    i32.load
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 8
          i32.add
          i32.load
          local.tee 5
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=24
          local.get 4
          local.get 3
          local.get 1
          i32.const 28
          i32.add
          i32.load
          i32.load offset=12
          call_indirect (type 0)
          return
        end
        local.get 2
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          br_if 0 (;@3;)
          i32.const 0
          local.set 3
          br 1 (;@2;)
        end
        local.get 4
        local.get 3
        i32.add
        local.set 6
        local.get 1
        i32.const 20
        i32.add
        i32.load
        i32.const 1
        i32.add
        local.set 7
        i32.const 0
        local.set 8
        local.get 4
        local.set 0
        local.get 4
        local.set 9
        loop  ;; label = @3
          local.get 0
          i32.const 1
          i32.add
          local.set 2
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load8_s
                local.tee 10
                i32.const -1
                i32.gt_s
                br_if 0 (;@6;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    local.get 6
                    i32.ne
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 11
                    local.get 6
                    local.set 0
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.load8_u offset=1
                  i32.const 63
                  i32.and
                  local.set 11
                  local.get 0
                  i32.const 2
                  i32.add
                  local.tee 2
                  local.set 0
                end
                local.get 10
                i32.const 31
                i32.and
                local.set 12
                block  ;; label = @7
                  local.get 10
                  i32.const 255
                  i32.and
                  local.tee 10
                  i32.const 223
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 11
                  local.get 12
                  i32.const 6
                  i32.shl
                  i32.or
                  local.set 10
                  br 2 (;@5;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    local.get 6
                    i32.ne
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 13
                    local.get 6
                    local.set 14
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.load8_u
                  i32.const 63
                  i32.and
                  local.set 13
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.set 14
                end
                local.get 13
                local.get 11
                i32.const 6
                i32.shl
                i32.or
                local.set 11
                block  ;; label = @7
                  local.get 10
                  i32.const 240
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 11
                  local.get 12
                  i32.const 12
                  i32.shl
                  i32.or
                  local.set 10
                  br 2 (;@5;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 14
                    local.get 6
                    i32.ne
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 10
                    local.get 2
                    local.set 0
                    br 1 (;@7;)
                  end
                  local.get 14
                  i32.const 1
                  i32.add
                  local.set 0
                  local.get 14
                  i32.load8_u
                  i32.const 63
                  i32.and
                  local.set 10
                end
                local.get 11
                i32.const 6
                i32.shl
                local.get 12
                i32.const 18
                i32.shl
                i32.const 1835008
                i32.and
                i32.or
                local.get 10
                i32.or
                local.tee 10
                i32.const 1114112
                i32.ne
                br_if 2 (;@4;)
                br 4 (;@2;)
              end
              local.get 10
              i32.const 255
              i32.and
              local.set 10
            end
            local.get 2
            local.set 0
          end
          block  ;; label = @4
            local.get 7
            i32.const -1
            i32.add
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            local.get 9
            i32.sub
            local.get 0
            i32.add
            local.set 8
            local.get 0
            local.set 9
            local.get 6
            local.get 0
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 10
        i32.const 1114112
        i32.eq
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            local.get 3
            i32.eq
            br_if 0 (;@4;)
            i32.const 0
            local.set 0
            local.get 8
            local.get 3
            i32.ge_u
            br_if 1 (;@3;)
            local.get 4
            local.get 8
            i32.add
            i32.load8_s
            i32.const -64
            i32.lt_s
            br_if 1 (;@3;)
          end
          local.get 4
          local.set 0
        end
        local.get 8
        local.get 3
        local.get 0
        select
        local.set 3
        local.get 0
        local.get 4
        local.get 0
        select
        local.set 4
      end
      local.get 5
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=24
      local.get 4
      local.get 3
      local.get 1
      i32.const 28
      i32.add
      i32.load
      i32.load offset=12
      call_indirect (type 0)
      return
    end
    i32.const 0
    local.set 2
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.set 10
      local.get 4
      local.set 0
      loop  ;; label = @2
        local.get 2
        local.get 0
        i32.load8_u
        i32.const 192
        i32.and
        i32.const 128
        i32.eq
        i32.add
        local.set 2
        local.get 0
        i32.const 1
        i32.add
        local.set 0
        local.get 10
        i32.const -1
        i32.add
        local.tee 10
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 3
      local.get 2
      i32.sub
      local.get 1
      i32.load offset=12
      local.tee 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=24
      local.get 4
      local.get 3
      local.get 1
      i32.const 28
      i32.add
      i32.load
      i32.load offset=12
      call_indirect (type 0)
      return
    end
    i32.const 0
    local.set 8
    i32.const 0
    local.set 2
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 2
      local.get 3
      local.set 10
      local.get 4
      local.set 0
      loop  ;; label = @2
        local.get 2
        local.get 0
        i32.load8_u
        i32.const 192
        i32.and
        i32.const 128
        i32.eq
        i32.add
        local.set 2
        local.get 0
        i32.const 1
        i32.add
        local.set 0
        local.get 10
        i32.const -1
        i32.add
        local.tee 10
        br_if 0 (;@2;)
      end
    end
    local.get 2
    local.get 3
    i32.sub
    local.get 7
    i32.add
    local.tee 2
    local.set 10
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          i32.const 0
          local.get 1
          i32.load8_u offset=32
          local.tee 0
          local.get 0
          i32.const 3
          i32.eq
          select
          br_table 2 (;@1;) 1 (;@2;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 2
        i32.const 1
        i32.shr_u
        local.set 8
        local.get 2
        i32.const 1
        i32.add
        i32.const 1
        i32.shr_u
        local.set 10
        br 1 (;@1;)
      end
      i32.const 0
      local.set 10
      local.get 2
      local.set 8
    end
    local.get 8
    i32.const 1
    i32.add
    local.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            local.get 0
            i32.const -1
            i32.add
            local.tee 0
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=24
            local.get 1
            i32.load offset=4
            local.get 1
            i32.load offset=28
            i32.load offset=16
            call_indirect (type 1)
            i32.eqz
            br_if 0 (;@4;)
            br 2 (;@2;)
          end
        end
        local.get 1
        i32.load offset=4
        local.set 2
        i32.const 1
        local.set 0
        local.get 1
        i32.load offset=24
        local.get 4
        local.get 3
        local.get 1
        i32.load offset=28
        i32.load offset=12
        call_indirect (type 0)
        br_if 1 (;@1;)
        local.get 10
        i32.const 1
        i32.add
        local.set 0
        local.get 1
        i32.load offset=28
        local.set 10
        local.get 1
        i32.load offset=24
        local.set 1
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const -1
            i32.add
            local.tee 0
            br_if 0 (;@4;)
            i32.const 0
            return
          end
          local.get 1
          local.get 2
          local.get 10
          i32.load offset=16
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      i32.const 1
      local.set 0
    end
    local.get 0)
  (func $_ZN4core6option18expect_none_failed17h6842c05609a11aa4E (type 14) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 64
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.store offset=12
    local.get 5
    local.get 0
    i32.store offset=8
    local.get 5
    local.get 3
    i32.store offset=20
    local.get 5
    local.get 2
    i32.store offset=16
    local.get 5
    i32.const 44
    i32.add
    i32.const 2
    i32.store
    local.get 5
    i32.const 60
    i32.add
    i32.const 4
    i32.store
    local.get 5
    i64.const 2
    i64.store offset=28 align=4
    local.get 5
    i32.const 1049436
    i32.store offset=24
    local.get 5
    i32.const 5
    i32.store offset=52
    local.get 5
    local.get 5
    i32.const 48
    i32.add
    i32.store offset=40
    local.get 5
    local.get 5
    i32.const 16
    i32.add
    i32.store offset=56
    local.get 5
    local.get 5
    i32.const 8
    i32.add
    i32.store offset=48
    local.get 5
    i32.const 24
    i32.add
    local.get 4
    call $_ZN4core9panicking9panic_fmt17h121ecdeb7ea416dfE
    unreachable)
  (func $_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hb032e3cabafdc9a1E (type 1) (param i32 i32) (result i32)
    local.get 0
    i32.load
    local.get 1
    local.get 0
    i32.load offset=4
    i32.load offset=12
    call_indirect (type 1))
  (func $_ZN53_$LT$core..fmt..Error$u20$as$u20$core..fmt..Debug$GT$3fmt17ha019935b7b3a3d4eE (type 1) (param i32 i32) (result i32)
    local.get 1
    i32.load offset=24
    i32.const 1049454
    i32.const 5
    local.get 1
    i32.const 28
    i32.add
    i32.load
    i32.load offset=12
    call_indirect (type 0))
  (func $_ZN62_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..AllocRef$GT$5alloc17h623d5b51e8dfa69cE.85 (type 4) (param i32 i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
        i32.const 1
        local.set 2
        br 1 (;@1;)
      end
      local.get 1
      i32.const 1
      call $__rust_alloc
      local.set 2
    end
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 2
    i32.store)
  (func $_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$11allocate_in28_$u7b$$u7b$closure$u7d$$u7d$17he2a58a52f4e6ca02E (type 12)
    call $_ZN5alloc7raw_vec17capacity_overflow17hcf310d98621fb430E
    unreachable)
  (func $_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h997cee54f515e570E (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.const 28
    i32.add
    i32.load
    local.set 3
    local.get 1
    i32.load offset=24
    local.set 4
    local.get 2
    i32.const 8
    i32.add
    i32.const 16
    i32.add
    local.get 0
    i32.load
    local.tee 1
    i32.const 16
    i32.add
    i64.load align=4
    i64.store
    local.get 2
    i32.const 8
    i32.add
    i32.const 8
    i32.add
    local.get 1
    i32.const 8
    i32.add
    i64.load align=4
    i64.store
    local.get 2
    local.get 1
    i64.load align=4
    i64.store offset=8
    local.get 4
    local.get 3
    local.get 2
    i32.const 8
    i32.add
    call $_ZN4core3fmt5write17h0815aa0ef80ae9b5E
    local.set 1
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  (func $_ZN5alloc3vec12Vec$LT$T$GT$13with_capacity17h9e470279c4edb566E (type 4) (param i32 i32)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 8
    i32.add
    local.get 1
    call $_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$11allocate_in17h1b043b23d3cdc5e0E
    local.get 2
    i64.load offset=8
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    local.get 3
    i64.store align=4
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  (func $_ZN16numbat_wasm_node9ext_error12signal_error17h8b8c33102e27df70E.118 (type 4) (param i32 i32)
    local.get 0
    local.get 1
    call $signalError
    unreachable)
  (func $_ZN171_$LT$numbat_wasm_node..ext..ArwenApiImpl$u20$as$u20$numbat_wasm..ContractIOApi$LT$numbat_wasm_node..big_int..ArwenBigInt$C$numbat_wasm_node..big_uint..ArwenBigUint$GT$$GT$12signal_error17hb4d72fb69486f18cE.121 (type 12)
    i32.const 1049523
    i32.const 54
    call $_ZN16numbat_wasm_node9ext_error12signal_error17h8b8c33102e27df70E.118
    unreachable)
  (func $_ZN72_$LT$wee_alloc..WeeAlloc$u20$as$u20$core..alloc..global..GlobalAlloc$GT$5alloc17hd206abad5cf7a069E (type 1) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.const 1
    local.get 1
    select
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 3
      i32.add
      i32.const 2
      i32.shr_u
      local.set 0
      block  ;; label = @2
        local.get 1
        i32.const 4
        i32.gt_u
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.add
        local.tee 3
        i32.const 255
        i32.gt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 1049688
        i32.store offset=4
        local.get 2
        local.get 3
        i32.const 2
        i32.shl
        i32.const 1049692
        i32.add
        local.tee 3
        i32.load
        i32.store offset=12
        local.get 0
        local.get 1
        local.get 2
        i32.const 12
        i32.add
        local.get 2
        i32.const 4
        i32.add
        i32.const 1049664
        call $_ZN9wee_alloc17alloc_with_refill17h3ca0a7e87eaa0d5aE
        local.set 1
        local.get 3
        local.get 2
        i32.load offset=12
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.load offset=1049688
      i32.store offset=8
      local.get 0
      local.get 1
      local.get 2
      i32.const 8
      i32.add
      i32.const 1049460
      i32.const 1049640
      call $_ZN9wee_alloc17alloc_with_refill17h3ca0a7e87eaa0d5aE
      local.set 1
      i32.const 0
      local.get 2
      i32.load offset=8
      i32.store offset=1049688
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  (func $_ZN72_$LT$wee_alloc..WeeAlloc$u20$as$u20$core..alloc..global..GlobalAlloc$GT$7dealloc17hd74b3c6de83d0a3cE (type 11) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.store offset=4
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.gt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 3
        i32.add
        i32.const 2
        i32.shr_u
        i32.const -1
        i32.add
        local.tee 0
        i32.const 255
        i32.gt_u
        br_if 0 (;@2;)
        local.get 3
        i32.const 1049688
        i32.store offset=8
        local.get 3
        local.get 0
        i32.const 2
        i32.shl
        i32.const 1049692
        i32.add
        local.tee 0
        i32.load
        i32.store offset=12
        local.get 3
        i32.const 4
        i32.add
        local.get 3
        i32.const 12
        i32.add
        local.get 3
        i32.const 8
        i32.add
        i32.const 1049664
        call $_ZN9wee_alloc8WeeAlloc12dealloc_impl28_$u7b$$u7b$closure$u7d$$u7d$17h6be0f50640211436E
        local.get 0
        local.get 3
        i32.load offset=12
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.load offset=1049688
      i32.store offset=12
      local.get 3
      i32.const 4
      i32.add
      local.get 3
      i32.const 12
      i32.add
      i32.const 1049460
      i32.const 1049640
      call $_ZN9wee_alloc8WeeAlloc12dealloc_impl28_$u7b$$u7b$closure$u7d$$u7d$17h6be0f50640211436E
      i32.const 0
      local.get 3
      i32.load offset=12
      i32.store offset=1049688
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  (func $_ZN88_$LT$wee_alloc..size_classes..SizeClassAllocPolicy$u20$as$u20$wee_alloc..AllocPolicy$GT$22new_cell_for_free_list17h30973a75c43d0756E (type 2) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    i32.load
    local.tee 1
    i32.load
    i32.store offset=12
    local.get 2
    i32.const 2
    i32.add
    local.tee 2
    local.get 2
    i32.mul
    local.tee 2
    i32.const 2048
    local.get 2
    i32.const 2048
    i32.gt_u
    select
    local.tee 5
    i32.const 4
    local.get 4
    i32.const 12
    i32.add
    i32.const 1049460
    i32.const 1049640
    call $_ZN9wee_alloc17alloc_with_refill17h3ca0a7e87eaa0d5aE
    local.set 2
    local.get 1
    local.get 4
    i32.load offset=12
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        i32.const 1
        local.set 1
        br 1 (;@1;)
      end
      local.get 2
      i64.const 0
      i64.store offset=4 align=4
      local.get 2
      local.get 2
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      i32.const 2
      i32.or
      i32.store
      i32.const 0
      local.set 1
    end
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 0
    local.get 1
    i32.store
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  (func $_ZN9wee_alloc17alloc_with_refill17h3ca0a7e87eaa0d5aE (type 13) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call $_ZN9wee_alloc15alloc_first_fit17h2218bb3ab8c14aa8E
      local.tee 6
      br_if 0 (;@1;)
      local.get 5
      i32.const 8
      i32.add
      local.get 3
      local.get 0
      local.get 1
      local.get 4
      i32.load offset=12
      call_indirect (type 2)
      i32.const 0
      local.set 6
      local.get 5
      i32.load offset=8
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=12
      local.tee 6
      local.get 2
      i32.load
      i32.store offset=8
      local.get 2
      local.get 6
      i32.store
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call $_ZN9wee_alloc15alloc_first_fit17h2218bb3ab8c14aa8E
      local.set 6
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  (func $_ZN9wee_alloc15alloc_first_fit17h2218bb3ab8c14aa8E (type 13) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const -1
    i32.add
    local.set 5
    i32.const 0
    local.set 6
    i32.const 0
    local.get 1
    i32.sub
    local.set 7
    local.get 0
    i32.const 2
    i32.shl
    local.set 8
    local.get 2
    i32.load
    local.set 9
    block  ;; label = @1
      loop  ;; label = @2
        local.get 9
        i32.eqz
        br_if 1 (;@1;)
        local.get 9
        local.set 1
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=8
              local.tee 9
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              local.get 1
              i32.load
              i32.const -4
              i32.and
              local.tee 10
              local.get 1
              i32.const 8
              i32.add
              local.tee 11
              i32.sub
              local.get 8
              i32.lt_u
              br_if 2 (;@3;)
              block  ;; label = @6
                block  ;; label = @7
                  local.get 11
                  local.get 3
                  local.get 0
                  local.get 4
                  i32.load offset=16
                  call_indirect (type 1)
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 8
                  i32.add
                  local.get 10
                  local.get 8
                  i32.sub
                  local.get 7
                  i32.and
                  local.tee 9
                  i32.le_u
                  br_if 0 (;@7;)
                  local.get 11
                  i32.load
                  local.set 9
                  local.get 5
                  local.get 11
                  i32.and
                  br_if 4 (;@3;)
                  local.get 2
                  local.get 9
                  i32.const -4
                  i32.and
                  i32.store
                  local.get 1
                  local.set 9
                  br 1 (;@6;)
                end
                local.get 9
                i32.const 0
                i32.store
                local.get 9
                i32.const -8
                i32.add
                local.tee 9
                i64.const 0
                i64.store align=4
                local.get 9
                local.get 1
                i32.load
                i32.const -4
                i32.and
                i32.store
                block  ;; label = @7
                  local.get 1
                  i32.load
                  local.tee 11
                  i32.const -4
                  i32.and
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 11
                  i32.const 2
                  i32.and
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load offset=4
                  i32.const 3
                  i32.and
                  local.get 9
                  i32.or
                  i32.store offset=4
                end
                local.get 9
                local.get 9
                i32.load offset=4
                i32.const 3
                i32.and
                local.get 1
                i32.or
                i32.store offset=4
                local.get 1
                local.get 1
                i32.load offset=8
                i32.const -2
                i32.and
                i32.store offset=8
                local.get 1
                local.get 1
                i32.load
                local.tee 2
                i32.const 3
                i32.and
                local.get 9
                i32.or
                local.tee 11
                i32.store
                local.get 2
                i32.const 2
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.get 11
                i32.const -3
                i32.and
                i32.store
                local.get 9
                local.get 9
                i32.load
                i32.const 2
                i32.or
                i32.store
              end
              local.get 9
              local.get 9
              i32.load
              i32.const 1
              i32.or
              i32.store
              local.get 9
              i32.const 8
              i32.add
              local.set 6
              br 4 (;@1;)
            end
            local.get 1
            local.get 9
            i32.const -2
            i32.and
            i32.store offset=8
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=4
                i32.const -4
                i32.and
                local.tee 9
                br_if 0 (;@6;)
                i32.const 0
                local.set 9
                br 1 (;@5;)
              end
              i32.const 0
              local.get 9
              local.get 9
              i32.load8_u
              i32.const 1
              i32.and
              select
              local.set 9
            end
            local.get 1
            call $_ZN9wee_alloc9neighbors18Neighbors$LT$T$GT$6remove17h471b2d872d895f83E
            block  ;; label = @5
              local.get 1
              i32.load8_u
              i32.const 2
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              local.get 9
              i32.load
              i32.const 2
              i32.or
              i32.store
            end
            local.get 2
            local.get 9
            i32.store
            local.get 9
            local.set 1
            br 0 (;@4;)
          end
        end
        local.get 2
        local.get 9
        i32.store
        br 0 (;@2;)
      end
    end
    local.get 6)
  (func $_ZN9wee_alloc9neighbors18Neighbors$LT$T$GT$6remove17h471b2d872d895f83E (type 9) (param i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      i32.const -4
      i32.and
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 2
      i32.and
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load offset=4
      i32.const 3
      i32.and
      local.get 0
      i32.load offset=4
      i32.const -4
      i32.and
      i32.or
      i32.store offset=4
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.const -4
      i32.and
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.const 3
      i32.and
      local.get 0
      i32.load
      i32.const -4
      i32.and
      i32.or
      i32.store
      local.get 0
      i32.load offset=4
      local.set 2
    end
    local.get 0
    local.get 2
    i32.const 3
    i32.and
    i32.store offset=4
    local.get 0
    local.get 0
    i32.load
    i32.const 3
    i32.and
    i32.store)
  (func $_ZN4core3ptr13drop_in_place17h54a7ca66a064e5acE (type 9) (param i32))
  (func $_ZN70_$LT$wee_alloc..LargeAllocPolicy$u20$as$u20$wee_alloc..AllocPolicy$GT$22new_cell_for_free_list17h21f0fbb5215032bdE (type 2) (param i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 2
        i32.shl
        local.tee 2
        local.get 3
        i32.const 3
        i32.shl
        i32.const 16384
        i32.add
        local.tee 3
        local.get 2
        local.get 3
        i32.gt_u
        select
        i32.const 65543
        i32.add
        local.tee 4
        i32.const 16
        i32.shr_u
        memory.grow
        local.tee 3
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
        i32.const 1
        local.set 2
        br 1 (;@1;)
      end
      local.get 3
      i32.const 16
      i32.shl
      local.tee 3
      i64.const 0
      i64.store
      i32.const 0
      local.set 2
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 3
      local.get 3
      local.get 4
      i32.const -65536
      i32.and
      i32.add
      i32.const 2
      i32.or
      i32.store
    end
    local.get 0
    local.get 3
    i32.store offset=4
    local.get 0
    local.get 2
    i32.store)
  (func $_ZN70_$LT$wee_alloc..LargeAllocPolicy$u20$as$u20$wee_alloc..AllocPolicy$GT$13min_cell_size17hbae67615d69030e4E (type 1) (param i32 i32) (result i32)
    i32.const 512)
  (func $_ZN70_$LT$wee_alloc..LargeAllocPolicy$u20$as$u20$wee_alloc..AllocPolicy$GT$32should_merge_adjacent_free_cells17h9166c84a57c9db44E (type 3) (param i32) (result i32)
    i32.const 1)
  (func $_ZN88_$LT$wee_alloc..size_classes..SizeClassAllocPolicy$u20$as$u20$wee_alloc..AllocPolicy$GT$13min_cell_size17h3da3d65fba1244d4E (type 1) (param i32 i32) (result i32)
    local.get 1)
  (func $_ZN88_$LT$wee_alloc..size_classes..SizeClassAllocPolicy$u20$as$u20$wee_alloc..AllocPolicy$GT$32should_merge_adjacent_free_cells17h39aff427f58f3059E (type 3) (param i32) (result i32)
    i32.const 0)
  (func $_ZN4core3ptr13drop_in_place17h97d56668ad33af50E (type 9) (param i32))
  (func $_ZN9wee_alloc8WeeAlloc12dealloc_impl28_$u7b$$u7b$closure$u7d$$u7d$17h6be0f50640211436E (type 2) (param i32 i32 i32 i32)
    (local i32)
    local.get 0
    i32.load
    local.tee 4
    i32.const 0
    i32.store
    local.get 4
    i32.const -8
    i32.add
    local.tee 0
    local.get 0
    i32.load
    i32.const -2
    i32.and
    i32.store
    block  ;; label = @1
      local.get 2
      local.get 3
      i32.load offset=20
      call_indirect (type 3)
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const -4
          i32.add
          i32.load
          i32.const -4
          i32.and
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u
          i32.const 1
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load
        local.tee 2
        i32.const -4
        i32.and
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const 2
        i32.and
        br_if 1 (;@1;)
        local.get 3
        i32.load8_u
        i32.const 1
        i32.and
        br_if 1 (;@1;)
        local.get 4
        local.get 3
        i32.load offset=8
        i32.const -4
        i32.and
        i32.store
        local.get 3
        local.get 0
        i32.const 1
        i32.or
        i32.store offset=8
        return
      end
      local.get 0
      call $_ZN9wee_alloc9neighbors18Neighbors$LT$T$GT$6remove17h471b2d872d895f83E
      block  ;; label = @2
        local.get 0
        i32.load8_u
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load
        i32.const 2
        i32.or
        i32.store
      end
      return
    end
    local.get 4
    local.get 1
    i32.load
    i32.store
    local.get 1
    local.get 0
    i32.store)
  (func $memcpy (type 0) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.set 3
      loop  ;; label = @2
        local.get 3
        local.get 1
        i32.load8_u
        i32.store8
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 2
        i32.const -1
        i32.add
        local.tee 2
        br_if 0 (;@2;)
      end
    end
    local.get 0)
  (table (;0;) 19 19 funcref)
  (memory (;0;) 17)
  (global (;0;) (mut i32) (i32.const 1048576))
  (global (;1;) i32 (i32.const 1050716))
  (global (;2;) i32 (i32.const 1050716))
  (export "memory" (memory 0))
  (export "init" (func $init))
  (export "stake" (func $stake))
  (export "unStake" (func $unStake))
  (export "unBond" (func $unBond))
  (export "callBack" (func $callBack))
  (export "__data_end" (global 1))
  (export "__heap_base" (global 2))
  (elem (;0;) (i32.const 1) func $_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$3fmt17hf1508a55b24cdfddE $_ZN4core3ops8function6FnOnce9call_once17hb996119de11214eeE $_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h997cee54f515e570E $_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hb032e3cabafdc9a1E $_ZN44_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$3fmt17he9b89351f47d2944E $_ZN4core3ptr13drop_in_place17h03cafa185c492177E $_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_str17hb5e5f50e598a51a0E $_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$10write_char17h485320787d13cd1dE $_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_fmt17h25e737dbe68f14c1E $_ZN53_$LT$core..fmt..Error$u20$as$u20$core..fmt..Debug$GT$3fmt17ha019935b7b3a3d4eE $_ZN4core3ptr13drop_in_place17h54a7ca66a064e5acE $_ZN70_$LT$wee_alloc..LargeAllocPolicy$u20$as$u20$wee_alloc..AllocPolicy$GT$22new_cell_for_free_list17h21f0fbb5215032bdE $_ZN70_$LT$wee_alloc..LargeAllocPolicy$u20$as$u20$wee_alloc..AllocPolicy$GT$13min_cell_size17hbae67615d69030e4E $_ZN70_$LT$wee_alloc..LargeAllocPolicy$u20$as$u20$wee_alloc..AllocPolicy$GT$32should_merge_adjacent_free_cells17h9166c84a57c9db44E $_ZN4core3ptr13drop_in_place17h97d56668ad33af50E $_ZN88_$LT$wee_alloc..size_classes..SizeClassAllocPolicy$u20$as$u20$wee_alloc..AllocPolicy$GT$22new_cell_for_free_list17h30973a75c43d0756E $_ZN88_$LT$wee_alloc..size_classes..SizeClassAllocPolicy$u20$as$u20$wee_alloc..AllocPolicy$GT$13min_cell_size17h3da3d65fba1244d4E $_ZN88_$LT$wee_alloc..size_classes..SizeClassAllocPolicy$u20$as$u20$wee_alloc..AllocPolicy$GT$32should_merge_adjacent_free_cells17h39aff427f58f3059E)
  (data (;0;) (i32.const 1048576) "argument out of rangewrong number of arguments (): received_stakenum_nodesstake_bls_keystake_bls_sigunStake_bls_keystaking_failureauction smart contract deliberate errorsrc/lib.rs\00\a9\00\10\00\0a\00\00\00#\00\00\003\00\00\00\a9\00\10\00\0a\00\00\00$\00\00\009\00\00\00all BLS keys expected as arguments in this mock\00\a9\00\10\00\0a\00\00\007\00\00\005\00\00\00\a9\00\10\00\0a\00\00\00J\00\00\005\00\00\00no callbacks in contractargument deserialization errorVeccapacity overflow\00\00\80\01\10\00\17\00\00\00n\02\00\00\05\00\00\00src/liballoc/raw_vec.rs\00\06\00\00\00\04\00\00\00\04\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00a formatting trait implementation returned an error\00\06\00\00\00\00\00\00\00\01\00\00\00\0a\00\00\00\04\02\10\00\13\00\00\00J\02\00\00\05\00\00\00src/liballoc/fmt.rs\00(\02\10\00 \00\00\00H\02\10\00\12\00\00\00index out of bounds: the len is  but the index is 00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899\00\00D\03\10\00\16\00\00\00V\04\00\00$\00\00\00D\03\10\00\16\00\00\00L\04\00\00\11\00\00\00src/libcore/fmt/mod.rs\00\00t\03\10\00\00\00\00\00l\03\10\00\02\00\00\00: Error\00unsupported operationinvalid valueinput too longinput too shortattempted to transfer funds via a non-payable functionallocation errorunknown panic occurred\00\18\04\10\00\10\00\00\00panic occurred: \0b\00\00\00\00\00\00\00\01\00\00\00\0c\00\00\00\0d\00\00\00\0e\00\00\00\0f\00\00\00\04\00\00\00\04\00\00\00\10\00\00\00\11\00\00\00\12\00\00\00")
  (data (;1;) (i32.const 1049688) "\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00"))
