import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Structure

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: `one_sub_inner_ne`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

Archimedean step: T2 `one_sub_inner_ne`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma one_sub_inner_ne {p x : S3} : x ≠ p ↔ 1 - inner ℝ p.v x.v ≠ 0 := by
  rw [sub_ne_zero, ne_comm (a := (1 : ℝ)), not_iff_not, inner_eq_one_iff_of_norm_eq_one p.norm_v x.norm_v]
  exact ⟨fun h => by rw [h], fun h => S3.ext h.symm⟩

end QOU.TripleLinking
