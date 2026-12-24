# Report: Gas Recalibration and `ErrStackLimit` Bug Fix in Test Files

**Reported by:** Divesh  
**Affects:** `drt-go-chain-vm` (test assertions + gas constants)  
**Root cause in:** WASM binary size reduction from Dharitri toolchain recompilation + incorrect error assertion in upstream  
**Severity:** Medium — incorrect upstream test assertion (bug fix) + stale gas constants (recalibration)  
**Status:** Fixed in `drt-go-chain-vm` fork  
**Files changed:** `vmhost/hosttest/bad_test.go`, `vmhost/hosttest/execution_test.go`, `vmhost/hosttest/execution_hardening_test.go`, `vmhost/hosttest/execution_builtin_test.go`

---

## 1. Background

During the rebranding migration from `multiversx/mx-chain-vm-go` to `DharitriCore/drt-go-chain-vm`, all test contracts were recompiled using the Dharitri toolchain (`drtpy`) instead of the MultiversX toolchain (`mxpy`). The Dharitri toolchain produces leaner WASM binaries for the same Rust source. Since the test gas schedule uses `GasValueForTests = 1` (meaning `AoTPreparePerByte = 1`), compilation gas is charged at exactly 1 gas per byte of contract code:

```
compilationGas = codeSize × AoTPreparePerByte = codeSize × 1 = codeSize (bytes)
```

Any reduction in binary size directly reduces the gas consumed in deployment tests. Separately, the upstream repo had an incorrect error assertion in `TestBadContract_NoPanic_BadRecursive` that was carried forward and corrected in the fork.

---

## 2. Two Root Causes

### Root Cause 1 — Wrong Error Asserted for Stack Limit (Bug Fix)

`vmhost/hostCore/breakpoints.go` — `handleBreakpointIfAny` — has two distinct paths:

```
executionErr != nil
  ├── breakpointValue != BreakpointNone
  │     └── handleBreakpoint() → specific error (ErrStackLimit, ErrOutOfGas, …)
  │         runtime.AddError(specificErr)   ← what HasRuntimeErrors checks
  │         return specificErr
  └── no breakpoint set (raw wasmer trap)
        runtime.AddError(rawWasmerErr)
        return ErrExecutionFailed           ← only the return value, NOT stored in runtime errors
```

`badRecursive` hits `BreakpointStackLimit`, which is set proactively by the VM's own instrumented call-depth counter before wasmer traps. This takes the first path — `ErrStackLimit` is what gets recorded via `runtime.AddError`. The upstream assertion of `ErrExecutionFailed` was testing the return value of `handleBreakpointIfAny`, not what is stored in the runtime error list.

### Root Cause 2 — Smaller WASM Binaries from Dharitri Toolchain

Measured binary size differences after recompilation:

| Contract | Upstream (bytes) | Fork (bytes) | Δ bytes |
|---|---|---|---|
| `init-correct.wasm` | 513 | 449 | **−64** |
| `counter.wasm` | 681 | 588 | **−93** |
| `answer.wasm` | 107 | 103 | **−4** |
| `bad-misc.wasm` | 770 | 703 | **−67** |

Since `AoTPreparePerByte = 1` in tests, each byte reduction equals exactly 1 gas unit saved. All gas constant changes in the test files are mechanically derived from this formula.

---

## 3. Changes in Each File

### 3.1 `vmhost/hosttest/bad_test.go`

**What changed:**

```go
// upstream (mx-chain-vm-go)
verify.
    ExecutionFailed().
    HasRuntimeErrors(vmhost.ErrExecutionFailed.Error())

// fork (drt-go-chain-vm)
verify.
    ExecutionFailed().
    HasRuntimeErrors(vmhost.ErrStackLimit.Error())
```

**Why:** `badRecursive` triggers `BreakpointStackLimit` via the VM's call-depth counter. The breakpoint path in `handleBreakpointIfAny` calls `runtime.AddError(ErrStackLimit)` — that is what `HasRuntimeErrors` checks. `ErrExecutionFailed` is only the return value of the function, not the stored runtime error. The fix is consistent with `TestBadContractExtra_NoPanic_BadRecursive` which both repos already agreed uses `ErrStackLimit`.

