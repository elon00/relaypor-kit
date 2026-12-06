import LeanVerify.Correctness
namespace LeanVerify
def relaypor_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (relaypor_kitMint relaypor_kitInit 2 (2 * relaypor_kitUnitCostWei)).isSome = true := by decide
example : relaypor_kitMint { relaypor_kitInit with locked := 2 } 1 relaypor_kitUnitCostWei = none := by decide
example : relaypor_kitAcceptOwner relaypor_kitInit 0 = none := by decide
end LeanVerify
