import LeanVerify.Transitions
namespace LeanVerify
def relaypor_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= relaypor_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
