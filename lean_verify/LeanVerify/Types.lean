-- Grounded in zkproof (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkproofUnitCostWei : Nat := 1
def zkproofMaxCap : Nat := 10000
def zkproofDecimals : Nat := 9
inductive ZkproofErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
