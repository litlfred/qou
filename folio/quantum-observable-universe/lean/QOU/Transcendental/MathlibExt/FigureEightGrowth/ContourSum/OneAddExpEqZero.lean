import QOU.Transcendental.MathlibExt.FigureEightGrowth.ContourSum.DifferentiableAtInterpHalf

/-!
# The sum as a contour integral: `one_add_exp_eq_zero`

A step of `ContourSum`.

Archimedean step: T3 one_add_exp_eq_zero
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf)

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem one_add_exp_eq_zero {h w : ℂ} (h0 : h ≠ 0) (he : 1 + exp (2 * Real.pi * I * w / h) = 0) :
    ∃ k : ℤ, w = (k + 1 / 2) * h := by
  have h1 : exp (2 * Real.pi * I * w / h) = exp (Real.pi * I) := by
    rw [Complex.exp_pi_mul_I]; linear_combination he
  obtain ⟨k, hk⟩ := Complex.exp_eq_exp_iff_exists_int.1 h1
  refine ⟨k, ?_⟩
  have hp : (2 * Real.pi * I : ℂ) ≠ 0 := Complex.two_pi_I_ne_zero
  have h2 : 2 * Real.pi * I * w = 2 * Real.pi * I * ((k + 1 / 2) * h) := by
    rw [div_eq_iff h0] at hk; rw [hk]; ring
  exact mul_left_cancel₀ hp h2

end MathlibExt.FigureEightGrowth
