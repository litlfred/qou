import MathlibExt.CrossingMoments
import Mathlib.MeasureTheory.Function.L1Space.Integrable
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import QOU.Transcendental.BraidKnotOctonion.QGaussianObstruction.TendstoPowChoose

/-!
# No measure with the crossing moments has an exponential moment

Archimedean step: T2 not_integrable_exp
-/

namespace BraidKnotOctonion.QGaussian

open MathlibExt.CrossingMoments MeasureTheory Filter

/-- No measure with the crossing moments has a finite exponential moment. -/
theorem not_integrable_exp {q : ℝ} (hq : 1 < q) {μ : Measure ℝ}
    (hμ : ∀ N : ℕ, ∫ x, x ^ N ∂μ = crossingMoment q N) {t : ℝ} (ht : 0 < t) :
    ¬ Integrable (fun x => Real.exp (t * |x|)) μ := by
  intro hint
  have hle : ∀ (n : ℕ) (x : ℝ), x ^ (n + n) * (t ^ (n + n) / (n + n).factorial) ≤
      Real.exp (t * |x|) := by
    intro n x
    have h := Real.pow_div_factorial_le_exp (t * |x|) (by positivity) (n + n)
    rwa [mul_pow, Even.pow_abs ⟨n, rfl⟩, mul_comm (t ^ _), mul_div_assoc] at h
  have hbound : ∀ n : ℕ, q ^ n.choose 2 * (t ^ 2) ^ n / (n + n).factorial ≤
      ∫ x, Real.exp (t * |x|) ∂μ := by
    intro n
    have h0 : ∀ x : ℝ, 0 ≤ x ^ (n + n) * (t ^ (n + n) / (n + n).factorial) := by
      intro x
      have : 0 ≤ x ^ (n + n) := Even.pow_nonneg ⟨n, rfl⟩ x
      positivity
    have h1 : Integrable (fun x : ℝ => x ^ (n + n) * (t ^ (n + n) / (n + n).factorial)) μ := by
      refine hint.mono' (by fun_prop) (ae_of_all _ fun x => ?_)
      rw [Real.norm_of_nonneg (h0 x)]
      exact hle n x
    have h2 := integral_mono h1 hint (hle n)
    rw [integral_mul_const, hμ] at h2
    refine le_trans ?_ h2
    rw [mul_div_assoc, ← pow_mul, two_mul]
    exact mul_le_mul_of_nonneg_right (pow_le_crossingMoment hq.le n) (by positivity)
  obtain ⟨n, hn⟩ := ((tendsto_pow_choose_div_factorial hq (pow_pos ht 2)).eventually_gt_atTop
    (∫ x, Real.exp (t * |x|) ∂μ)).exists
  exact absurd (hbound n) (not_le.2 hn)

end BraidKnotOctonion.QGaussian
