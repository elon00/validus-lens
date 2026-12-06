import LeanVerify.Invariants
namespace LeanVerify
theorem validus_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : validus_lensMint st amt val = none := by
  simp [validus_lensMint, hLock]

theorem validus_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * validus_lensUnitCostWei) : validus_lensMint st amt val = none := by
  unfold validus_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem validus_lens_zero_owner_rejected (st : ContractState) :
    validus_lensAcceptOwner st 0 = none := by
  simp [validus_lensAcceptOwner]
end LeanVerify
