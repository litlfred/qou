import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.IntegralTorus
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.LatticeHeatShift
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.LatticeSymCoe
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.MFourierCoe
import QOU.Transcendental.MathlibExt.LatticeGreen.Symbol
import Mathlib.MeasureTheory.Integral.Pi

/-!
# `latticeHeat_cube`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 latticeHeat_cube
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The heat kernel at any shift, as an integral over the cube. -/
theorem latticeHeat_cube {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ}
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) (t : ℝ) (v : ι → ℤ) (η : ι → ℝ) :
    latticeHeat S w t v
      = ∫ k in cube ι, tilt η v * (chi v k * Complex.exp (-(t * latticeSym S w k η))) := by
  rw [latticeHeat_shift hS t v η, integral_const_mul]
  congr 1
  refine (integral_torus ⟨fun x => mFourier v x
    * Complex.exp (-(t * (((∑ e ∈ S, w e : ℝ) : ℂ) - jump S w η x))), by fun_prop⟩).trans ?_
  simp only [ContinuousMap.coe_mk, mFourier_coe, latticeSym_coe]

end LatticeGreenDecay
