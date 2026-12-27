import QOU.Transcendental.MathlibExt.FigureEightGrowth.Edges.KernelArg

/-!
# Three edges are negligible: `kernel_re`

A step of `Edges`.

Archimedean step: T3 kernel_re
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem kernel_re (u : ℝ) : (2 * Real.pi * I / xiOf u).re = 4 * Real.pi ^ 2 / ‖xiOf u‖ ^ 2 := by
  rw [div_eq_mul_inv, Complex.inv_def, Complex.normSq_eq_norm_sq, ← mul_assoc,
      Complex.re_mul_ofReal]
  simp [xiOf]; ring

end MathlibExt.FigureEightGrowth
