-- Grounded in swarmx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def swarmxUnitCostWei : Nat := 100000
def swarmxMaxCap : Nat := 10000
def swarmxDecimals : Nat := 18
inductive SwarmxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
