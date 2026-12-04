import LeanVerify.Invariants
namespace LeanVerify
theorem attack_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : attackMint st amt val = none := by
  simp [attackMint, hLock]

theorem attack_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * attackUnitCostWei) : attackMint st amt val = none := by
  unfold attackMint
  simp [Nat.not_le_of_lt hUnder]

theorem attack_zero_owner_rejected (st : ContractState) :
    attackAcceptOwner st 0 = none := by
  simp [attackAcceptOwner]
end LeanVerify
