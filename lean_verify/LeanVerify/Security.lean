import LeanVerify.Invariants
namespace LeanVerify
theorem liquidst_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : liquidst_runMint st amt val = none := by
  simp [liquidst_runMint, hLock]

theorem liquidst_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * liquidst_runUnitCostWei) : liquidst_runMint st amt val = none := by
  unfold liquidst_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem liquidst_run_zero_owner_rejected (st : ContractState) :
    liquidst_runAcceptOwner st 0 = none := by
  simp [liquidst_runAcceptOwner]
end LeanVerify
