import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.IsDegreeStar

/-!
# The end of a lift determines the degrees of the loop: `conj_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `conj_eq`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma UQ.conj_eq {v : UQ} {a g : ℍ[ℝ]} (h : (v : ℍ[ℝ]) * a = g * v) : (v : ℍ[ℝ]) * a * star (v : ℍ[ℝ]) = g := by
  rw [h, mul_assoc, mul_star_self_of_norm (UQ.norm v), mul_one]

end QOU.TripleLinking
