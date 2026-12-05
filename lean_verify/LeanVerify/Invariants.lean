import LeanVerify.Transitions
namespace LeanVerify
def zkregSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkregMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
