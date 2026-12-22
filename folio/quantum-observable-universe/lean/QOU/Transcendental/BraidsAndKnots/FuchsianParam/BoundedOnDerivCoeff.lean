import QOU.Transcendental.BraidsAndKnots.FuchsianParam.NormDerivCoeffLe

/-!
# `FuchsianParam`, step 16 of 18: `boundedOn_deriv_coeff`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 boundedOn_deriv_coeff
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Param
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

/-- **The `s`-derivative is again a convergent power series in `ε`**, with radius `≥ r`. -/
theorem boundedOn_deriv_coeff (hMd : ∀ j, 0 < j → DifferentiableOn ℂ (M j) U)
    (hC : 0 ≤ C) (hρ : 0 ≤ ρ) (hr : 0 < r) (hθ : r * ρ < 1)
    (hMb : ∀ j, 0 < j → ∀ s ∈ U, ‖M j s‖ ≤ C * ρ ^ j) {s : ℂ} {ρ' : ℝ} (hρ' : 0 < ρ')
    (hball : Metric.closedBall s ρ' ⊆ U) :
    BoundedOn (fun k => deriv (coeff E hE M k) s) r ∧
      AnalyticAt ℂ (fun e => cseries (fun k => deriv (coeff E hE M k) s) e) 0 := by
  obtain ⟨D, hD0, hD⟩ := exists_uniform_bound E hE M hC hρ hr hθ hMb
  have hb : BoundedOn (fun k => deriv (coeff E hE M k) s) r := by
    intro t ht0 htr
    refine ⟨D / ρ', fun k => ?_⟩
    have hrk : 0 < r ^ k := pow_pos hr k
    calc ‖deriv (coeff E hE M k) s‖ * t ^ k ≤ D / r ^ k / ρ' * r ^ k :=
          mul_le_mul (norm_deriv_coeff_le E hE M hMd hD hr hρ' hball k)
            (pow_le_pow_left₀ ht0.le htr.le k) (by positivity) (by positivity)
      _ = D / ρ' := by field_simp
  refine ⟨hb, DifferentiableOn.analyticAt (s := Metric.ball 0 r) (fun e he => ?_)
    (Metric.ball_mem_nhds 0 hr)⟩
  rw [Metric.mem_ball, dist_zero_right] at he
  exact (hasDerivAt_cseries hb he).differentiableAt.differentiableWithinAt

end Param
end QOU.KZ.FuchsianParam
