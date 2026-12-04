import LeanVerify.Correctness
namespace LeanVerify
def fiatxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fiatxMint fiatxInit 2 (2 * fiatxUnitCostWei)).isSome = true := by decide
example : fiatxMint { fiatxInit with locked := 2 } 1 fiatxUnitCostWei = none := by decide
example : fiatxAcceptOwner fiatxInit 0 = none := by decide
end LeanVerify
