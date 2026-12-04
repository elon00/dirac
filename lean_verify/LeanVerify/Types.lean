-- Grounded in dirac (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def diracUnitCostWei : Nat := 1
def diracMaxCap : Nat := 10000
def diracDecimals : Nat := 9
inductive DiracErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
