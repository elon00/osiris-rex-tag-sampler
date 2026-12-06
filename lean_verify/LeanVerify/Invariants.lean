import LeanVerify.Transitions
namespace LeanVerify
def osiris_rex_tag_samplerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= osiris_rex_tag_samplerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
