import LeanVerify.Transitions
namespace LeanVerify
def custodSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= custodMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
