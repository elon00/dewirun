-- Grounded in dewirun (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dewirunUnitCostWei : Nat := 100000
def dewirunMaxCap : Nat := 10000
def dewirunDecimals : Nat := 18
inductive DewirunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
