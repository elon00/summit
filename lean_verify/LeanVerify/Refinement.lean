import LeanVerify.Correctness
namespace LeanVerify
def summitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (summitMint summitInit 2 (2 * summitUnitCostWei)).isSome = true := by decide
example : summitMint { summitInit with locked := 2 } 1 summitUnitCostWei = none := by decide
example : summitAcceptOwner summitInit 0 = none := by decide
end LeanVerify