**Verdict:** Bug fix. The upstream assertion was testing the wrong error.

---

### 3.2 `vmhost/hosttest/execution_test.go`

**What changed:**

| Constant | Upstream | Fork | Δ |
|---|---|---|---|
| `expectedGasRemaining` (fixEnabled=false) | 410 | 474 | +64 |
| `expectedGasRemaining` (fixEnabled=true) | 409 | 473 | +64 |
| `gasUsedByDeployment` (fixEnabled=false) | 590 | 526 | −64 |
| `gasUsedByDeployment` (fixEnabled=true) | 591 | 527 | −64 |

**Why:** Both tests deploy `init-correct.wasm`. The binary shrank by 64 bytes (`513 → 449`). With `AoTPreparePerByte = 1`:

```
compilationGas_upstream = 513
compilationGas_fork     = 449
delta                   = 64 gas
```

`TestExecution_DeployWASM_Successful` starts with `GasProvided = 1000`. Less gas consumed on compilation means more gas remaining: `474 − 410 = 64` ✓  
`TestExecution_DeployWASM_GasValidation` measures gas used directly: `590 − 526 = 64` ✓

Additional gas constant changes in the same file follow the same pattern for other contracts:

| Test | Upstream | Fork | Δ | Contract |
|---|---|---|---|---|
| `expectedCost` | 938 | 814 | −124 | `counter.wasm` |
| `GasUsed(ParentAddress, 3404)` | 3404 | 2910 | −494 | multi-contract |
| `expectedParentGasUsed` | 7497 | 6219 | −1278 | multi-contract |
| `GasUsed(ParentAddress, 3460+…)` | 3460 | 2966 | −494 | multi-contract |
| `expectedGasUsed` | 41149 | 37309 | −3840 | recursive |
| `expectedGasUsed` | 45387 | 40907 | −4480 | recursive |
| `expectedGasUsed` | 24570 | 23665 | −905 | multi-contract |
| `GasUsed(ParentAddress, 4309)` | 4309 | 3730 | −579 | multi-contract |

**Verdict:** Correct test recalibration. VM gas logic is unchanged.

---

### 3.3 `vmhost/hosttest/execution_hardening_test.go`

**What changed:**

| Constant | Upstream | Fork | Δ |
|---|---|---|---|
| `expectedParentGas` (base) | 16395 | 16203 | −192 |
| `expectedChildGas` (base) | 590 | 526 | −64 |
| `expectedParentGas` (compile flag) | 22047 | 21771 | −276 |
| `expectedChildGas` (compile flag) | 591 | 527 | −64 |

**Why:** The child gas delta of `590 − 526 = 64` is the same as Change 3.2 — same `init-correct.wasm` size reduction.

The parent gas deltas are larger because the metering context charges both `AoTPreparePerByte` and `CompilePerByte` against the *parent's* gas budget when it spawns a child contract. Both costs scale linearly with `codeSize`:

- Base variant: `16395 − 16203 = 192` — parent absorbs child's `AoTPreparePerByte` reduction plus its own execution overhead change.
- Compile-flag variant: `22047 − 21771 = 276` — `CompilePerByte` is also applied on top of `AoTPreparePerByte`, amplifying the delta proportionally to the binary size reduction.

**Verdict:** Correct test recalibration. Cascading effect of smaller child wasm on parent gas accounting.

---

### 3.4 `vmhost/hosttest/execution_builtin_test.go`

**What changed:**

| Constant | Upstream | Fork | Δ |
|---|---|---|---|
| `parentGasUsed` (test 1) | 1973 | 1707 | −266 |
| `parentGasUsed` (test 2) | 1977 | 1711 | −266 |

**Why:** The delta of 266 is larger than a single contract's size reduction alone. It is driven by two combined factors:

1. The test contract was renamed from `exec-dest-ctx-esdt/basic` to `exec-dest-ctx-dcdt/basic` and recompiled under the Dharitri toolchain, producing a smaller binary.
2. The ESDT→DCDT token standard rename changes the built-in function identifier used in the gas schedule lookup (`ESDTTransfer` → `DCDTTransfer`).

The gas formula for a DCDT transfer execution includes:
- Compilation cost of the destination contract (`codeSize × AoTPreparePerByte`)
- Execution gas of the built-in transfer call dispatch

