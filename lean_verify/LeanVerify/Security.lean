import LeanVerify.Invariants
namespace LeanVerify
theorem dewirun_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dewirunMint st amt val = none := by
  simp [dewirunMint, hLock]

theorem dewirun_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dewirunUnitCostWei) : dewirunMint st amt val = none := by
  unfold dewirunMint
  simp [Nat.not_le_of_lt hUnder]

theorem dewirun_zero_owner_rejected (st : ContractState) :
    dewirunAcceptOwner st 0 = none := by
  simp [dewirunAcceptOwner]
end LeanVerify
