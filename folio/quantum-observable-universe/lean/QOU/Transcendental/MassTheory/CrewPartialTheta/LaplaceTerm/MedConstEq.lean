import QOU.Transcendental.MassTheory.CrewPartialTheta.LaplaceTerm.LaplaceParts

/-!
# Resurgence of partial theta series: one term of the Laplace integral: `medConst_eq`

A step of `LaplaceTerm`.

Archimedean step: T2 medConst_eq
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The coefficients of the median sum. -/
noncomputable def medCoeff (N : ℕ) (g : ℤ → ℂ) (l : ℕ) : ℂ :=
  -(N * four N g l / (2 * π ^ 2 * l ^ 2))

/-- The singular points of the Borel transform. -/
noncomputable def pole (N b l : ℕ) : ℝ := b * π ^ 2 * l ^ 2 / N ^ 2

theorem medConst_eq : medConst (-3 / 2) = -(4 * Real.sqrt 2 * π) * exp (-(π / 4 * I)) := by
  have hg : Gamma (-(1 / 2) : ℂ) = -(2 * Real.sqrt π) := by
    have h := Complex.Gamma_add_one (-(1 / 2) : ℂ) (by norm_num)
    rw [show (-(1 / 2) : ℂ) + 1 = 1 / 2 by norm_num, Complex.Gamma_one_half_eq,
      show (π : ℂ) ^ (1 / 2 : ℂ) = (Real.sqrt π : ℂ) by
        rw [Real.sqrt_eq_rpow, ofReal_cpow Real.pi_pos.le]; push_cast; rfl] at h
    linear_combination 2 * h
  have h2 : (Real.sqrt (2 * π) : ℂ) = Real.sqrt 2 * Real.sqrt π := by
    rw [Real.sqrt_mul (by norm_num)]; push_cast; rfl
  have h3 : (Real.sqrt π : ℂ) * Real.sqrt π = π := by
    rw [← ofReal_mul, Real.mul_self_sqrt Real.pi_pos.le]
  have h4 : exp ((((-3 / 2 : ℝ) : ℂ) + 1) * (π / 2 * I - Real.log (2 * π))) =
      Real.sqrt (2 * π) * exp (-(π / 4 * I)) := by
    rw [show (((-3 / 2 : ℝ) : ℂ) + 1) * (π / 2 * I - Real.log (2 * π)) =
      ((Real.log (2 * π) / 2 : ℝ) : ℂ) + -(π / 4 * I) by push_cast; ring, exp_add, ← ofReal_exp,
      Real.exp_half, Real.exp_log (by positivity)]
  rw [medConst, h4, show (((-3 / 2 : ℝ) : ℂ) + 1) = -(1 / 2) by push_cast; ring, hg, h2]
  linear_combination (-4 * Real.sqrt 2 * exp (-(π / 4 * I))) * h3

end MathlibExt.PartialTheta
