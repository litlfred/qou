import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.IsDegreeStar
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Structure

/-!
# The end of a lift determines the degrees of the loop: `conj_conj_star`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `conj_conj_star`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Two conjugations. -/
lemma conj_conj_star {v w g : ℍ[ℝ]} {u : ℍ[ℝ]} (h : v * u * star v = g) :
    star v * (w * g * star w) * v = star v * w * v * u * star (star v * w * v) := by
  rw [← h, star_mul, star_mul, star_star]; noncomm_ring

end QOU.TripleLinking