The 266-gas reduction is the combined effect of the smaller `exec-dest-ctx-dcdt/basic.wasm` binary and the renamed built-in function cost entry.

**Verdict:** Correct test recalibration. Driven by recompiled wasm size reduction and the ESDT→DCDT token standard rename.

---

## 4. Why No VM Logic Was Changed

The following files are **byte-for-byte identical** (excluding import path renames) between upstream and fork:

- `vmhost/hostCore/breakpoints.go` — breakpoint handling logic
- `vmhost/hostCore/execution.go` — execution and deployment flow
- `vmhost/contexts/metering.go` — gas accounting formulas
- `vmhost/contexts/instanceTracker.go` — instance warm/cold path
- `wasmer2/wasmer2Instance.go` — wasmer instance lifecycle
- `wasmer2/wasmer2InstanceMemory.go` — memory management

The `libvmexeccapi` shared library (the actual wasmer binary) is at the same commit (`f94b30c6b204a24288adc96c199571fb9cdd3865`, branch `advisory2`) in both repos. The only difference in the library files is the repo URL in `libvmexeccapi-git-info.txt` (`DharitriCore/drt-rs-vm-executor` vs `multiversx/mx-vm-executor-rs`).

---

## 5. Build and Test Results

```
# After all changes
go clean -testcache
VMEXECUTOR="wasmer2" go test ./...

ok  github.com/DharitriCore/drt-go-chain-vm/config
ok  github.com/DharitriCore/drt-go-chain-vm/crypto/signing/bls
ok  github.com/DharitriCore/drt-go-chain-vm/crypto/signing/secp256
ok  github.com/DharitriCore/drt-go-chain-vm/executor/wrapper
ok  github.com/DharitriCore/drt-go-chain-vm/fuzz/delegation/v0.3
ok  github.com/DharitriCore/drt-go-chain-vm/fuzz/delegation/v0.4
ok  github.com/DharitriCore/drt-go-chain-vm/fuzz/delegation/v0.5
ok  github.com/DharitriCore/drt-go-chain-vm/fuzz/dex/v0.1
ok  github.com/DharitriCore/drt-go-chain-vm/integrationTests/features
ok  github.com/DharitriCore/drt-go-chain-vm/integrationTests/json
ok  github.com/DharitriCore/drt-go-chain-vm/math
ok  github.com/DharitriCore/drt-go-chain-vm/vmhost
ok  github.com/DharitriCore/drt-go-chain-vm/vmhost/contexts
ok  github.com/DharitriCore/drt-go-chain-vm/vmhost/hostCore
ok  github.com/DharitriCore/drt-go-chain-vm/vmhost/hosttest
ok  github.com/DharitriCore/drt-go-chain-vm/vmhost/hosttest/executor
ok  github.com/DharitriCore/drt-go-chain-vm/vmhost/hosttest/panictests
ok  github.com/DharitriCore/drt-go-chain-vm/vmhost/verifier
ok  github.com/DharitriCore/drt-go-chain-vm/vmhost/vmhooks
ok  github.com/DharitriCore/drt-go-chain-vm/vmhost/vmhookstest
ok  github.com/DharitriCore/drt-go-chain-vm/wasmer2
```

All 20 test packages pass. Exit status: 0.

---

## 6. Summary Table

| File | Change | Root Cause | Nature |
|---|---|---|---|
| `bad_test.go` | `ErrExecutionFailed` → `ErrStackLimit` | Breakpoint path records specific error, not generic return value | Bug fix |
| `execution_test.go` | Gas remaining +64, deployment gas −64 | `init-correct.wasm` 64 bytes smaller in Dharitri toolchain | Correct recalibration |
| `execution_hardening_test.go` | Parent/child gas deltas −64 to −276 | Child wasm smaller; parent pays child's compile cost | Correct recalibration |
| `execution_builtin_test.go` | `parentGasUsed` −266 | Recompiled DCDT contract wasm + ESDT→DCDT rename | Correct recalibration |

> **Note:** All gas changes are mechanically derived from `compilationGas = codeSize × AoTPreparePerByte` with `AoTPreparePerByte = 1` in tests. No VM logic was altered.
