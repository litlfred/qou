import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.IsUISqSum

/-!
# The group of paths of maps of the 2-torus into the 3-sphere: `sq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup`.

Archimedean step: T2 `sq`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma IsUI.sq {g : ℍ[ℝ]} (h : IsUI g) : g * g = -1 := im_sq h.im h.sq_sum

end QOU.TripleLinking
