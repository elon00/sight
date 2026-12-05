import LeanVerify.Correctness
namespace LeanVerify
def sightInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sightMint sightInit 2 (2 * sightUnitCostWei)).isSome = true := by decide
example : sightMint { sightInit with locked := 2 } 1 sightUnitCostWei = none := by decide
example : sightAcceptOwner sightInit 0 = none := by decide
end LeanVerify
