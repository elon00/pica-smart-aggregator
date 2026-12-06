import LeanVerify.Transitions
namespace LeanVerify
def pica_smart_aggregatorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pica_smart_aggregatorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
