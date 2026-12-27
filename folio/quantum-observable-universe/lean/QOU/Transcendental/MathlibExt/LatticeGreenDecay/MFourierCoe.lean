import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreen.Symbol
import Mathlib.MeasureTheory.Integral.Pi

/-!
# `mFourier_coe`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 mFourier_coe
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem mFourier_coe (v : ι → ℤ) (k : ι → ℝ) :
    mFourier v (fun i => (k i : UnitAddCircle)) = chi v k := by
  change ∏ i, fourier (v i) (k i : UnitAddCircle) = _
  simp only [fourier_coe_apply, chi, ← Complex.exp_sum]
  congr 1
  rw [dot]; push_cast
  rw [Finset.mul_sum, Finset.sum_mul]
  exact Finset.sum_congr rfl fun i _ => by simp; ring

end LatticeGreenDecay
