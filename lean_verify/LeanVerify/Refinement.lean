import LeanVerify.Correctness
namespace LeanVerify
def peakxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (peakxMint peakxInit 2 (2 * peakxUnitCostWei)).isSome = true := by decide
example : peakxMint { peakxInit with locked := 2 } 1 peakxUnitCostWei = none := by decide
example : peakxAcceptOwner peakxInit 0 = none := by decide
end LeanVerify
