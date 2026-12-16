# Issue Report: Missing `NewDCDTTransferParserWithEnableEpochs` and Broken `parseMultiDCDTNFTTransfer` in `drt-go-chain-vm-common`

**Reported by:** Divesh  
**Affects:** `drt-go-chain-vm` (build failure + silent logic regression)  
**Root cause in:** `drt-go-chain-vm-common` — `parsers/dcdtTransferParser.go`  
**Severity:** Critical — build-breaking compilation errors + incorrect multi-DCDT transfer parsing logic at runtime  
**Status:** Fixed and published — `drt-go-chain-vm-common @ commit 416e07db5639e4cc133f2ee6303a31b6c616255b`  
**Fix PR/Commit:** https://github.com/DharitriCore/drt-go-chain-vm-common/commit/416e07db5639e4cc133f2ee6303a31b6c616255b  
**vm-common version in use:** `v0.0.0-20261207105834-416e07db5639`

---

## 1. Background

During the rebranding migration from `multiversx/mx-chain-vm-common-go` to `DharitriCore/drt-go-chain-vm-common`, the upstream `mx-chain-vm-common-go@v1.7.4` had two constructor functions for the ESDT/DCDT transfer parser:

```go
// Constructor 1 — basic, marshaller only
func NewESDTTransferParser(
    marshaller vmcommon.Marshalizer,
) (*esdtTransferParser, error)

// Constructor 2 — with epoch-aware behaviour
func NewESDTTransferParserWithEnableEpochs(
    marshaller vmcommon.Marshalizer,
    enableEpochsHandler vmcommon.EnableEpochsHandler,
) (*esdtTransferParser, error)
```

Source: `github.com/multiversx/mx-chain-vm-common-go@v1.7.4/parsers/esdtTransferParser.go:46`

The `WithEnableEpochs` variant existed because `parseMultiESDTNFTTransfer` had 3 distinct code paths gated behind `FixRawHooksCopyGasLimitsFlag`. The `enableEpochsHandler` was stored on the struct and consulted at parse time to decide how to decode multi-DCDT NFT transfer arguments.

---

## 2. Two Problems Introduced in `drt-go-chain-vm-common`

### Problem 1 — Constructor API Dropped (Build-Breaking)

The `dcdtTransferParser` struct was simplified to remove `enableEpochsHandler`:

**Before (`mx-chain-vm-common-go@v1.7.4`):**
```go
type esdtTransferParser struct {
    marshaller          vmcommon.Marshalizer
    enableEpochsHandler vmcommon.EnableEpochsHandler  // present
}
```

**After (`drt-go-chain-vm-common @ commit 0cad233e2e3d` — before fix):**
```go
type dcdtTransferParser struct {
    marshaller vmcommon.Marshalizer  // enableEpochsHandler REMOVED
}
```

`NewDCDTTransferParserWithEnableEpochs` was not carried over — silently dropped with no deprecation notice, no alias, no compile-time shim.

### Problem 2 — Flag-Gated Logic Regressed (Silent Runtime Bug)

The original `parseMultiESDTNFTTransfer` had 3 distinct behaviours controlled by `FixRawHooksCopyGasLimitsFlag`:

```go
// mx-chain-vm-common-go@v1.7.4 — full flag-gated logic
fixFlagEnabled := !check.IfNil(e.enableEpochsHandler) &&
    e.enableEpochsHandler.IsFlagEnabled(vmcommon.FixRawHooksCopyGasLimitsFlag)

isSenderLeg := fixFlagEnabled && len(rcvAddr) > 0 && bytes.Equal(sndAddr, rcvAddr)
if isSenderLeg && len(args[0]) != len(rcvAddr) {
    return nil, ErrNotEnoughArguments  // strict validation only when flag ON
}
isFirstArgumentAnAddress := isSenderLeg ||
    (fixFlagEnabled && len(rcvAddr) > 0 && bytes.Equal(args[0], rcvAddr)) ||  // flag ON path
    (!fixFlagEnabled && len(args[0]) == len(rcvAddr) && !numOfTransfer.IsUint64())  // flag OFF path
```

The DharitriCore version collapsed all three into only the flag-OFF heuristic:

```go
// drt-go-chain-vm-common @ 0cad233e — regressed to flag-OFF path only
isFirstArgumentAnAddress := len(args[0]) == len(rcvAddr) && !numOfTransfer.IsUint64()
```

