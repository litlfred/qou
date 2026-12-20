import QOU.Transcendental.BraidsAndKnots.FuchsianParam.ExistsWeightedBound

/-!
# `FuchsianParam`, step 9 of 18: `boundedOn_coeff`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 boundedOn_coeff
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Bounds
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

omit [NormedAlgebra ℂ R] [CompleteSpace R] in
theorem boundedOn_coeff {D : ℝ} (hD : ∀ s ∈ U, ∀ k, ‖coeff E hE M k s‖ * r ^ k ≤ D) {s : ℂ}
    (hs : s ∈ U) : BoundedOn (fun k => coeff E hE M k s) r := by
  intro t ht0 htr
  refine ⟨D, fun k => le_trans ?_ (hD s hs k)⟩
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ht0.le htr.le k) (norm_nonneg _)

end Bounds
end QOU.KZ.FuchsianParam
