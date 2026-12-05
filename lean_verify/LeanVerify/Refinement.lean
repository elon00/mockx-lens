import LeanVerify.Correctness
namespace LeanVerify
def mockx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mockx_lensMint mockx_lensInit 2 (2 * mockx_lensUnitCostWei)).isSome = true := by decide
example : mockx_lensMint { mockx_lensInit with locked := 2 } 1 mockx_lensUnitCostWei = none := by decide
example : mockx_lensAcceptOwner mockx_lensInit 0 = none := by decide
end LeanVerify
