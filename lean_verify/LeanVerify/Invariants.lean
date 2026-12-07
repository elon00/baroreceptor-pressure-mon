import LeanVerify.Transitions
namespace LeanVerify
def baroreceptor_pressure_monSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= baroreceptor_pressure_monMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
