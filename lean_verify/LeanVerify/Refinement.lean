import LeanVerify.Correctness
namespace LeanVerify
def swarmxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (swarmxMint swarmxInit 2 (2 * swarmxUnitCostWei)).isSome = true := by decide
example : swarmxMint { swarmxInit with locked := 2 } 1 swarmxUnitCostWei = none := by decide
example : swarmxAcceptOwner swarmxInit 0 = none := by decide
end LeanVerify
