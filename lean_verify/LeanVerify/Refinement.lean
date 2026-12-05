import LeanVerify.Correctness
namespace LeanVerify
def gasless_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gasless_kitMint gasless_kitInit 2 (2 * gasless_kitUnitCostWei)).isSome = true := by decide
example : gasless_kitMint { gasless_kitInit with locked := 2 } 1 gasless_kitUnitCostWei = none := by decide
example : gasless_kitAcceptOwner gasless_kitInit 0 = none := by decide
end LeanVerify
