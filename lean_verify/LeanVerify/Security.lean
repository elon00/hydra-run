import LeanVerify.Invariants
namespace LeanVerify
theorem hydra_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hydra_runMint st amt val = none := by
  simp [hydra_runMint, hLock]

theorem hydra_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hydra_runUnitCostWei) : hydra_runMint st amt val = none := by
  unfold hydra_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem hydra_run_zero_owner_rejected (st : ContractState) :
    hydra_runAcceptOwner st 0 = none := by
  simp [hydra_runAcceptOwner]
end LeanVerify
