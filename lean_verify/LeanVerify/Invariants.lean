import LeanVerify.Transitions
namespace LeanVerify
def liquidst_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= liquidst_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
