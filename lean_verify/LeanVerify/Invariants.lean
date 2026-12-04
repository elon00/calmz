import LeanVerify.Transitions
namespace LeanVerify
def calmzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= calmzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
