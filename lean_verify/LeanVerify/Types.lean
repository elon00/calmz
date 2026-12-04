-- Grounded in calmz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def calmzUnitCostWei : Nat := 1
def calmzMaxCap : Nat := 10000
def calmzDecimals : Nat := 9
inductive CalmzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
