import LeanVerify.Transitions
namespace LeanVerify
def haloSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= haloMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
