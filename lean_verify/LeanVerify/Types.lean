-- Grounded in nodeflow-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nodeflow_kitUnitCostWei : Nat := 100000
def nodeflow_kitMaxCap : Nat := 10000
def nodeflow_kitDecimals : Nat := 18
inductive NodeflowKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
