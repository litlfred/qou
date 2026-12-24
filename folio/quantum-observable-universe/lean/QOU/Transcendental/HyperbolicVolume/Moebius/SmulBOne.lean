import QOU.Transcendental.HyperbolicVolume.Moebius.SmulBMul

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `smulB_one`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `smulB_one`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem smulB_one (b : Option ℂ) : smulB 1 b = b := by
  obtain ⟨r, hr, h⟩ := liftB_smulB 1 b
  rw [ent_one, hermAct_one] at h
  exact eq_of_liftB_ray hr one_pos h (one_smul ℝ _).symm

end QOU.HyperbolicVolume
