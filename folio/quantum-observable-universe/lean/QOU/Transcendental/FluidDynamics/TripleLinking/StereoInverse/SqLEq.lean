import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Defs

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: `sqL_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

Archimedean step: T2 `sqL_eq`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma sqL_eq (y : E3) : sqL y = ‖(WithLp.toLp 2 y : EuclideanSpace ℝ (Fin 3))‖ ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_three]; simp [sqL]

end QOU.TripleLinking
