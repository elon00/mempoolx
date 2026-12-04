import LeanVerify.Invariants
namespace LeanVerify
theorem mempoolx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mempoolxMint st amt val = none := by
  simp [mempoolxMint, hLock]

theorem mempoolx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mempoolxUnitCostWei) : mempoolxMint st amt val = none := by
  unfold mempoolxMint
  simp [Nat.not_le_of_lt hUnder]

theorem mempoolx_zero_owner_rejected (st : ContractState) :
    mempoolxAcceptOwner st 0 = none := by
  simp [mempoolxAcceptOwner]
end LeanVerify
