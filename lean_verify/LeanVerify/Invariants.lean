import LeanVerify.Transitions
namespace LeanVerify
def themis_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= themis_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
