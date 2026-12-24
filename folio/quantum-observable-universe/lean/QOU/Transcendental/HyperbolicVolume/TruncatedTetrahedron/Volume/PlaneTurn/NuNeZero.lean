import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.NuMulConjSelf

/-!
# Turning in a moving plane: `nu_ne_zero`

A step of `PlaneTurn.lean`.

Archimedean step: T3 nu_ne_zero
-/

set_option autoImplicit false

open QOU.FluidDynamics Filter Topology ComplexConjugate

namespace QOU.HyperbolicVolume.IdealSchlafli

theorem nu_ne_zero {P : ℝ × ℂ × ℝ} (h1 : Bf P P = -1) {z : ℂ}
    (hP : Bf P (liftB (some z)) = 0) : nu P z ≠ 0 := fun h => by
  have := nu_mul_conj_self h1 hP
  rw [h, zero_mul] at this
  exact zero_ne_one this

end QOU.HyperbolicVolume.IdealSchlafli
