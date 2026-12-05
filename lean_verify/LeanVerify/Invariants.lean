import LeanVerify.Transitions
namespace LeanVerify
def zkproofSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkproofMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
