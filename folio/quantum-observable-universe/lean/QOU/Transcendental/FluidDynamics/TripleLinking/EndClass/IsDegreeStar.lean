import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Defs

/-!
# The end of a lift determines the degrees of the loop: `star`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `star`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma IsDegree.star {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {w : E3 → ℍ[ℝ]} (h : UMap w) : D (fun x => star (w x)) = -D w := by
  have a := hD.mul h h.star
  have b := hD.mul UMap.one UMap.one
  simp only [mul_star_self_of_norm (h.unit _)] at a
  simp only [one_mul] at b
  linarith

end QOU.TripleLinking
