import LeanVerify.Security
namespace LeanVerify
theorem osiris_rex_tag_sampler_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : osiris_rex_tag_samplerMint st amt val = some st') :
    st'.totalSupply <= osiris_rex_tag_samplerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold osiris_rex_tag_samplerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem osiris_rex_tag_sampler_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : osiris_rex_tag_samplerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold osiris_rex_tag_samplerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
