import QOU.Transcendental.HyperbolicVolume.Moebius.EqOfLiftHRay

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `smulH_mul`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `smulH_mul`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem smulH_mul (g h : SL2) (p : H3) : smulH (g * h) p = smulH g (smulH h p) := by
  obtain ⟨r1, -, h1⟩ := liftH_smulH (g * h) p
  obtain ⟨r2, -, h2⟩ := liftH_smulH g (smulH h p)
  obtain ⟨r3, -, h3⟩ := liftH_smulH h p
  rw [ent_mul, hermAct_mul] at h1
  rw [h3, hermAct_smul, smul_smul] at h2
  exact eq_of_liftH_ray h1 h2

end QOU.HyperbolicVolume
