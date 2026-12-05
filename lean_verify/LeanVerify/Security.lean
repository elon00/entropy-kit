import LeanVerify.Invariants
namespace LeanVerify
theorem entropy_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : entropy_kitMint st amt val = none := by
  simp [entropy_kitMint, hLock]

theorem entropy_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * entropy_kitUnitCostWei) : entropy_kitMint st amt val = none := by
  unfold entropy_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem entropy_kit_zero_owner_rejected (st : ContractState) :
    entropy_kitAcceptOwner st 0 = none := by
  simp [entropy_kitAcceptOwner]
end LeanVerify
