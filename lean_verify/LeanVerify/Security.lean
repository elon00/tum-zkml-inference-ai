import LeanVerify.Invariants
namespace LeanVerify
theorem tum_zkml_inference_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_zkml_inference_aiMint st amt val = none := by
  simp [tum_zkml_inference_aiMint, hLock]

theorem tum_zkml_inference_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_zkml_inference_aiUnitCostWei) : tum_zkml_inference_aiMint st amt val = none := by
  unfold tum_zkml_inference_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_zkml_inference_ai_zero_owner_rejected (st : ContractState) :
    tum_zkml_inference_aiAcceptOwner st 0 = none := by
  simp [tum_zkml_inference_aiAcceptOwner]
end LeanVerify
