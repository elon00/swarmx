import LeanVerify.Transitions
namespace LeanVerify
def swarmxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= swarmxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
