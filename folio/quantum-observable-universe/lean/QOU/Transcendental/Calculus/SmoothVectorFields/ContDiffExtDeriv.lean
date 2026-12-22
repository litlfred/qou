import QOU.Transcendental.Calculus.SmoothVectorFields.FunLinearToCEv

/-!
# `SmoothVectorFields`, step 8 of 14: `contDiff_extDeriv`

Split from `QOU.Transcendental.Calculus.SmoothVectorFields` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 contDiff_extDeriv
-/

open scoped ContDiff
noncomputable section
namespace QOU.Transcendental.SmoothVectorFields
open VectorField QOU.LieDerivative
variable {𝕜 : Type*} [RCLike 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {n : ℕ}

lemma contDiff_extDeriv {φ : E → E [⋀^Fin n]→L[𝕜] 𝕜} (hφ : ContDiff 𝕜 ∞ φ) :
    ContDiff 𝕜 ∞ (extDeriv φ) := by
  have := (ContinuousAlternatingMap.alternatizeUncurryFinCLM 𝕜 E 𝕜).contDiff.comp
    (hφ.fderiv_right (m := ∞) top_add_one_le)
  convert this using 1
end QOU.Transcendental.SmoothVectorFields
end
