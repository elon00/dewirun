import LeanVerify.Correctness
namespace LeanVerify
def dewirunInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dewirunMint dewirunInit 2 (2 * dewirunUnitCostWei)).isSome = true := by decide
example : dewirunMint { dewirunInit with locked := 2 } 1 dewirunUnitCostWei = none := by decide
example : dewirunAcceptOwner dewirunInit 0 = none := by decide
end LeanVerify
