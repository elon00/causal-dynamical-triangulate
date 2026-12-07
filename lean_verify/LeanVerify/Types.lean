-- Grounded in causal-dynamical-triangulate (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def causal_dynamical_triangulateUnitCostWei : Nat := 100000
def causal_dynamical_triangulateMaxCap : Nat := 10000
def causal_dynamical_triangulateDecimals : Nat := 18
inductive CausalDynamicalTriangulateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
