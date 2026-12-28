import QOU.Transcendental.MathlibExt.FigureEightGrowth.ContourSum
import QOU.Transcendental.MathlibExt.FigureEightGrowth.EdgeExponents
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Three edges are negligible: `kernel_arg`

A step of `Edges`.

Archimedean step: T3 kernel_arg
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem kernel_arg (u : ℝ) (N : ℕ) (w : ℂ) :
    2 * Real.pi * I * w / (xiOf u / N) = 2 * Real.pi * I / xiOf u * (N * w) := by
  rw [div_div_eq_mul_div]; ring

end MathlibExt.FigureEightGrowth
