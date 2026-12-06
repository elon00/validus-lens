import LeanVerify.Transitions
namespace LeanVerify
def validus_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= validus_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
