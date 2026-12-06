import LeanVerify.Correctness
namespace LeanVerify
def wasmx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wasmx_kitMint wasmx_kitInit 2 (2 * wasmx_kitUnitCostWei)).isSome = true := by decide
example : wasmx_kitMint { wasmx_kitInit with locked := 2 } 1 wasmx_kitUnitCostWei = none := by decide
example : wasmx_kitAcceptOwner wasmx_kitInit 0 = none := by decide
end LeanVerify
