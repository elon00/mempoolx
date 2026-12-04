-- Grounded in mempoolx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mempoolxUnitCostWei : Nat := 100000
def mempoolxMaxCap : Nat := 10000
def mempoolxDecimals : Nat := 18
inductive MempoolxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
