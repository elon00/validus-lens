import LeanVerify.Correctness
namespace LeanVerify
def validus_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (validus_lensMint validus_lensInit 2 (2 * validus_lensUnitCostWei)).isSome = true := by decide
example : validus_lensMint { validus_lensInit with locked := 2 } 1 validus_lensUnitCostWei = none := by decide
example : validus_lensAcceptOwner validus_lensInit 0 = none := by decide
end LeanVerify
