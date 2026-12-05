import LeanVerify.Transitions
namespace LeanVerify
def bifrost_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bifrost_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
