import LeanVerify.Transitions
namespace LeanVerify
def hydra_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hydra_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
