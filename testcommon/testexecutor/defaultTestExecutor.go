// Package testexecutor provides with a default executor for testing
package testexecutor

import (
	"fmt"
	"os"
	"testing"

	"github.com/DharitriCore/drt-go-chain-vm/executor"
	"github.com/DharitriCore/drt-go-chain-vm/wasmer2"
)

// EnvVMOAECUTOR is the name of the environment variable that controls the default test executor
var EnvVMOAECUTOR = "VMOAECUTOR"

// ExecWasmer2 is the value of the EnvVMOAECUTOR variable which selects Wasmer 2
var ExecWasmer2 = "wasmer2"

var defaultExecutorString = ExecWasmer2

// NewDefaultTestExecutorFactory instantiates an executor factory based on the $VMOAECUTOR environment variable
func NewDefaultTestExecutorFactory(tb testing.TB) executor.ExecutorAbstractFactory {
	execStr := getVMExecutorString()

	if execStr == ExecWasmer2 {
		return wasmer2.ExecutorFactory()
	}

	if tb == (testing.TB)(nil) {
		panic(fmt.Sprintf("executor %s not recognized", execStr))
	}
	tb.Fatalf("executor %s not recognized", execStr)

	return nil
}

func getVMExecutorString() string {
	execStr := os.Getenv(EnvVMOAECUTOR)

	if len(execStr) == 0 {
		execStr = defaultExecutorString
	}

	return execStr
}
