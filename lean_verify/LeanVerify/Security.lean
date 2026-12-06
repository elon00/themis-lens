import LeanVerify.Invariants
namespace LeanVerify
theorem themis_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : themis_lensMint st amt val = none := by
  simp [themis_lensMint, hLock]

theorem themis_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * themis_lensUnitCostWei) : themis_lensMint st amt val = none := by
  unfold themis_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem themis_lens_zero_owner_rejected (st : ContractState) :
    themis_lensAcceptOwner st 0 = none := by
  simp [themis_lensAcceptOwner]
end LeanVerify
