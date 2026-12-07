.PHONY: test test-wasmer2-amd64 test-short build vmserver clean

VM_VERSION := $(shell git describe --tags --long --dirty --always)

clean:
	go clean -cache -testcache

build:
	go build ./...

vmserver:
ifndef VMSERVER_PATH
	$(error VMSERVER_PATH is undefined)
endif
	go build -o ./cmd/vmserver/vmserver ./cmd/vmserver
	cp ./cmd/vmserver/vmserver ${VMSERVER_PATH}

test:
	go clean -cache -testcache
	VMOAECUTOR="wasmer2" go test ./...
	$(MAKE) test-wasmer2-amd64

# TODO(advisory): remove this target, and its call in `test`, when the advisory is published and CI runs again
# with the patched wasmer fork. The amd64 Singlepass bug (i32.clz/i32.ctz stale upper half) is only in the
# amd64 library, so on Apple Silicon this runs that test with the amd64 library under Rosetta. Elsewhere
# `go test ./...` above already runs it natively, or it can't tell (arm64).
test-wasmer2-amd64:
ifeq ($(shell uname -s)-$(shell uname -m),Darwin-arm64)
	CGO_ENABLED=1 GOARCH=amd64 VMOAECUTOR="wasmer2" go test -run ClzCtz -count=1 ./wasmer2
endif

test-w2: clean
	VMOAECUTOR="wasmer2" go test ./...

test-v: clean
	go test ./... -v

test-serial: clean
	go test ./... -failfast -p 1

test-short: clean
	go test ./... -short

test-short-v: clean
	go test ./... -short -v

test-short-serial:
	go test ./... -short -failfast -p 1

print-api-costs:
	@echo "bigIntOps.go:"
	@grep "func v1_5\|GasSchedule" vmhost/vmhooks/bigIntOps.go | sed -e "/func/ s:func v1_5_\(.*\)(.*:\1:" -e "/GasSchedule/ s:metering.GasSchedule()::"
	@echo "----------------"
	@echo "baseOps.go:"
	@grep "func v1_5\|GasSchedule" vmhost/vmhooks/baseOps.go | sed -e "/func/ s:func v1_5_\(.*\)(.*:\1:" -e "/GasSchedule/ s:metering.GasSchedule()::"
	@echo "----------------"
	@echo "managedei.go:"
	@grep "func v1_5\|GasSchedule" vmhost/vmhooks/managedei.go | sed -e "/func/ s:func v1_5_\(.*\)(.*:\1:" -e "/GasSchedule/ s:metering.GasSchedule()::"
	@echo "----------------"
	@echo "manBufOps.go:"
	@grep "func v1_5\|GasSchedule" vmhost/vmhooks/manBufOps.go | sed -e "/func/ s:func v1_5_\(.*\)(.*:\1:" -e "/GasSchedule/ s:metering.GasSchedule()::"
	@echo "----------------"
	@echo "smallIntOps.go:"
	@grep "func v1_5\|GasSchedule" vmhost/vmhooks/smallIntOps.go | sed -e "/func/ s:func v1_5_\(.*\)(.*:\1:" -e "/GasSchedule/ s:metering.GasSchedule()::"


build-test-contracts: build-test-contracts-drtpy

