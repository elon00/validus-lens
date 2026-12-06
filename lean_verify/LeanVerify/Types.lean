-- Grounded in validus-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def validus_lensUnitCostWei : Nat := 100000
def validus_lensMaxCap : Nat := 10000
def validus_lensDecimals : Nat := 18
inductive ValidusLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
