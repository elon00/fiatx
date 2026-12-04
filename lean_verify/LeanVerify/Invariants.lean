import LeanVerify.Transitions
namespace LeanVerify
def fiatxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fiatxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
