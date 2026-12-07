import LeanVerify.Security
namespace LeanVerify
theorem pica_smart_aggregator_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : pica_smart_aggregatorMint st amt val = some st') :
    st'.totalSupply <= pica_smart_aggregatorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold pica_smart_aggregatorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem pica_smart_aggregator_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : pica_smart_aggregatorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold pica_smart_aggregatorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
