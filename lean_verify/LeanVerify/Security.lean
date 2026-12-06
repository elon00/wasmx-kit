import LeanVerify.Invariants
namespace LeanVerify
theorem wasmx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wasmx_kitMint st amt val = none := by
  simp [wasmx_kitMint, hLock]

theorem wasmx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wasmx_kitUnitCostWei) : wasmx_kitMint st amt val = none := by
  unfold wasmx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem wasmx_kit_zero_owner_rejected (st : ContractState) :
    wasmx_kitAcceptOwner st 0 = none := by
  simp [wasmx_kitAcceptOwner]
end LeanVerify
