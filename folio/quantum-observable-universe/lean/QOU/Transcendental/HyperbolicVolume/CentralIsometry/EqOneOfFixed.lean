import QOU.Transcendental.HyperbolicVolume.Unknot.NotHyperbolicOfCircleProd

/-!
# Groups with a common commuting isometry: `IsHyperbolicCover.eq_one_of_fixed`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `IsHyperbolicCover.eq_one_of_fixed`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- An isometry over `X` with a fixed point is the identity. -/
theorem IsHyperbolicCover.eq_one_of_fixed {X : Type*} [TopologicalSpace X] {q : H3 → X} (hq : IsHyperbolicCover q)
    {f : H3 ≃ᵢ H3} (hf : ∀ z, q (f z) = q z) {p : H3} (hp : f p = p) : f = 1 :=
  IsometryEquiv.ext (congrFun (hq.cov.eq_of_comp_eq f.continuous continuous_id (funext hf) p hp))

end QOU.HyperbolicVolume
