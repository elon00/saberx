import LeanVerify.Correctness
namespace LeanVerify
def saberxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (saberxMint saberxInit 2 (2 * saberxUnitCostWei)).isSome = true := by decide
example : saberxMint { saberxInit with locked := 2 } 1 saberxUnitCostWei = none := by decide
example : saberxAcceptOwner saberxInit 0 = none := by decide
end LeanVerify
