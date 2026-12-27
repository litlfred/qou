import QOU.Transcendental.MathlibExt.FigureEightGrowth.ContourSum.OneAddExpEqZero

/-!
# The sum as a contour integral: `pole_eq`

A step of `ContourSum`.

Archimedean step: T3 pole_eq
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf)

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem pole_eq {h : ℂ} (h0 : h ≠ 0) (k : ℕ) :
    exp (2 * Real.pi * I * ((k + 1 / 2) * h) / h) = -1 := by
  have : 2 * Real.pi * I * ((k + 1 / 2) * h) / h = Real.pi * I + k * (2 * Real.pi * I) := by
    field_simp; ring
  rw [this, Complex.exp_add, Complex.exp_nat_mul_two_pi_mul_I, Complex.exp_pi_mul_I, mul_one]

end MathlibExt.FigureEightGrowth
