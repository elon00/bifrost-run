import LeanVerify.Invariants
namespace LeanVerify
theorem bifrost_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bifrost_runMint st amt val = none := by
  simp [bifrost_runMint, hLock]

theorem bifrost_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bifrost_runUnitCostWei) : bifrost_runMint st amt val = none := by
  unfold bifrost_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem bifrost_run_zero_owner_rejected (st : ContractState) :
    bifrost_runAcceptOwner st 0 = none := by
  simp [bifrost_runAcceptOwner]
end LeanVerify
