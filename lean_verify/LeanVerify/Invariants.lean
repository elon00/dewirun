import LeanVerify.Transitions
namespace LeanVerify
def dewirunSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dewirunMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
