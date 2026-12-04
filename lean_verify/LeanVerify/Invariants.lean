import LeanVerify.Transitions
namespace LeanVerify
def francSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= francMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
