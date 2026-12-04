import LeanVerify.Invariants
namespace LeanVerify
theorem peakx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : peakxMint st amt val = none := by
  simp [peakxMint, hLock]

theorem peakx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * peakxUnitCostWei) : peakxMint st amt val = none := by
  unfold peakxMint
  simp [Nat.not_le_of_lt hUnder]

theorem peakx_zero_owner_rejected (st : ContractState) :
    peakxAcceptOwner st 0 = none := by
  simp [peakxAcceptOwner]
end LeanVerify
