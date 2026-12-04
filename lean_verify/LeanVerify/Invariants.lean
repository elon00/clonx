import LeanVerify.Transitions
namespace LeanVerify
def clonxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= clonxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
