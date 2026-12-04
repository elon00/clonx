import LeanVerify.Correctness
namespace LeanVerify
def clonxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (clonxMint clonxInit 2 (2 * clonxUnitCostWei)).isSome = true := by decide
example : clonxMint { clonxInit with locked := 2 } 1 clonxUnitCostWei = none := by decide
example : clonxAcceptOwner clonxInit 0 = none := by decide
end LeanVerify
