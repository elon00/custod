import LeanVerify.Invariants
namespace LeanVerify
theorem custod_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : custodMint st amt val = none := by
  simp [custodMint, hLock]

theorem custod_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * custodUnitCostWei) : custodMint st amt val = none := by
  unfold custodMint
  simp [Nat.not_le_of_lt hUnder]

theorem custod_zero_owner_rejected (st : ContractState) :
    custodAcceptOwner st 0 = none := by
  simp [custodAcceptOwner]
end LeanVerify
