-- Grounded in attack (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def attackUnitCostWei : Nat := 1
def attackMaxCap : Nat := 10000
def attackDecimals : Nat := 9
inductive AttackErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
