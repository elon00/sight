-- Grounded in sight (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sightUnitCostWei : Nat := 1
def sightMaxCap : Nat := 10000
def sightDecimals : Nat := 9
inductive SightErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
