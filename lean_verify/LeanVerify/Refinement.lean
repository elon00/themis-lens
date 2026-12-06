import LeanVerify.Correctness
namespace LeanVerify
def themis_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (themis_lensMint themis_lensInit 2 (2 * themis_lensUnitCostWei)).isSome = true := by decide
example : themis_lensMint { themis_lensInit with locked := 2 } 1 themis_lensUnitCostWei = none := by decide
example : themis_lensAcceptOwner themis_lensInit 0 = none := by decide
end LeanVerify
