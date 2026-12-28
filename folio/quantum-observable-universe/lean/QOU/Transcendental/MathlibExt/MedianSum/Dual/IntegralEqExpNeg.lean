import QOU.Transcendental.MathlibExt.MedianSum.Dual.ImZs

/-!
# Ray integrals of a function with a second expansion at `0`: `integral_eq_exp_neg`

A step of `Dual`.

Archimedean step: T2 integral_eq_exp_neg
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- An integral over the half-line, in the coordinate `s = e⁻ˣ`. -/
theorem integral_eq_exp_neg (g : ℝ → ℂ) :
    ∫ x : ℝ, (Real.exp (-x) : ℂ) * g (Real.exp (-x)) = ∫ s in Ioi (0 : ℝ), g s := by
  rw [integral_Ioi_eq_exp, ← integral_neg_eq_self]
  simp

end MathlibExt.MedianSum
