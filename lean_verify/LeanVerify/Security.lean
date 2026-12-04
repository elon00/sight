import LeanVerify.Invariants
namespace LeanVerify
theorem sight_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sightMint st amt val = none := by
  simp [sightMint, hLock]

theorem sight_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sightUnitCostWei) : sightMint st amt val = none := by
  unfold sightMint
  simp [Nat.not_le_of_lt hUnder]

theorem sight_zero_owner_rejected (st : ContractState) :
    sightAcceptOwner st 0 = none := by
  simp [sightAcceptOwner]
end LeanVerify
