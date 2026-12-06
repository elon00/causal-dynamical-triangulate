import LeanVerify.Transitions
namespace LeanVerify
def causal_dynamical_triangulateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= causal_dynamical_triangulateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
