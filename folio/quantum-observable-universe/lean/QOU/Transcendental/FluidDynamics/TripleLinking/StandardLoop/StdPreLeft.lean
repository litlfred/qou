import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.StdWZero

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `stdPre_left`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `stdPre_left`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma stdPre_left (j : Fin 3) {u : ℝ} (hu : u ≤ 1 / 6) (x : E3) : stdPre j (u, x) = ui := by
  rw [stdPre, stdW_zero _ hu, one_mul, star_one, mul_one]

end QOU.TripleLinking
