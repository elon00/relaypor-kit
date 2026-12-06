import LeanVerify.Invariants
namespace LeanVerify
theorem relaypor_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : relaypor_kitMint st amt val = none := by
  simp [relaypor_kitMint, hLock]

theorem relaypor_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * relaypor_kitUnitCostWei) : relaypor_kitMint st amt val = none := by
  unfold relaypor_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem relaypor_kit_zero_owner_rejected (st : ContractState) :
    relaypor_kitAcceptOwner st 0 = none := by
  simp [relaypor_kitAcceptOwner]
end LeanVerify
