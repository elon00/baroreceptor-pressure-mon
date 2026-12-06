import LeanVerify.Correctness
namespace LeanVerify
def baroreceptor_pressure_monInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (baroreceptor_pressure_monMint baroreceptor_pressure_monInit 2 (2 * baroreceptor_pressure_monUnitCostWei)).isSome = true := by decide
example : baroreceptor_pressure_monMint { baroreceptor_pressure_monInit with locked := 2 } 1 baroreceptor_pressure_monUnitCostWei = none := by decide
example : baroreceptor_pressure_monAcceptOwner baroreceptor_pressure_monInit 0 = none := by decide
end LeanVerify
