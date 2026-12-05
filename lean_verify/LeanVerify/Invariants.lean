import LeanVerify.Transitions
namespace LeanVerify
def gasless_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gasless_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
