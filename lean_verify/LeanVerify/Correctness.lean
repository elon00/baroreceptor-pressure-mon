import LeanVerify.Security
namespace LeanVerify
theorem baroreceptor_pressure_mon_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : baroreceptor_pressure_monMint st amt val = some st') :
    st'.totalSupply <= baroreceptor_pressure_monMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold baroreceptor_pressure_monMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem baroreceptor_pressure_mon_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : baroreceptor_pressure_monMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold baroreceptor_pressure_monMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
