import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.IsDegreeStar

/-!
# The end of a lift determines the degrees of the loop: `conj`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `conj`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma IsDegree.conj {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {v w : E3 → ℍ[ℝ]} (hv : UMap v) (h : UMap w) :
    D (fun x => v x * w x * Star.star (v x)) = D w := by
  rw [hD.mul (hv.mul h) hv.star, hD.mul hv h, hD.star hv]; ring

end QOU.TripleLinking