This means the DharitriCore version was unconditionally running the **old pre-flag encoding logic**, regardless of whether `FixCorrectSmallIntAndGasLimitsFlag` (the DharitriCore rename of `FixRawHooksCopyGasLimitsFlag`) is active or not. The `sndAddr` parameter was also dropped from `parseMultiDCDTNFTTransfer`'s signature entirely, making the `isSenderLeg` check impossible.

---

## 3. Exact Build Errors in `drt-go-chain-vm`

Running `go build ./...` in `drt-go-chain-vm` produced:

```
# github.com/DharitriCore/drt-go-chain-vm/scenario
scenario/vmBuilder.go:81:37: undefined: parsers.NewDCDTTransferParserWithEnableEpochs

# github.com/DharitriCore/drt-go-chain-vm/integrationTests/features
integrationTests/features/pureFunctionUtil.go:50:37: undefined: parsers.NewDCDTTransferParserWithEnableEpochs

# github.com/DharitriCore/drt-go-chain-vm/testcommon
testcommon/testHostBuilder.go:140:38: undefined: parsers.NewDCDTTransferParserWithEnableEpochs
```

---

## 4. Affected Call Sites in `drt-go-chain-vm`

### 4.1 `scenario/vmBuilder.go` — line 81

Main VM scenario executor used by all `.scen.json` scenario tests.

```go
dcdtTransferParser, err := parsers.NewDCDTTransferParserWithEnableEpochs(
    worldmock.WorldMarshalizer,
    world.EnableEpochsHandler,  // MockWorld's epoch handler
)
```

### 4.2 `integrationTests/features/pureFunctionUtil.go` — line 50

Executor for pure-function integration tests (big float, big int, crypto, etc.).

```go
enableEpochsHandler := worldmock.EnableEpochsHandlerStubNoFlags()
dcdtTransferParser, err := parsers.NewDCDTTransferParserWithEnableEpochs(
    worldmock.WorldMarshalizer,
    enableEpochsHandler,  // stub with ALL flags returning false — tests pre-activation state
)
```

`EnableEpochsHandlerStubNoFlags()` is significant — it was intentionally testing the parser in a pre-flag state. Silently discarding this handler means these tests no longer test what they claim to test.

### 4.3 `testcommon/testHostBuilder.go` — line 140

Default path for constructing the DCDT parser in virtually every unit and integration test.

```go
if check.IfNil(thb.vmHostParameters.DCDTTransferParser) {
    dcdtTransferParser, err := parsers.NewDCDTTransferParserWithEnableEpochs(
        worldmock.WorldMarshalizer,
        thb.vmHostParameters.EnableEpochsHandler,
    )
    require.Nil(thb.tb, err)
    thb.vmHostParameters.DCDTTransferParser = dcdtTransferParser
}
```

This is the most critical call site — breaking it breaks the entire test infrastructure of vm.

---

## 5. The Correct Fix Applied

### 5.1 Changes to `parsers/dcdtTransferParser.go`

**a) Restored `enableEpochsHandler` field on the struct:**

```go
type dcdtTransferParser struct {
    marshaller          vmcommon.Marshalizer
    enableEpochsHandler vmcommon.EnableEpochsHandler  // restored
}
```

**b) `NewDCDTTransferParserWithEnableEpochs` — proper constructor with nil checks, wires handler into struct:**

```go
func NewDCDTTransferParserWithEnableEpochs(
    marshaller vmcommon.Marshalizer,
    enableEpochsHandler vmcommon.EnableEpochsHandler,
) (*dcdtTransferParser, error) {
    if check.IfNil(marshaller) {
        return nil, ErrNilMarshalizer
    }
    if check.IfNil(enableEpochsHandler) {
        return nil, ErrNilEnableEpochsHandler
    }
    return &dcdtTransferParser{
        marshaller:          marshaller,
        enableEpochsHandler: enableEpochsHandler,
    }, nil
}
```

**c) `parseMultiDCDTNFTTransfer` — restored full 3-path flag branching, `sndAddr` parameter restored:**

```go
func (e *dcdtTransferParser) parseMultiDCDTNFTTransfer(sndAddr, rcvAddr []byte, args [][]byte) (...) {
    fixFlagEnabled := !check.IfNil(e.enableEpochsHandler) &&
        e.enableEpochsHandler.IsFlagEnabled(vmcommon.FixCorrectSmallIntAndGasLimitsFlag)
    isSenderLeg := fixFlagEnabled && len(rcvAddr) > 0 && bytes.Equal(sndAddr, rcvAddr)
    if isSenderLeg && len(args[0]) != len(rcvAddr) {
        return nil, ErrNotEnoughArguments
    }
    isFirstArgumentAnAddress := isSenderLeg ||
        (fixFlagEnabled && len(rcvAddr) > 0 && bytes.Equal(args[0], rcvAddr)) ||
        (!fixFlagEnabled && len(args[0]) == len(rcvAddr) && !numOfTransfer.IsUint64())
    ...
}
```

