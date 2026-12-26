import QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees.Defs

/-!
# The degrees of the characteristic map along a continuous loop: `trans_hasDegs`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees`.

Archimedean step: T2 `trans_hasDegs`

-- Ref: [dgkmsv2009] §2 and Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma IHtp.trans_hasDegs {G G' : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (h : IHtp G G') (h' : SphMap G' p) : HasDegs G p := ⟨G', h', h⟩

end QOU.TripleLinking
