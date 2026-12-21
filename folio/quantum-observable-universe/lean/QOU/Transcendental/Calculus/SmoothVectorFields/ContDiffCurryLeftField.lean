import QOU.Transcendental.Calculus.SmoothVectorFields.CeDAltToCEvApply

/-!
# `SmoothVectorFields`, step 12 of 14: `contDiff_curryLeft_field`

Split from `QOU.Transcendental.Calculus.SmoothVectorFields` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 contDiff_curryLeft_field
-/

open scoped ContDiff
noncomputable section
namespace QOU.Transcendental.SmoothVectorFields
open VectorField QOU.LieDerivative
variable {𝕜 : Type*} [RCLike 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {n : ℕ}

lemma contDiff_curryLeft_field {φ : E → E [⋀^Fin (n + 1)]→L[𝕜] 𝕜} (hφ : ContDiff 𝕜 ∞ φ)
    (X : SVF 𝕜 E) : ContDiff 𝕜 ∞ (fun z => (φ z).curryLeft (X z)) :=
  contDiff_curryLeft_gen hφ X.contDiff
end QOU.Transcendental.SmoothVectorFields
end