**d) `ParseDCDTTransfers` dispatch updated** to pass `sndAddr` through to `parseMultiDCDTNFTTransfer`.

### 5.2 Changes to `parsers/errors.go`

Added `ErrNilEnableEpochsHandler` to the parsers package (was missing entirely):

```go
var ErrNilEnableEpochsHandler = errors.New("nil enable epochs handler")
```

### 5.3 Changes to `common.go` (root vmcommon package)

Added `FixCorrectSmallIntAndGasLimitsFlag` to the root package so the parser can reference it as `vmcommon.FixCorrectSmallIntAndGasLimitsFlag`, mirroring how `FixRawHooksCopyGasLimitsFlag` was in the root package in v1.7.4:

```go
// FixCorrectSmallIntAndGasLimitsFlag defines the flag that activates raw hooks copy gas limits and built-in hardening
const FixCorrectSmallIntAndGasLimitsFlag core.EnableEpochFlag = "FixCorrectSmallIntAndGasLimitsFlag"
```

Note: This flag already existed in `builtInFunctions/flags.go` but was not exported from the root package, making it unreachable from the `parsers` package without a circular import.

### 5.4 `go.mod` in `drt-go-chain-vm`

Once the fix was published at commit `416e07db5639`, the `go.mod` was updated to the new pseudo-version and the local `replace` directive was removed:

```
github.com/DharitriCore/drt-go-chain-vm-common v0.0.0-20261207105834-416e07db5639
```

`go mod tidy` was run to update `go.sum` with the new remote module hash.

### 5.5 Build and Test Results

```
# drt-go-chain-vm-common
go build ./...   → clean, 0 errors
go test ./...    → ok (7 packages, 0 failures)

# drt-go-chain-vm
go build ./...   → clean, 0 errors
```

---

## 6. Why the Correct Fix Was Necessary (Impact Analysis)

### 6.1 `drt-go-chain-vm` — Build Failure Without the Fix

Without the fix, any developer or CI pipeline pulling `drt-go-chain-vm-common @ 0cad233e` would get:

```
undefined: parsers.NewDCDTTransferParserWithEnableEpochs
```

across 3 files. `go build ./...` fails completely — no VM binary can be produced.

### 6.2 Why a Simple Shim Was Not Acceptable

A shim that accepts and discards `enableEpochsHandler` (the first approach considered) would have compiled but introduced a silent runtime regression:

- When `FixCorrectSmallIntAndGasLimitsFlag` is active, `MultiDCDTNFTTransfer` transactions where `sndAddr == rcvAddr` (self-transfers) would have `RcvAddr` resolved incorrectly — the strict `bytes.Equal(args[0], rcvAddr)` check would be skipped, falling back to the weaker length+not-uint64 heuristic.
- The `isSenderLeg` strict validation (`len(args[0]) != len(rcvAddr) → ErrNotEnoughArguments`) would never trigger, meaning malformed multi-transfer arguments that should be rejected would be silently accepted and parsed incorrectly.
- Integration tests using `EnableEpochsHandlerStubNoFlags()` would pass but test the wrong code path — claiming to test pre-flag behaviour while actually running the same path as post-flag, giving false confidence.

### 6.3 All Scenario Tests Would Remain Broken

`scenario/vmBuilder.go` is the entry point for every `.scen.json` scenario test. With the build broken, the entire scenario test suite (`cmd/scenariostest`) cannot compile or run — including all smart contract integration tests, delegation tests, DEX fuzz tests, and DNS tests.

### 6.4 Downstream Impact on `drt-go-chain-node` / `chain-go`

`drt-go-chain-vm` is consumed by the blockchain node (`drt-go-chain`). The DCDT transfer parser is on the critical path for every `MultiDCDTNFTTransfer` built-in function call. With the wrong flag path:

