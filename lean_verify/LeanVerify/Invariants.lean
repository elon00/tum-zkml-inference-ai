import LeanVerify.Transitions
namespace LeanVerify
def tum_zkml_inference_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_zkml_inference_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
