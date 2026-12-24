import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

set_option autoImplicit false

/-!
# Imaginary Eigenphase Hyperbolic Cosine Identity (`cos(a · i) = cosh a`)

Split from `QOU.Transcendental.Nuclear.DEigenphaseRealOrImaginary` (`qou-dk7p` / `qou-tnz0`).

Archimedean step: T2 imaginary_phase_is_cosh
-/

namespace QOU.QBeta.DEigenphase

open Complex

/-- An imaginary eigenphase `φ = a · i` gives the factor `cosh a`. -/
theorem imaginary_phase_is_cosh (a : ℝ) :
    Complex.cos ((a : ℂ) * I) = ((Real.cosh a : ℝ) : ℂ) := by
  rw [Complex.cos_mul_I, Complex.ofReal_cosh]

end QOU.QBeta.DEigenphase
