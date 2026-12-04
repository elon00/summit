import LeanVerify.Transitions
namespace LeanVerify
def summitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= summitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
