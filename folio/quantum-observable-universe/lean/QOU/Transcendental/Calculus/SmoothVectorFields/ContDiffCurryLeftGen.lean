import QOU.Transcendental.Calculus.SmoothVectorFields.SVFLieFnApply

/-!
# `SmoothVectorFields`, step 4 of 14: `contDiff_curryLeft_gen`

Split from `QOU.Transcendental.Calculus.SmoothVectorFields` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 contDiff_curryLeft_gen
-/

open scoped ContDiff
noncomputable section
namespace QOU.Transcendental.SmoothVectorFields
open VectorField QOU.LieDerivative
variable {𝕜 : Type*} [RCLike 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {n : ℕ}

/-- Currying a smooth form against a smooth field is smooth. -/
lemma contDiff_curryLeft_gen {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F] {m : ℕ}
    {φ : E → E [⋀^Fin (m + 1)]→L[𝕜] F} (hφ : ContDiff 𝕜 ∞ φ) {X : E → E}
    (hX : ContDiff 𝕜 ∞ X) : ContDiff 𝕜 ∞ (fun z => (φ z).curryLeft (X z)) := by
  -- elaborated without an expected type: with one, the normed instances on the codomain of
  -- `curryLeftLI` are not found
  have h0 := ((ContinuousAlternatingMap.curryLeftLI (𝕜 := 𝕜) (E := E) (F := F)
    (n := m)).contDiff.comp hφ).clm_apply hX
  exact h0
end QOU.Transcendental.SmoothVectorFields
end
