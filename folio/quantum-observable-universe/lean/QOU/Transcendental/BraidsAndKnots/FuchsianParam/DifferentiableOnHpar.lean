import QOU.Transcendental.BraidsAndKnots.FuchsianParam.HasDerivAtHparCpowA

/-!
# `FuchsianParam`, step 12 of 18: `differentiableOn_hpar`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 differentiableOn_hpar
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Epsilon
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

/-- **Holomorphy in `ε`** on the disc of radius `r`. -/
theorem differentiableOn_hpar (hC : 0 ≤ C) (hρ : 0 ≤ ρ) (hr : 0 < r) (hθ : r * ρ < 1)
    (hMb : ∀ j, 0 < j → ∀ s ∈ U, ‖M j s‖ ≤ C * ρ ^ j) {s : ℂ} (hs : s ∈ U) :
    DifferentiableOn ℂ (hpar E hE M s) (Metric.ball 0 r) := by
  obtain ⟨D, -, hD⟩ := exists_uniform_bound E hE M hC hρ hr hθ hMb
  intro ε hε
  rw [Metric.mem_ball, dist_zero_right] at hε
  exact (hasDerivAt_cseries (boundedOn_coeff E hE M hD hs) hε).differentiableAt.differentiableWithinAt

end Epsilon
end QOU.KZ.FuchsianParam
