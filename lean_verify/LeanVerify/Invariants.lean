import LeanVerify.Transitions
namespace LeanVerify
def sloth_verifiable_delaySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sloth_verifiable_delayMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
