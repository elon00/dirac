import LeanVerify.Invariants
namespace LeanVerify
theorem dirac_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : diracMint st amt val = none := by
  simp [diracMint, hLock]

theorem dirac_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * diracUnitCostWei) : diracMint st amt val = none := by
  unfold diracMint
  simp [Nat.not_le_of_lt hUnder]

theorem dirac_zero_owner_rejected (st : ContractState) :
    diracAcceptOwner st 0 = none := by
  simp [diracAcceptOwner]
end LeanVerify