- On-chain `MultiDCDTNFTTransfer` transactions with `FixCorrectSmallIntAndGasLimitsFlag` active would have `RcvAddr` resolved by the wrong logic. In edge cases where `args[0]` has the same byte length as `rcvAddr` but is not an address (e.g. a large token count), the parser would incorrectly treat it as a destination address, corrupting the transfer recipient.
- This is a consensus-breaking bug — different nodes running different versions of vm-common would parse the same transaction differently, causing state divergence.
- Smart contracts relying on `MultiDCDTNFTTransfer` self-transfers (sender == receiver, used in certain DeFi patterns) would have transfers routed to the wrong address silently.

### 6.5 Impact on Any Future Repo Importing `drt-go-chain-vm-common/parsers`

Any future repository (e.g. chain API, indexer, tooling) that imports `parsers.NewDCDTTransferParserWithEnableEpochs` directly would fail to build immediately. Since this function was part of the public API of `mx-chain-vm-common-go@v1.7.4`, any repo migrated from the multiversx codebase using this constructor would hit the same build failure.

---

## 7. Flag Naming: `FixRawHooksCopyGasLimitsFlag` → `FixCorrectSmallIntAndGasLimitsFlag`

The flag was renamed during the DharitriCore migration:

| Original (`mx-chain-vm-common-go@v1.7.4`) | DharitriCore (`drt-go-chain-vm-common`) |
|---|---|
| `FixRawHooksCopyGasLimitsFlag` in root `common.go` | `FixCorrectSmallIntAndGasLimitsFlag` in `builtInFunctions/flags.go` only |

The flag was also moved out of the root package into `builtInFunctions/flags.go`, making it unreachable from `parsers/` without a circular import. The fix adds it to the root `common.go` so it is accessible as `vmcommon.FixCorrectSmallIntAndGasLimitsFlag` from any package that imports the root module.

---

## 8. Changes Made in Official `drt-go-chain-vm-common`

All changes were applied and published at commit `416e07db5639e4cc133f2ee6303a31b6c616255b`:

| # | File | Change |
|---|---|---|
| 1 | `parsers/dcdtTransferParser.go` | Restored `enableEpochsHandler vmcommon.EnableEpochsHandler` field on `dcdtTransferParser` struct |
| 2 | `parsers/dcdtTransferParser.go` | Added proper `NewDCDTTransferParserWithEnableEpochs` constructor with nil checks for both params |
| 3 | `parsers/dcdtTransferParser.go` | Restored `sndAddr` parameter on `parseMultiDCDTNFTTransfer` and full 3-path `FixCorrectSmallIntAndGasLimitsFlag` branching logic |
| 4 | `parsers/dcdtTransferParser.go` | Updated `ParseDCDTTransfers` dispatch to pass `sndAddr` to `parseMultiDCDTNFTTransfer` |
| 5 | `parsers/errors.go` | Added `ErrNilEnableEpochsHandler` |
| 6 | `common.go` | Exported `FixCorrectSmallIntAndGasLimitsFlag` from root package |

`drt-go-chain-vm/go.mod` was updated to `v0.0.0-20261207105834-416e07db5639` and the local `replace` directive removed.

---

## 9. Summary Table

| Item | Detail |
|---|---|
| Missing function | `parsers.NewDCDTTransferParserWithEnableEpochs` |
| Missing from | `drt-go-chain-vm-common` — `parsers/dcdtTransferParser.go` |
| Present in upstream | `mx-chain-vm-common-go@v1.7.4` — `parsers/esdtTransferParser.go:46` |
| Second bug | `parseMultiDCDTNFTTransfer` regressed to flag-OFF heuristic only, `sndAddr` param dropped |
| Flag renamed | `FixRawHooksCopyGasLimitsFlag` → `FixCorrectSmallIntAndGasLimitsFlag`, moved out of root package |
| vm call sites broken | `scenario/vmBuilder.go:81`, `integrationTests/features/pureFunctionUtil.go:50`, `testcommon/testHostBuilder.go:140` |
| Build error type | Compile-time: `undefined: parsers.NewDCDTTransferParserWithEnableEpochs` |
| Runtime risk if shim used | Wrong `RcvAddr` on self-transfer `MultiDCDTNFTTransfer` when flag is active — potential consensus divergence |
| Fix published at | https://github.com/DharitriCore/drt-go-chain-vm-common/commit/416e07db5639e4cc133f2ee6303a31b6c616255b |
| vm-common version | `v0.0.0-20261207105834-416e07db5639` |
| Build result after fix | `go build ./...` clean in both vm-common and vm |
| Test result after fix | `go test ./...` — all 7 packages pass in vm-common |
| Downstream risk if not fixed | vm build broken, chain-go wrong tx parsing, any future repo using this API fails to build |
