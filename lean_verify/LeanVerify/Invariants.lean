import LeanVerify.Transitions
namespace LeanVerify
def nodeflow_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nodeflow_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
