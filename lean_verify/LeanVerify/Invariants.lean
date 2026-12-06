import LeanVerify.Transitions
namespace LeanVerify
def hades_shadow_ledgerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hades_shadow_ledgerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
