import LeanVerify.Invariants
namespace LeanVerify
theorem fiatx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fiatxMint st amt val = none := by
  simp [fiatxMint, hLock]

theorem fiatx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fiatxUnitCostWei) : fiatxMint st amt val = none := by
  unfold fiatxMint
  simp [Nat.not_le_of_lt hUnder]

theorem fiatx_zero_owner_rejected (st : ContractState) :
    fiatxAcceptOwner st 0 = none := by
  simp [fiatxAcceptOwner]
end LeanVerify
