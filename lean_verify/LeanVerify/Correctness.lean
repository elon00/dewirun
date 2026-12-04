import LeanVerify.Security
namespace LeanVerify
theorem dewirun_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : dewirunMint st amt val = some st') :
    st'.totalSupply <= dewirunMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold dewirunMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem dewirun_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : dewirunMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold dewirunMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
