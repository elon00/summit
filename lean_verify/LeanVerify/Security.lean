import LeanVerify.Invariants
namespace LeanVerify
theorem summit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : summitMint st amt val = none := by
  simp [summitMint, hLock]

theorem summit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * summitUnitCostWei) : summitMint st amt val = none := by
  unfold summitMint
  simp [Nat.not_le_of_lt hUnder]

theorem summit_zero_owner_rejected (st : ContractState) :
    summitAcceptOwner st 0 = none := by
  simp [summitAcceptOwner]
end LeanVerify
