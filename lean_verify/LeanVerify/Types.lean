-- Grounded in baroreceptor-pressure-mon (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def baroreceptor_pressure_monUnitCostWei : Nat := 100000
def baroreceptor_pressure_monMaxCap : Nat := 10000
def baroreceptor_pressure_monDecimals : Nat := 18
inductive BaroreceptorPressureMonErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
