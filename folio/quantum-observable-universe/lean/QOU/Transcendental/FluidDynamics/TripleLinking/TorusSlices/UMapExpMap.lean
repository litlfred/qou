import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.ContinuousExpMap
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.Defs

/-!
# Degrees of continuous maps of the 3-torus into the 2-sphere on the coordinate tori: `uMap_expMap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices`.

Archimedean step: T2 `uMap_expMap`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma uMap_expMap (a : Fin 3 → ℤ) {G : E3 → ℍ[ℝ]} (hc : Continuous G) (hp : IsPer G) (h : ∀ x, IsUI (G x)) : UMap (expMap a G) :=
  ⟨continuous_expMap a continuous_id hc, per_expMap a hp, fun x => norm_circ (h x).im (h x).unit (cos_sq_add_sin_sq _)⟩

end QOU.TripleLinking
