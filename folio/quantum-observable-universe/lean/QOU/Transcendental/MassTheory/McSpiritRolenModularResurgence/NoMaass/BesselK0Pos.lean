import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.NoMaass.IntegrableOnK0

/-!
# There is no Maass waveform with `s = ½` on `SL₂(ℤ)`: `besselK0_pos`

A step of `NoMaass`.

Archimedean step: T2 besselK0_pos
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MeasureTheory
open scoped Real

theorem besselK0_pos {x : ℝ} (hx : 0 < x) : 0 < besselK0 x := by
  rw [besselK0, setIntegral_pos_iff_support_of_nonneg_ae
    (.of_forall fun t => (Real.exp_pos _).le) (integrableOn_K0 hx)]
  have : (Function.support fun t : ℝ => Real.exp (-x * Real.cosh t)) = univ := by
    ext t; simp [(Real.exp_pos _).ne']
  rw [this]; simp

end QOU.MassTheory.McSpiritRolenModularResurgence
