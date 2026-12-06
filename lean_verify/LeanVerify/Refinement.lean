import LeanVerify.Correctness
namespace LeanVerify
def prunex_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (prunex_kitMint prunex_kitInit 2 (2 * prunex_kitUnitCostWei)).isSome = true := by decide
example : prunex_kitMint { prunex_kitInit with locked := 2 } 1 prunex_kitUnitCostWei = none := by decide
example : prunex_kitAcceptOwner prunex_kitInit 0 = none := by decide
end LeanVerify
