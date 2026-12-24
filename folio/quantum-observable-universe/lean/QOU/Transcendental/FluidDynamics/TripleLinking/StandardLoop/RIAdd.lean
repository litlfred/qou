import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.IsUIUi

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `rI_add`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `rI_add`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma rI_add (a b : ℝ) : rotIQ a * rotIQ b = rotIQ (a + b) := by rw [rotIQ, rotIQ, circ_mul isUI_ui.sq, rotIQ, cos_add, sin_add]

end QOU.TripleLinking
