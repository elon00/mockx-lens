import LeanVerify.Invariants
namespace LeanVerify
theorem mockx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mockx_lensMint st amt val = none := by
  simp [mockx_lensMint, hLock]

theorem mockx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mockx_lensUnitCostWei) : mockx_lensMint st amt val = none := by
  unfold mockx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem mockx_lens_zero_owner_rejected (st : ContractState) :
    mockx_lensAcceptOwner st 0 = none := by
  simp [mockx_lensAcceptOwner]
end LeanVerify
