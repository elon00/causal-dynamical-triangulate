import LeanVerify.Security
namespace LeanVerify
theorem causal_dynamical_triangulate_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : causal_dynamical_triangulateMint st amt val = some st') :
    st'.totalSupply <= causal_dynamical_triangulateMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold causal_dynamical_triangulateMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem causal_dynamical_triangulate_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : causal_dynamical_triangulateMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold causal_dynamical_triangulateMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
