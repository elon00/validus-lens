import LeanVerify.Security
namespace LeanVerify
theorem validus_lens_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : validus_lensMint st amt val = some st') :
    st'.totalSupply <= validus_lensMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold validus_lensMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem validus_lens_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : validus_lensMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold validus_lensMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
