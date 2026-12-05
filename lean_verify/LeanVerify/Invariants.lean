import LeanVerify.Transitions
namespace LeanVerify
def entropy_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= entropy_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
