import LeanVerify.Transitions
namespace LeanVerify
def algobharat_supplychain_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= algobharat_supplychain_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
