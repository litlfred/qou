import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare.Defs

/-!
# The composition law for two pairs of curves: `conj_cancel`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare`.

Archimedean step: T2 `conj_cancel`

-- Ref: [dgkmsv2009] §5; [milnor1954] J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma conj_cancel {q v w w' f f' : ℍ[ℝ]} (e : q * v * w' = w * v) (hv : v * f' = f * v) (n : ‖v‖ = 1) :
    q * v * (w' * f' * star w') * star (q * v) = w * f * star w := by
  have s2 := mul_star_self_of_norm n
  calc _ = (q * v * w') * f' * star (q * v * w') := by rw [star_mul (q * v) w']; simp only [mul_assoc]
    _ = w * (v * f') * star v * star w := by rw [e, star_mul]; simp only [mul_assoc]
    _ = _ := by rw [hv, ← mul_assoc, mul_assoc _ v, s2, mul_one]

end QOU.TripleLinking
