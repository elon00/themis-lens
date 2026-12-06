-- Grounded in themis-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def themis_lensUnitCostWei : Nat := 100000
def themis_lensMaxCap : Nat := 10000
def themis_lensDecimals : Nat := 18
inductive ThemisLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
