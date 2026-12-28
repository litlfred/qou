import QOU.Transcendental.MathlibExt.MedianSum.Through
import QOU.Transcendental.MathlibExt.GammaVerticalDecay.EulerIntegralRay
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.Complex.Convex
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral

/-!
# The mean of the two ray integrals of a `q`-series: `norm_qexp`

A step of `QSeries`.

Archimedean step: T2 norm_qexp
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The coefficients `c` define a `q`-series without constant term which converges on the upper
half-plane. -/
structure QCoeff (c : ℕ → ℂ) : Prop where
  zero : c 0 = 0
  summable : ∀ y : ℝ, 0 < y → Summable fun n : ℕ => ‖c n‖ * Real.exp (-(2 * Real.pi * y * n))

/-- The series `Σ c_n n^{-s} e^{2πi n w}`. -/
noncomputable def qser (c : ℕ → ℂ) (s : ℝ) (w : ℂ) : ℂ :=
  ∑' n : ℕ, c n * (n : ℂ) ^ (-(s : ℂ)) * exp (2 * Real.pi * I * n * w)

theorem norm_qexp (n : ℕ) (w : ℂ) :
    ‖exp (2 * Real.pi * I * n * w)‖ = Real.exp (-(2 * Real.pi * w.im * n)) := by
  rw [norm_exp]
  congr 1
  have : 2 * (Real.pi : ℂ) * I * n * w = ((2 * Real.pi * n : ℝ) : ℂ) * (I * w) := by push_cast; ring
  rw [this, re_ofReal_mul, I_mul_re]; ring

end MathlibExt.MedianSum
