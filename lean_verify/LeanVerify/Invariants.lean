import LeanVerify.Transitions
namespace LeanVerify
def mockx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mockx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
