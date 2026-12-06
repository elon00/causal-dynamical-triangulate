import LeanVerify.Correctness
namespace LeanVerify
def causal_dynamical_triangulateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (causal_dynamical_triangulateMint causal_dynamical_triangulateInit 2 (2 * causal_dynamical_triangulateUnitCostWei)).isSome = true := by decide
example : causal_dynamical_triangulateMint { causal_dynamical_triangulateInit with locked := 2 } 1 causal_dynamical_triangulateUnitCostWei = none := by decide
example : causal_dynamical_triangulateAcceptOwner causal_dynamical_triangulateInit 0 = none := by decide
end LeanVerify
