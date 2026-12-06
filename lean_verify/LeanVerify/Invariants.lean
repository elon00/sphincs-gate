import LeanVerify.Transitions
namespace LeanVerify
def sphincs_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sphincs_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
