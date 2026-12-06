import LeanVerify.State
namespace LeanVerify
def causal_dynamical_triangulateMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * causal_dynamical_triangulateUnitCostWei then none
  else if st.totalSupply + amount > causal_dynamical_triangulateMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def causal_dynamical_triangulateAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
