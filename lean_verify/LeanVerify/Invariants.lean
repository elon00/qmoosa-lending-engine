import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_lending_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_lending_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
