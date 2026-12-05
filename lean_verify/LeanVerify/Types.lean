-- Grounded in bifrost-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bifrost_runUnitCostWei : Nat := 100000
def bifrost_runMaxCap : Nat := 10000
def bifrost_runDecimals : Nat := 18
inductive BifrostRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
