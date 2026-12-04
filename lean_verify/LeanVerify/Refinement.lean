import LeanVerify.Correctness
namespace LeanVerify
def diracInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (diracMint diracInit 2 (2 * diracUnitCostWei)).isSome = true := by decide
example : diracMint { diracInit with locked := 2 } 1 diracUnitCostWei = none := by decide
example : diracAcceptOwner diracInit 0 = none := by decide
end LeanVerify
