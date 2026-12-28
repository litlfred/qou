import QOU.Transcendental.MathlibExt.StateAxis.Defs

/-!
# The complex exponent of the integrand

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.StateAxis

open QOU.MathlibExt (cLiTwo)

noncomputable section

/-- The complex exponent of the integrand above the real axis, with real part `upper`. -/
def phase (A : ℕ) (m : ℝ) (z : ℂ) : ℂ :=
  3 / (2 * Real.pi) * cLiTwo (-exp (Real.pi * I * z)) - A * Real.pi / 4 * (z ^ 2 - 1) + Real.pi * m * (1 + z)

end

end Complex.StateAxis
