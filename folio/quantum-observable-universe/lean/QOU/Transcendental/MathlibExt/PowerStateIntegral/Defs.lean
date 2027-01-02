import QOU.Transcendental.MathlibExt.FaddeevStateShift

/-!
# `PowerStateIntegral`: definitions

The state integral with the integrand `φ_b(w)^{A+D} e^{−Aπi(w² − Qw)} e^{2πiζw}`, `Q = b + b⁻¹`. The figure-eight
knot is `A = D = 1`; the knot `5₂` is `A = 2, D = 1` and its mirror image is `A = 1, D = 2`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.Faddeev

noncomputable section

/-- The integrand `φ_b(w)^{A+D} e^{−Aπi(w² − Qw)} e^{2πiζw}`. -/
def powKernel (A D : ℕ) (b ζ w : ℂ) : ℂ :=
  extension b w ^ (A + D) * exp (-(A * (Real.pi * I * (w ^ 2 - (b + b⁻¹) * w)))) * exp (2 * Real.pi * I * ζ * w)

/-- The integral over the line `Re w = h`. -/
def powLine (A D : ℕ) (h : ℝ) (b ζ : ℂ) : ℂ := ∫ y : ℝ, powKernel A D b ζ (h + y * I)

/-- The line `Re w = h` lies in the strip of convergence for `ζ`. -/
def InStrip (A D : ℕ) (h : ℝ) (b ζ : ℂ) : Prop :=
  0 < A * ((b + b⁻¹).re / 2 - h) + ζ.re ∧ 0 < D * ((b + b⁻¹).re / 2 - h) - ζ.re

/-- The distance of `ζ` from the boundary of the strip of convergence. -/
def stripGap (A D : ℕ) (h : ℝ) (b ζ : ℂ) : ℝ :=
  min (A * ((b + b⁻¹).re / 2 - h) + ζ.re) (D * ((b + b⁻¹).re / 2 - h) - ζ.re)

/-- The coefficient of `s²` in the Taylor series at `0`. -/
def coef2 (f : ℂ → ℂ) : ℂ := deriv (deriv f) 0 / 2

/-- `w^{A+D}` times the kernel, continued to `w = 0`. -/
def powNumer (A D : ℕ) (b ζ w : ℂ) : ℂ :=
  regExtension b w ^ (A + D) * exp (-(A * (Real.pi * I * (w ^ 2 - (b + b⁻¹) * w)))) * exp (2 * Real.pi * I * ζ * w)

/-- The constant in the decay of the kernel at abscissa `x`. -/
def powConst (A D : ℕ) (b ζ : ℂ) (x : ℝ) : ℝ :=
  (1 + ‖exp (Real.pi * I * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6))‖ ^ (A + D)) *
    Real.exp ((A + D) * (Real.pi * (|x| * |(b + b⁻¹).im|)) + 2 * Real.pi * (|x| * |ζ.im|))

end

end Complex.Faddeev
