import LeanVerify.Invariants
namespace LeanVerify
theorem zkreg_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkregMint st amt val = none := by
  simp [zkregMint, hLock]

theorem zkreg_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkregUnitCostWei) : zkregMint st amt val = none := by
  unfold zkregMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkreg_zero_owner_rejected (st : ContractState) :
    zkregAcceptOwner st 0 = none := by
  simp [zkregAcceptOwner]
end LeanVerify
