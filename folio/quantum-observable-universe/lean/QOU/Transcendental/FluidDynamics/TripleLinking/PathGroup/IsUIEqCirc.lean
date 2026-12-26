import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.IsUISqSum

/-!
# The group of paths of maps of the 2-torus into the 3-sphere: `eq_circ`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup`.

Archimedean step: T2 `eq_circ`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma IsUI.eq_circ {g v : ℍ[ℝ]} (h : IsUI g) (c : v * g = g * v) : v = circ v.re (-(v * g).re) g :=
  eq_circ_of_comm (isRegular_of_ne_zero two_ne_zero) h.im h.sq_sum c

end QOU.TripleLinking
