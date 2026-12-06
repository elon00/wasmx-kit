import LeanVerify.Transitions
namespace LeanVerify
def wasmx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wasmx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
