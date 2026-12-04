import LeanVerify.Transitions
namespace LeanVerify
def saberxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= saberxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
