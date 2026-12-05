import LeanVerify.Invariants
namespace LeanVerify
theorem prunex_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : prunex_kitMint st amt val = none := by
  simp [prunex_kitMint, hLock]

theorem prunex_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * prunex_kitUnitCostWei) : prunex_kitMint st amt val = none := by
  unfold prunex_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem prunex_kit_zero_owner_rejected (st : ContractState) :
    prunex_kitAcceptOwner st 0 = none := by
  simp [prunex_kitAcceptOwner]
end LeanVerify
