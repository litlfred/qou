import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.NoMaass.BesselK0Pos
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# There is no Maass waveform with `s = ½` on `SL₂(ℤ)`: `besselK0_le`

A step of `NoMaass`.

Archimedean step: T2 besselK0_le
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MeasureTheory
open scoped Real

theorem besselK0_le {x y : ℝ} (hx : 0 < x) (hxy : x ≤ y) :
    besselK0 y ≤ Real.exp (-(y - x)) * besselK0 x := by
  rw [besselK0, besselK0, ← integral_const_mul]
  refine setIntegral_mono (integrableOn_K0 (hx.trans_le hxy)) ((integrableOn_K0 hx).const_mul _)
    fun t => ?_
  show _ ≤ _ * _
  rw [← Real.exp_add, Real.exp_le_exp]
  nlinarith [Real.one_le_cosh t]

end QOU.MassTheory.McSpiritRolenModularResurgence
