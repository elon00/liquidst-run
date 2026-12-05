import LeanVerify.Correctness
namespace LeanVerify
def liquidst_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (liquidst_runMint liquidst_runInit 2 (2 * liquidst_runUnitCostWei)).isSome = true := by decide
example : liquidst_runMint { liquidst_runInit with locked := 2 } 1 liquidst_runUnitCostWei = none := by decide
example : liquidst_runAcceptOwner liquidst_runInit 0 = none := by decide
end LeanVerify
