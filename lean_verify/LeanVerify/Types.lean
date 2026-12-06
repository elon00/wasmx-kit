-- Grounded in wasmx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wasmx_kitUnitCostWei : Nat := 100000
def wasmx_kitMaxCap : Nat := 10000
def wasmx_kitDecimals : Nat := 18
inductive WasmxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
