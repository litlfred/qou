import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs
import QOU.Transcendental.QCalculus.ComplexDilogarithm

/-!
# The integrand on the imaginary axis, definitions

Here `b² = it` with `t > 0`, and `z = 2bw − 1 − b²`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.StateAxis

open QOU.MathlibExt (cLiTwo)

noncomputable section

/-- The exponent of the integrand above the real axis: the integrand is `e^{upper/t}` up to bounded factors. -/
def upper (A : ℕ) (m : ℝ) (z : ℂ) : ℝ :=
  3 / (2 * Real.pi) * (cLiTwo (-exp (Real.pi * I * z))).re - A * Real.pi / 4 * ((z ^ 2).re - 1) + Real.pi * m * (1 + z.re)

/-- The exponent of the integrand below the real axis. -/
def lower (D : ℕ) (m : ℝ) (z : ℂ) : ℝ :=
  D * Real.pi / 4 * ((z ^ 2).re - 1) + Real.pi / 2 - 3 / (2 * Real.pi) * (cLiTwo (-exp (-(Real.pi * I * z)))).re +
    Real.pi * m * (1 + z.re)

/-- The complex derivative of `upper`. -/
def upperDer (A : ℕ) (m : ℝ) (z : ℂ) : ℂ :=
  -(3 / 2 * I * log (1 + exp (Real.pi * I * z))) - A * Real.pi / 2 * z + Real.pi * m

/-- The complex derivative of `lower`. -/
def lowerDer (D : ℕ) (m : ℝ) (z : ℂ) : ℂ :=
  -(3 / 2 * I * log (1 + exp (-(Real.pi * I * z)))) + D * Real.pi / 2 * z + Real.pi * m

end

end Complex.StateAxis
