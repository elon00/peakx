import LeanVerify.Transitions
namespace LeanVerify
def peakxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= peakxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
