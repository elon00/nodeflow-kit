import LeanVerify.Invariants
namespace LeanVerify
theorem nodeflow_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nodeflow_kitMint st amt val = none := by
  simp [nodeflow_kitMint, hLock]

theorem nodeflow_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nodeflow_kitUnitCostWei) : nodeflow_kitMint st amt val = none := by
  unfold nodeflow_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem nodeflow_kit_zero_owner_rejected (st : ContractState) :
    nodeflow_kitAcceptOwner st 0 = none := by
  simp [nodeflow_kitAcceptOwner]
end LeanVerify
