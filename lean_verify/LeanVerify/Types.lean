-- Grounded in liquidst-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def liquidst_runUnitCostWei : Nat := 100000
def liquidst_runMaxCap : Nat := 10000
def liquidst_runDecimals : Nat := 18
inductive LiquidstRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
