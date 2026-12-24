import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.HasSumExp
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.PowerShift
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegralMFourier
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# Shifting the frequency into the complex domain

The heat kernel of a lattice walk is the integral over the torus of `e^{t a(x)} m_v(x)`, with
`a = ∑ w e m_e`.  Replacing the real frequency `k` by `k + i η` multiplies `m_e` by
`e^{-2π e·η}` and does not change the integral.  Term by term in the exponential series this is
the orthogonality of the characters, so no contour is moved.

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 heat_shift
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open MeasureTheory UnitAddTorus

variable {ι : Type*} [Fintype ι]

variable [DecidableEq ι]

/-- **The shift does not change the heat kernel.** -/
theorem heat_shift (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (η : ι → ℝ) (t : ℂ) (v : ι → ℤ) :
    tilt η v * ∫ x : UnitAddTorus ι, mFourier v x * Complex.exp (t * jump S w η x)
      = ∫ x : UnitAddTorus ι, mFourier v x * Complex.exp (t * jump S w 0 x) := by
  refine ((hasSum_exp (jump S w η) (mFourier v) t).mul_left (tilt η v)).unique ?_
  convert hasSum_exp (jump S w 0) (mFourier v) t using 2 with n
  rw [← power_shift S w η n v]; ring

end LatticeGreenDecay
