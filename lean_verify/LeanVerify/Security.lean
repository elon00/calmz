import LeanVerify.Invariants
namespace LeanVerify
theorem calmz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : calmzMint st amt val = none := by
  simp [calmzMint, hLock]

theorem calmz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * calmzUnitCostWei) : calmzMint st amt val = none := by
  unfold calmzMint
  simp [Nat.not_le_of_lt hUnder]

theorem calmz_zero_owner_rejected (st : ContractState) :
    calmzAcceptOwner st 0 = none := by
  simp [calmzAcceptOwner]
end LeanVerify
