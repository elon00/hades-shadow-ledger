import LeanVerify.Security
namespace LeanVerify
theorem hades_shadow_ledger_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hades_shadow_ledgerMint st amt val = some st') :
    st'.totalSupply <= hades_shadow_ledgerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hades_shadow_ledgerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hades_shadow_ledger_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hades_shadow_ledgerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hades_shadow_ledgerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
