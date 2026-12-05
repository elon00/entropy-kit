-- Grounded in entropy-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def entropy_kitUnitCostWei : Nat := 100000
def entropy_kitMaxCap : Nat := 10000
def entropy_kitDecimals : Nat := 18
inductive EntropyKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
