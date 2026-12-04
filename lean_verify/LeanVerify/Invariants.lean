import LeanVerify.Transitions
namespace LeanVerify
def attackSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= attackMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
