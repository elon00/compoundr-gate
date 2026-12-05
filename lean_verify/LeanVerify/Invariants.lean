import LeanVerify.Transitions
namespace LeanVerify
def compoundr_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= compoundr_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
