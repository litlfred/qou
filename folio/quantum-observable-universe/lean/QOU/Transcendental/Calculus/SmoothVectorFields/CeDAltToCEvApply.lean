import QOU.Transcendental.Calculus.SmoothVectorFields.CeDAltToCEv

/-!
# `SmoothVectorFields`, step 11 of 14: `ceDAlt_toCEv_apply`

Split from `QOU.Transcendental.Calculus.SmoothVectorFields` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 ceDAlt_toCEv_apply
-/

open scoped ContDiff
noncomputable section
namespace QOU.Transcendental.SmoothVectorFields
open VectorField QOU.LieDerivative
variable {𝕜 : Type*} [RCLike 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {n : ℕ}

/-- Pointwise form of `ceDAlt_toCEv`. -/
theorem ceDAlt_toCEv_apply [FiniteDimensional 𝕜 E] (φ : E → E [⋀^Fin n]→L[𝕜] 𝕜)
    (hφ : ContDiff 𝕜 ∞ φ) (v : Fin (n + 1) → SVF 𝕜 E) (y : E) :
    ceDAlt (toCEv φ hφ) v y = extDeriv φ y (fun i => v i y) := by
  rw [ceDAlt_toCEv]; rfl
end QOU.Transcendental.SmoothVectorFields
end
