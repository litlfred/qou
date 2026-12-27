import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Cusp.IsBorelLaplaceSumType6Prime

/-!
# McSpirit–Rolen, Theorem 1.5: the Type-6 obstruction at a rational cusp: `borelDisc_subset`

A step of `Type6Cusp`.

Archimedean step: T2 borelDisc_subset
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- The Borel disc of a direction with `α cos θ > 0` avoids the cut of `1 + αw`. -/
theorem borelDisc_subset {α θ ρ : ℝ} (hα : 0 < α * Real.cos θ) (hρ : 0 < ρ) :
    Metric.closedBall (exp (θ * I) / (2 * ρ : ℝ)) (2 * ρ)⁻¹ ⊆ {w : ℂ | 1 + α * w ∈ slitPlane} := by
  intro w hw
  by_contra hcon
  have h1 : (1 + α * w).re ≤ 0 ∧ (1 + α * w).im = 0 := by
    rw [mem_setOf_eq, mem_slitPlane_iff, not_or, not_lt, not_not] at hcon; exact hcon
  have hα0 : α ≠ 0 := by rintro rfl; simp at hα
  have h2 : w.im = 0 := by simpa [hα0] using h1.2
  have h3 : 1 + α * w.re ≤ 0 := by simpa using h1.1
  have hwx : w = (w.re : ℂ) := by apply Complex.ext <;> simp [h2]
  set x := w.re with hx
  have h4 : ‖w - exp (θ * I) / (2 * ρ : ℝ)‖ ^ 2 = x ^ 2 - x * Real.cos θ / ρ + (2 * ρ)⁻¹ ^ 2 := by
    rw [hwx, ← normSq_eq_norm_sq, exp_mul_I, ← ofReal_cos, ← ofReal_sin]
    have e : (x : ℂ) - (Real.cos θ + Real.sin θ * I) / (2 * ρ : ℝ) =
        ((x - Real.cos θ / (2 * ρ) : ℝ) : ℂ) + ((-(Real.sin θ / (2 * ρ)) : ℝ) : ℂ) * I := by
      push_cast; ring
    rw [e, normSq_add_mul_I]
    have := Real.sin_sq_add_cos_sq θ
    field_simp; linear_combination this
  have h5 : ‖w - exp (θ * I) / (2 * ρ : ℝ)‖ ^ 2 ≤ (2 * ρ)⁻¹ ^ 2 := by
    rw [Metric.mem_closedBall, dist_eq_norm] at hw; gcongr
  have h6 : x * Real.cos θ < 0 := by
    have h7 : α * x < 0 := by linarith
    have h8 : (α * x) * (α * Real.cos θ) < 0 := mul_neg_of_neg_of_pos h7 hα
    have h9 : 0 < α ^ 2 := by positivity
    by_contra h0; push_neg at h0; nlinarith [mul_nonneg h9.le h0]
  have h7 : x * Real.cos θ / ρ < 0 := div_neg_of_neg_of_pos h6 hρ
  nlinarith [sq_nonneg x]

end QOU.MassTheory.McSpiritRolenModularResurgence
