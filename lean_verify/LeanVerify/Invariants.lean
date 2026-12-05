import LeanVerify.Transitions
namespace LeanVerify
def keyguard_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= keyguard_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
