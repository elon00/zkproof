import LeanVerify.Invariants
namespace LeanVerify
theorem zkproof_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkproofMint st amt val = none := by
  simp [zkproofMint, hLock]

theorem zkproof_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkproofUnitCostWei) : zkproofMint st amt val = none := by
  unfold zkproofMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkproof_zero_owner_rejected (st : ContractState) :
    zkproofAcceptOwner st 0 = none := by
  simp [zkproofAcceptOwner]
end LeanVerify
