import QOU.Transcendental.MathlibExt.FigureEightGrowth.SumLimit.NormGrowthFactor

/-!
# The limit of the sum: `kernel_axis`

A step of `SumLimit`.

Archimedean step: T3 kernel_axis
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem kernel_axis (u y : ℝ) (N : ℕ) :
    2 * Real.pi * I * (y * I) / (xiOf u / N) = -(2 * Real.pi) / xiOf u * ((N * y : ℝ) : ℂ) := by
  rw [kernel_arg]; push_cast; linear_combination (2 * Real.pi / xiOf u * N * y) * I_sq

end MathlibExt.FigureEightGrowth
