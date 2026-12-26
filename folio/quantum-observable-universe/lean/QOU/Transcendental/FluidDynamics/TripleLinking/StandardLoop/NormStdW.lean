import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.NormRI
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.NormRK

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `norm_stdW`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `norm_stdW`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma norm_stdW (u t : ℝ) : ‖stdW u t‖ = 1 := by simp only [stdW, norm_mul, norm_rI, norm_rK, mul_one]

end QOU.TripleLinking
