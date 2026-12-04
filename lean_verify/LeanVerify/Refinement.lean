import LeanVerify.Correctness
namespace LeanVerify
def attackInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (attackMint attackInit 2 (2 * attackUnitCostWei)).isSome = true := by decide
example : attackMint { attackInit with locked := 2 } 1 attackUnitCostWei = none := by decide
example : attackAcceptOwner attackInit 0 = none := by decide
end LeanVerify
