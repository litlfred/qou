import QOU.Transcendental.MathlibExt.StateAxis.Defs

/-!
# The slope along a diagonal

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 slope_eq
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

/-- The slope of `upper` along `V = −1 + i`. -/
theorem slope_eq (A : ℕ) (m : ℝ) (z : ℂ) : ((-1 + I) * upperDer A m z).re =
    A * Real.pi / 2 * (z.re + z.im) - Real.pi * m + 3 / 2 * ((1 + I) * log (1 + exp (Real.pi * I * z))).re := by
  rw [upperDer]
  generalize log (1 + exp (Real.pi * I * z)) = L
  rw [show (-1 + I) * (-(3 / 2 * I * L) - A * Real.pi / 2 * z + Real.pi * m) = ((3 / 2 : ℝ) : ℂ) * ((1 + I) * L) +
    ((A * Real.pi / 2 : ℝ) : ℂ) * ((1 - I) * z) + ((Real.pi * m : ℝ) : ℂ) * (-1 + I) by
      push_cast; linear_combination (-(3 / 2) * L) * I_sq, add_re, add_re, re_ofReal_mul, re_ofReal_mul, re_ofReal_mul,
    show ((1 - I) * z).re = z.re + z.im by simp [sub_mul]]
  simp; ring

end Complex.StateAxis
