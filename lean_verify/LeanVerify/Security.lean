import LeanVerify.Invariants
namespace LeanVerify
theorem baroreceptor_pressure_mon_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : baroreceptor_pressure_monMint st amt val = none := by
  simp [baroreceptor_pressure_monMint, hLock]

theorem baroreceptor_pressure_mon_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * baroreceptor_pressure_monUnitCostWei) : baroreceptor_pressure_monMint st amt val = none := by
  unfold baroreceptor_pressure_monMint
  simp [Nat.not_le_of_lt hUnder]

theorem baroreceptor_pressure_mon_zero_owner_rejected (st : ContractState) :
    baroreceptor_pressure_monAcceptOwner st 0 = none := by
  simp [baroreceptor_pressure_monAcceptOwner]
end LeanVerify
