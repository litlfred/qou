import QOU.Transcendental.MathlibExt.MedianSum.Laplace.IntegrableExpMulPow

/-!
# The Laplace integral of a kernel sum: `lap_monomial`

A step of `Laplace`.

Archimedean step: T2 lap_monomial
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The Laplace integral of `c u^n`. -/
theorem lap_monomial {θ : ℝ} {w : ℂ} (hw : 0 < (exp (θ * I) / w).re) (c : ℂ) (n : ℕ) :
    IntegrableOn (lapIntg (fun u => c * u ^ n) θ w) (Ioi 0) ∧
      lap (fun u => c * u ^ n) θ w = c * n.factorial * w ^ n := by
  have hw0 : w ≠ 0 := fun h => by simp [h] at hw
  have he : lapIntg (fun u => c * u ^ n) θ w = fun t : ℝ =>
      c * exp (θ * I) ^ (n + 1) * (exp (-(exp (θ * I) / w * t)) * (t : ℂ) ^ n) := by
    funext t; rw [lapIntg]; ring
  refine ⟨by rw [he]; exact (integrable_exp_mul_pow hw n).const_mul _, ?_⟩
  rw [lap, he, integral_const_mul, integral_pow_mul_exp hw]
  have := exp_ne_zero (θ * I)
  rw [div_pow]
  field_simp
  ring

end MathlibExt.MedianSum
