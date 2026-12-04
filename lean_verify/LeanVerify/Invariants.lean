import LeanVerify.Transitions
namespace LeanVerify
def sightSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sightMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
