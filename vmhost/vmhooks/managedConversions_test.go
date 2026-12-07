package vmhooks

import (
	"encoding/binary"
	"math/big"
	"testing"

	contextmock "github.com/DharitriCore/drt-go-chain-vm/mock/context"
	"github.com/DharitriCore/drt-go-chain-vm/vmhost"
	"github.com/stretchr/testify/require"
)

type mockManagedTypesForTransfer struct {
	vmhost.ManagedTypesContext
	bytesMap  map[int32][]byte
	bigIntMap map[int32]*big.Int
}

func (m *mockManagedTypesForTransfer) GetBytes(handle int32) ([]byte, error) {
	return m.bytesMap[handle], nil
}

func (m *mockManagedTypesForTransfer) ConsumeGasForBytes(_ []byte) error {
	return nil
}

func (m *mockManagedTypesForTransfer) GetBigInt(handle int32) (*big.Int, error) {
	return m.bigIntMap[handle], nil
}

func (m *mockManagedTypesForTransfer) ConsumeGasForBigIntCopy(_ ...*big.Int) error {
	return nil
}

func TestReadDCDTTransfer_SignValidation(t *testing.T) {
	t.Parallel()

	managedTypesCtx := &mockManagedTypesForTransfer{
		bytesMap: map[int32][]byte{
			1: []byte("TEST-123456"),
		},
		bigIntMap: map[int32]*big.Int{
			10: big.NewInt(100),
			11: big.NewInt(0),
			12: big.NewInt(-50),
		},
	}

	// 1. When FixCorrectSmallIntAndGasLimitsFlag is disabled: no sign check in vmhooks
	runtimeCtxDisabled := &contextmock.RuntimeContextMock{
		FixCorrectSmallIntAndGasLimitsFunc: func() bool { return false },
	}

	dataPos := make([]byte, 16)
	binary.BigEndian.PutUint32(dataPos[0:4], 1)
	binary.BigEndian.PutUint64(dataPos[4:12], 0)
	binary.BigEndian.PutUint32(dataPos[12:16], 10)

	transfer, err := readDCDTTransfer(managedTypesCtx, runtimeCtxDisabled, dataPos)
	require.Nil(t, err)
	require.Equal(t, big.NewInt(100), transfer.DCDTValue)

	dataZero := make([]byte, 16)
	binary.BigEndian.PutUint32(dataZero[0:4], 1)
	binary.BigEndian.PutUint64(dataZero[4:12], 0)
	binary.BigEndian.PutUint32(dataZero[12:16], 11)

	transferZero, err := readDCDTTransfer(managedTypesCtx, runtimeCtxDisabled, dataZero)
	require.Nil(t, err)
	require.Equal(t, big.NewInt(0), transferZero.DCDTValue)

	dataNeg := make([]byte, 16)
	binary.BigEndian.PutUint32(dataNeg[0:4], 1)
	binary.BigEndian.PutUint64(dataNeg[4:12], 0)
	binary.BigEndian.PutUint32(dataNeg[12:16], 12)

	transferNeg, err := readDCDTTransfer(managedTypesCtx, runtimeCtxDisabled, dataNeg)
	require.Nil(t, err)
	require.Equal(t, big.NewInt(-50), transferNeg.DCDTValue)

	// 2. When FixCorrectSmallIntAndGasLimitsFlag is enabled: strictly negative values are rejected
	runtimeCtxEnabled := &contextmock.RuntimeContextMock{
		FixCorrectSmallIntAndGasLimitsFunc: func() bool { return true },
	}

	transfer, err = readDCDTTransfer(managedTypesCtx, runtimeCtxEnabled, dataPos)
	require.Nil(t, err)
	require.Equal(t, big.NewInt(100), transfer.DCDTValue)

	transferZero, err = readDCDTTransfer(managedTypesCtx, runtimeCtxEnabled, dataZero)
	require.Nil(t, err)
	require.Equal(t, big.NewInt(0), transferZero.DCDTValue)

	_, err = readDCDTTransfer(managedTypesCtx, runtimeCtxEnabled, dataNeg)
	require.Equal(t, vmhost.ErrTransferNegativeValue, err)
}
