import LeanVerify.Transitions
namespace LeanVerify
def prunex_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= prunex_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
