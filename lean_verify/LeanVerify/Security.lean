import LeanVerify.Invariants
namespace LeanVerify
theorem franc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : francMint st amt val = none := by
  simp [francMint, hLock]

theorem franc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * francUnitCostWei) : francMint st amt val = none := by
  unfold francMint
  simp [Nat.not_le_of_lt hUnder]

theorem franc_zero_owner_rejected (st : ContractState) :
    francAcceptOwner st 0 = none := by
  simp [francAcceptOwner]
end LeanVerify
