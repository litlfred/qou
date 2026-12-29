import QOU.Transcendental.MathlibExt.StateHeight.RadialPrimitive

/-!
# The height function of a state integral, definitions

`height` is the holomorphic function on the strip `|Re z| < 1` whose real part gives the size of the state integrals
near `b = 0`. Its derivative is `log (2 cos(πz/2))`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.StateHeight

noncomputable section

/-- `log (2 cos(πz/2))`. -/
def heightDer (z : ℂ) : ℂ := log (2 * cos (Real.pi * z / 2))

/-- The primitive of `heightDer` that vanishes at `0`. -/
def height (z : ℂ) : ℂ := z * ∫ t in (0 : ℝ)..1, heightDer (t * z)

/-- The action of the integrand `φ_b(w)^{A+D} e^{−Aπi(w² − Qw)} e^{2πi(m/b)w}` in the variable `z = 2bw − 1 − b²`: the
integrand is `e^{action(z)/b²}` up to bounded factors. -/
def action (A D : ℕ) (m : ℝ) (z : ℂ) : ℂ :=
  (A + D) / 2 * height z - Real.pi * I * (A - D) / 8 * z ^ 2 + Real.pi * I * m * z

/-- The derivative of the action. -/
def actionDer (A D : ℕ) (m : ℝ) (z : ℂ) : ℂ :=
  (A + D) / 2 * heightDer z - Real.pi * I * (A - D) / 4 * z + Real.pi * I * m

end

end Complex.StateHeight
