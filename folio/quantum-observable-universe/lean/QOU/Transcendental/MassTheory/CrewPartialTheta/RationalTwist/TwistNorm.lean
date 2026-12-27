import QOU.Transcendental.MassTheory.CrewPartialTheta.LimitAtZero

/-!
# `twist_norm`

A step of `RationalTwist`.

Archimedean step: T2 twist_norm
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The function `g(n) e^{2πi n² r}`. -/
noncomputable def twist (g : ℤ → ℂ) (r : ℚ) (n : ℤ) : ℂ := g n * exp (2 * π * I * n ^ 2 * r)

theorem twist_norm (g : ℤ → ℂ) (r : ℚ) (n : ℤ) : ‖twist g r n‖ = ‖g n‖ := by
  rw [twist, norm_mul, show (2 * π * I * n ^ 2 * r : ℂ) = ((2 * π * n ^ 2 * r : ℝ) : ℂ) * I by
    push_cast; ring, norm_exp_ofReal_mul_I, mul_one]

end MathlibExt.PartialTheta
