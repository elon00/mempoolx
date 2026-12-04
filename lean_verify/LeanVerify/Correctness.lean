import LeanVerify.Security
namespace LeanVerify
theorem mempoolx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : mempoolxMint st amt val = some st') :
    st'.totalSupply <= mempoolxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold mempoolxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem mempoolx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : mempoolxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold mempoolxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
