-- Grounded in tum-zkml-inference-ai (contracts/TUMZKMLProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def tum_zkml_inference_aiUnitCostWei : Nat := 100000
def tum_zkml_inference_aiMaxCap : Nat := 10000
def tum_zkml_inference_aiDecimals : Nat := 9
inductive TumZkmlInferenceAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
