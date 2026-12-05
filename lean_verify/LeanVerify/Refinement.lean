import LeanVerify.Correctness
namespace LeanVerify
def nodeflow_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nodeflow_kitMint nodeflow_kitInit 2 (2 * nodeflow_kitUnitCostWei)).isSome = true := by decide
example : nodeflow_kitMint { nodeflow_kitInit with locked := 2 } 1 nodeflow_kitUnitCostWei = none := by decide
example : nodeflow_kitAcceptOwner nodeflow_kitInit 0 = none := by decide
end LeanVerify
