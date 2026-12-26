import QOU.Transcendental.HyperbolicVolume.Moebius.SmulHMul

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `smulH_one`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `smulH_one`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem smulH_one (p : H3) : smulH 1 p = p := by
  obtain ⟨r, -, h⟩ := liftH_smulH 1 p
  rw [ent_one, hermAct_one] at h
  exact eq_of_liftH_ray h (one_smul ℝ (liftH p)).symm

end QOU.HyperbolicVolume
