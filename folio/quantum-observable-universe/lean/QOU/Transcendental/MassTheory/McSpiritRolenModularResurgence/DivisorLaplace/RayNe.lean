import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.DivisorLaplace.SummableSigmaSq

/-!
# Divisor sums of a Laplace integral: `ray_ne`

A step of `DivisorLaplace`.

Archimedean step: T2 ray_ne
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)
open MathlibExt.EisensteinHalf

/-- The remainder of order `N` of `2x / (1 - x²)`. -/
noncomputable def dk (N : ℕ) (x : ℂ) : ℂ := geomKer N x - geomKer N (-x)

theorem ray_ne {e : ℂ} (hn : ‖e‖ = 1) (t : ℝ) (ε : ℂ) (hε : ε = 1 ∨ ε = -1) :
    |e.im| ≤ ‖1 - ε * (t * e)‖ := by
  have h1 : e * (starRingEnd ℂ) e = 1 := by rw [mul_conj, normSq_eq_norm_sq, hn]; simp
  have h3 : 1 - ε * (t * e) = e * ((starRingEnd ℂ) e - ε * t) := by linear_combination -h1
  rw [h3, norm_mul, hn, one_mul]
  refine le_trans (le_of_eq ?_) (abs_im_le_norm _)
  rcases hε with rfl | rfl <;> simp

end QOU.MassTheory.McSpiritRolenModularResurgence
