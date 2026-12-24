import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.MFourierCoe
import QOU.Transcendental.MathlibExt.LatticeGreen.Symbol
import Mathlib.MeasureTheory.Integral.Pi

/-!
# `latticeSym_coe`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 latticeSym_coe
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem latticeSym_coe (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (k η : ι → ℝ) :
    ((∑ e ∈ S, w e : ℝ) : ℂ) - jump S w η (fun i => (k i : UnitAddCircle)) = latticeSym S w k η := by
  have : jump S w η (fun i => (k i : UnitAddCircle)) = ∑ e ∈ S, (w e : ℂ) * tilt η e * chi e k := by
    simp [jump, mFourier_coe]
  rw [this, latticeSym]; push_cast
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun e _ => ?_
  rw [mul_sub, mul_one, mul_assoc, tilt, chi, ← Complex.exp_add]
  congr 3
  rw [freq]; push_cast
  linear_combination (-(2 * (π : ℂ) * ((dot e η : ℝ) : ℂ))) * Complex.I_sq

end LatticeGreenDecay
