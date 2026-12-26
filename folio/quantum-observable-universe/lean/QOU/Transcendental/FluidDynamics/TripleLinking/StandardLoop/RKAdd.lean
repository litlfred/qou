import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.IsUIUk

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `rK_add`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `rK_add`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma rK_add (a b : ℝ) : rotKQ a * rotKQ b = rotKQ (a + b) := by rw [rotKQ, rotKQ, circ_mul isUI_uk.sq, rotKQ, cos_add, sin_add]

end QOU.TripleLinking
