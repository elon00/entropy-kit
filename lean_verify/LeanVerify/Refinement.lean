import LeanVerify.Correctness
namespace LeanVerify
def entropy_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (entropy_kitMint entropy_kitInit 2 (2 * entropy_kitUnitCostWei)).isSome = true := by decide
example : entropy_kitMint { entropy_kitInit with locked := 2 } 1 entropy_kitUnitCostWei = none := by decide
example : entropy_kitAcceptOwner entropy_kitInit 0 = none := by decide
end LeanVerify
