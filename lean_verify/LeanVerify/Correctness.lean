import LeanVerify.Security
namespace LeanVerify
theorem sloth_verifiable_delay_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : sloth_verifiable_delayMint st amt val = some st') :
    st'.totalSupply <= sloth_verifiable_delayMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold sloth_verifiable_delayMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem sloth_verifiable_delay_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : sloth_verifiable_delayMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold sloth_verifiable_delayMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
