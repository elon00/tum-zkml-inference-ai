import LeanVerify.Correctness
namespace LeanVerify
def tum_zkml_inference_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tum_zkml_inference_aiMint tum_zkml_inference_aiInit 2 (2 * tum_zkml_inference_aiUnitCostWei)).isSome = true := by decide
example : tum_zkml_inference_aiMint { tum_zkml_inference_aiInit with locked := 2 } 1 tum_zkml_inference_aiUnitCostWei = none := by decide
example : tum_zkml_inference_aiAcceptOwner tum_zkml_inference_aiInit 0 = none := by decide
end LeanVerify
