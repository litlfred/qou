import QOU.Transcendental.BraidsAndKnots.FuchsianParam.ExistsUniformBound

/-!
# `FuchsianParam`, step 8 of 18: `exists_weighted_bound`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 exists_weighted_bound
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Bounds
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

/-- The uniform weighted bound, in the form `∃ D, …`. -/
theorem exists_weighted_bound (hC : 0 ≤ C) (hρ : 0 ≤ ρ) (hr : 0 < r) (hθ : r * ρ < 1)
    (hMb : ∀ j, 0 < j → ∀ s ∈ U, ‖M j s‖ ≤ C * ρ ^ j) :
    ∃ D, ∀ s ∈ U, ∀ k, ‖coeff E hE M k s‖ * r ^ k ≤ D :=
  let ⟨D, _, hD⟩ := exists_uniform_bound E hE M hC hρ hr hθ hMb
  ⟨D, hD⟩

end Bounds
end QOU.KZ.FuchsianParam
