-- Grounded in mockx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mockx_lensUnitCostWei : Nat := 100000
def mockx_lensMaxCap : Nat := 10000
def mockx_lensDecimals : Nat := 18
inductive MockxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
