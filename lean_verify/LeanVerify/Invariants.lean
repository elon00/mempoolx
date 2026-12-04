import LeanVerify.Transitions
namespace LeanVerify
def mempoolxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mempoolxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
