import QOU.Transcendental.MathlibExt.EisensteinHalf.Frullani.HasSumCot

/-!
# Frullani's integral along a ray

The Laplace integral of `(1 - e^{-is}) / s` is a logarithm; the partial fractions of the cotangent
on a ray in the lower half-plane.

Archimedean step: T2 den_lower
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

/-- The points of a ray stay away from the integers. -/
theorem den_lower {e : ℂ} {X s : ℝ} (hX : 0 < X) (hn : ‖e‖ = 1) :
    (X * |e.im|) ^ 2 ≤ ‖(X : ℂ) ^ 2 - (s * e) ^ 2‖ := by
  have h1 : e * (starRingEnd ℂ) e = 1 := by rw [mul_conj, normSq_eq_norm_sq, hn]; simp
  have h2 : ∀ r : ℝ, X * |e.im| ≤ ‖(X : ℂ) - r * e‖ := fun r => by
    have h3 : (X : ℂ) - r * e = e * (X * (starRingEnd ℂ) e - r) := by
      linear_combination -(X : ℂ) * h1
    rw [h3, norm_mul, hn, one_mul]
    refine le_trans (le_of_eq ?_) (abs_im_le_norm _)
    simp [abs_mul, abs_of_pos hX]
  have h4 : (X : ℂ) ^ 2 - (s * e) ^ 2 = (X - (s : ℝ) * e) * (X - ((-s : ℝ) : ℂ) * e) := by
    push_cast; ring
  rw [h4, norm_mul, sq]
  exact mul_le_mul (h2 s) (h2 (-s)) (by positivity) (norm_nonneg _)

end MathlibExt.EisensteinHalf
