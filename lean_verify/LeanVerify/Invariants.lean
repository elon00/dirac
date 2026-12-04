import LeanVerify.Transitions
namespace LeanVerify
def diracSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= diracMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