build-test-contracts-drtpy:
	drtpy contract build --no-optimization ./test/contracts/answer
	drtpy contract build ./test/contracts/async-call-builtin
	drtpy contract build ./test/contracts/async-call-child
	drtpy contract build ./test/contracts/async-call-parent
	drtpy contract build ./test/contracts/breakpoint
	drtpy contract build ./test/contracts/big-floats
	drtpy contract build ./test/contracts/counter
	drtpy contract build ./test/contracts/deployer
	drtpy contract build ./test/contracts/deployer-child
	drtpy contract build ./test/contracts/deployer-fromanother-contract
	drtpy contract build ./test/contracts/deployer-parent
	drtpy contract build ./test/contracts/vmhooks
	drtpy contract build ./test/contracts/erc20
	drtpy contract build ./test/contracts/exchange
	
	drtpy contract build ./test/contracts/exec-dest-ctx-builtin
	drtpy contract build ./test/contracts/exec-dest-ctx-by-caller/child
	drtpy contract build ./test/contracts/exec-dest-ctx-by-caller/parent
	drtpy contract build ./test/contracts/exec-dest-ctx-child
	drtpy contract build ./test/contracts/exec-dest-ctx-dcdt/basic
	drtpy contract build ./test/contracts/exec-dest-ctx-parent
	drtpy contract build ./test/contracts/exec-dest-ctx-recursive
	drtpy contract build ./test/contracts/exec-dest-ctx-recursive-child
	drtpy contract build ./test/contracts/exec-dest-ctx-recursive-parent
	
	drtpy contract build ./test/contracts/exec-same-ctx-child
	drtpy contract build ./test/contracts/exec-same-ctx-parent
	drtpy contract build ./test/contracts/exec-same-ctx-recursive
	drtpy contract build ./test/contracts/exec-same-ctx-recursive-child
	drtpy contract build ./test/contracts/exec-same-ctx-recursive-parent
	drtpy contract build ./test/contracts/exec-same-ctx-simple-child
	drtpy contract build ./test/contracts/exec-same-ctx-simple-parent
	
	drtpy contract build ./test/contracts/exec-sync-ctx-multiple/alpha
	drtpy contract build ./test/contracts/exec-sync-ctx-multiple/beta
	drtpy contract build ./test/contracts/exec-sync-ctx-multiple/delta
	drtpy contract build ./test/contracts/exec-sync-ctx-multiple/gamma
	
	drtpy contract build ./test/contracts/init-correct
	drtpy contract build ./test/contracts/init-simple
	drtpy contract build ./test/contracts/init-wrong
	drtpy contract build ./test/contracts/managed-buffers
	drtpy contract build ./test/contracts/misc
	drtpy contract build --no-optimization ./test/contracts/num-with-fp
	drtpy contract build ./test/contracts/promises
	drtpy contract build ./test/contracts/promises-train
	drtpy contract build ./test/contracts/promises-tracking
	drtpy contract build ./test/contracts/signatures
	drtpy contract build ./test/contracts/timelocks
	drtpy contract build ./test/contracts/upgrader-fromanother-contract

build-delegation:
ifndef SANDBOX
	$(error SANDBOX variable is undefined)
endif
	rm -rf ${SANDBOX}/sc-delegation-rs
	git clone --depth=1 --branch=master https://github.com/DharitriCore/drt-sc-delegation.git ${SANDBOX}/sc-delegation-rs
	rm -rf ${SANDBOX}/sc-delegation-rs/.git
	drtpy contract build ${SANDBOX}/sc-delegation-rs
	drtpy contract test --directory="tests" ${SANDBOX}/sc-delegation-rs
	cp ${SANDBOX}/sc-delegation-rs/output/delegation.wasm ./test/delegation/delegation.wasm


build-dns:
ifndef SANDBOX
	$(error SANDBOX variable is undefined)
endif
	rm -rf ${SANDBOX}/sc-dns-rs
	git clone --depth=1 --branch=master https://github.com/DharitriCore/drt-sc-dns.git ${SANDBOX}/sc-dns-rs
	rm -rf ${SANDBOX}/sc-dns-rs/.git
	drtpy contract build ${SANDBOX}/sc-dns-rs
	drtpy contract test --directory="tests" ${SANDBOX}/sc-dns-rs
	cp ${SANDBOX}/sc-dns-rs/output/dns.wasm ./test/dns/dns.wasm


build-sc-examples:
ifndef SANDBOX
	$(error SANDBOX variable is undefined)
endif
	rm -rf ${SANDBOX}/sc-examples

	drtpy contract new --template=erc20-c --directory ${SANDBOX}/sc-examples erc20-c
	drtpy contract build ${SANDBOX}/sc-examples/erc20-c
	cp ${SANDBOX}/sc-examples/erc20-c/output/wrc20.wasm ./test/erc20/contracts/erc20-c.wasm


build-sc-examples-rs:
ifndef SANDBOX
	$(error SANDBOX variable is undefined)
endif
	rm -rf ${SANDBOX}/sc-examples-rs
	
	drtpy contract new --template=simple-coin --directory ${SANDBOX}/sc-examples-rs simple-coin
	drtpy contract new --template=adder --directory ${SANDBOX}/sc-examples-rs adder
	drtpy contract build ${SANDBOX}/sc-examples-rs/adder
	drtpy contract build ${SANDBOX}/sc-examples-rs/simple-coin
	drtpy contract test ${SANDBOX}/sc-examples-rs/adder
	drtpy contract test ${SANDBOX}/sc-examples-rs/simple-coin
	cp ${SANDBOX}/sc-examples-rs/adder/output/adder.wasm ./test/adder/adder.wasm
	cp ${SANDBOX}/sc-examples-rs/simple-coin/output/simple-coin.wasm ./test/erc20/contracts/simple-coin.wasm

lint-install:
ifeq (,$(wildcard test -f bin/golangci-lint))
	@echo "Installing golint"
	curl -sSfL https://raw.githubusercontent.com/golangci/golangci-lint/master/install.sh | sh -s
endif

run-lint:
	@echo "Running golint"
	bin/golangci-lint run --max-issues-per-linter 0 --max-same-issues 0 --timeout=2m

lint: lint-install run-lint
