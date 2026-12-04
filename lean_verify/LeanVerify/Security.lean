import LeanVerify.Invariants
namespace LeanVerify
theorem clonx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : clonxMint st amt val = none := by
  simp [clonxMint, hLock]

theorem clonx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * clonxUnitCostWei) : clonxMint st amt val = none := by
  unfold clonxMint
  simp [Nat.not_le_of_lt hUnder]

theorem clonx_zero_owner_rejected (st : ContractState) :
    clonxAcceptOwner st 0 = none := by
  simp [clonxAcceptOwner]
end LeanVerify
