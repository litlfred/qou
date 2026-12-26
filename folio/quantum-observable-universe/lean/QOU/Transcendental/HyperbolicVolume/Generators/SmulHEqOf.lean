import QOU.Transcendental.HyperbolicVolume.Generators.OfRealNormSqPrime

set_option autoImplicit false

/-!
# SL₂(ℂ) preserves hyperbolic volume: `smulH_eq_of`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Generators`.

Archimedean step: T3 `smulH_eq_of`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem smulH_eq_of {g : SL2} {p q : H3} {r : ℝ}
    (h : hermAct (ent g) (liftH p) = r • liftH q) : smulH g p = q := by
  obtain ⟨r1, -, h1⟩ := liftH_smulH g p
  rw [h, smul_smul] at h1
  exact eq_of_liftH_ray h1 (one_smul ℝ _).symm

end QOU.HyperbolicVolume
