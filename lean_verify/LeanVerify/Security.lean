import LeanVerify.Invariants
namespace LeanVerify
theorem causal_dynamical_triangulate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : causal_dynamical_triangulateMint st amt val = none := by
  simp [causal_dynamical_triangulateMint, hLock]

theorem causal_dynamical_triangulate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * causal_dynamical_triangulateUnitCostWei) : causal_dynamical_triangulateMint st amt val = none := by
  unfold causal_dynamical_triangulateMint
  simp [Nat.not_le_of_lt hUnder]

theorem causal_dynamical_triangulate_zero_owner_rejected (st : ContractState) :
    causal_dynamical_triangulateAcceptOwner st 0 = none := by
  simp [causal_dynamical_triangulateAcceptOwner]
end LeanVerify
