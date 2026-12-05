import LeanVerify.Correctness
namespace LeanVerify
def zkregInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkregMint zkregInit 2 (2 * zkregUnitCostWei)).isSome = true := by decide
example : zkregMint { zkregInit with locked := 2 } 1 zkregUnitCostWei = none := by decide
example : zkregAcceptOwner zkregInit 0 = none := by decide
end LeanVerify
